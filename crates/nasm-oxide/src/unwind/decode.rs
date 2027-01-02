//! What an instruction does with the stack and with the registers that a function has to keep.

use super::state::State;
use crate::exprlib::NO_SEG;
use crate::generated::iflags::{IF_NF_R, IF_SB, IF_SD, IF_SO, IF_SQ, IF_ST, IF_SW, IF_SY, IF_SZ};
use crate::insn::{Insn, Operand};
use crate::token::{P_O16, PPS_OSIZE};
use crate::x86::opflags::{
    BITS8, BITS16, BITS32, BITS64, BITS80, BITS128, BITS256, BITS512, IMMEDIATE, MASK, MEMORY,
    REG_CLASS_GPR, REG_CLASS_RM_XMM, REG_CLASS_RM_YMM, REG_CLASS_RM_ZMM, REG_CLASS_SREG, REGISTER,
    SIZE_MASK, Z,
};
use crate::x86::tables::{Template, register_flags, register_name, register_value};

pub(super) const RAX: u8 = 0;
const RCX: u8 = 1;
const RDX: u8 = 2;
const RBX: u8 = 3;
pub(super) const RSP: u8 = 4;
pub(super) const RBP: u8 = 5;
const RSI: u8 = 6;
const RDI: u8 = 7;

/// A set of registers, a bit for each.
const fn set(registers: &[u8]) -> u16 {
    let mut bits = 0;
    let mut rest = registers;
    while let [first, others @ ..] = rest {
        bits |= 1 << *first;
        rest = others;
    }
    bits
}

/// The registers that a call may change on Windows. Elsewhere there are two more.
const VOLATILE: u16 = set(&[RAX, RCX, RDX, 8, 9, 10, 11]);

/// The calling convention, which also decides the kind of the tables.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum Abi {
    Windows,
    SystemV,
}

impl Abi {
    /// The general registers that a call may change.
    pub(super) fn volatile(self) -> u16 {
        match self {
            Abi::Windows => VOLATILE,
            Abi::SystemV => VOLATILE | set(&[RSI, RDI]),
        }
    }

    /// The general registers that a function has to keep.
    pub(super) fn kept(self) -> u16 {
        !self.volatile() & !set(&[RSP])
    }

    /// The registers of vectors that a function may have to keep.
    pub(super) fn vectors(self) -> u16 {
        match self {
            Abi::Windows => u16::MAX,
            Abi::SystemV => 0,
        }
    }

    /// Where the arguments on the stack start. The caller leaves the places before them to the
    /// function.
    pub(super) fn arguments(self) -> i64 {
        match self {
            Abi::Windows => 40,
            Abi::SystemV => 8,
        }
    }

    /// The bytes below the top of the stack that nothing else overwrites.
    pub(super) fn red_zone(self) -> i64 {
        match self {
            Abi::Windows => 0,
            Abi::SystemV => 128,
        }
    }
}

/// A place in memory, a register with a distance.
#[derive(Clone, Copy, Debug)]
pub(super) struct Place {
    pub(super) base: u8,
    pub(super) offset: i64,
}

/// What a `call` goes to.
#[derive(Clone, Copy, Debug)]
pub(super) enum Target {
    /// A place in the same section.
    Place(i64),
    /// The address in a register.
    Register(u8),
    /// A place in another section or in another file.
    Outside(i32, i64),
    Unknown,
}

#[derive(Clone, Copy, Debug)]
pub(super) enum Op {
    /// A register of 64 bits, or something else with this size.
    Push(Option<u8>, i8),
    Pop(Option<u8>, i8),
    /// The value goes into the memory, at an address after the change of `rsp` if it is known.
    PopTo(Option<Place>, i8),
    Move {
        to: u8,
        from: u8,
    },
    Swap(u8, u8),
    Add(u8, i64),
    /// Clears the low bits of an address.
    Align(u8),
    /// The address itself goes into the register.
    Address(u8, Place),
    /// The address of a place in the same section goes into the register.
    Label(u8, i64),
    Load(u8, Place),
    Store(u8, Place),
    LoadVector(u8, Place),
    /// The number is the size in bytes.
    StoreVector(u8, Place, u16),
    /// Something else goes into the memory, with its size in bytes if it is known. These general
    /// registers get new values too.
    Write(Place, Option<u16>, u16),
    /// General registers and registers of vectors with new values.
    Change {
        general: u16,
        vector: u16,
        /// The registers in the address of something that goes into the memory, if it is not a
        /// [`Place`]. Always 0 on Windows, where nobody needs to know.
        address: u16,
        /// Whether `rsp` is a part of the new values. Always false on Windows.
        shares: bool,
    },
    Enter(i64),
    Leave,
    Call(Target),
    Jump {
        target: i64,
        always: bool,
        /// The registers that the jump itself changes.
        general: u16,
    },
    /// A jump to a place in another section or in another file.
    Outside {
        segment: i32,
        target: i64,
        always: bool,
    },
    /// A jump to an address from this register or from the memory.
    Indirect(Option<u8>),
    /// The end of a path, such as `iret`.
    End,
    /// The end of a path that never gets back to the caller, such as `ud2`.
    Stop,
    /// A `ret`, which needs the return address at the top of the stack.
    Return,
    /// A `ret` that also takes arguments from the stack.
    Release,
    /// Bytes that the source writes as data.
    Data,
}

impl Op {
    /// Whether the next instruction never follows.
    pub(super) fn ends(self) -> bool {
        matches!(
            self,
            Op::End
                | Op::Stop
                | Op::Return
                | Op::Release
                | Op::Indirect(_)
                | Op::Jump { always: true, .. }
                | Op::Outside { always: true, .. }
        )
    }

    /// The general registers that a simple change or a call writes.
    pub(super) fn changes(self) -> Option<u16> {
        match self {
            Op::Change { general, .. } => Some(general),
            Op::Label(register, _) => Some(bit(register)),
            Op::Call(_) => Some(0),
            Op::Jump { general, .. } => Some(general),
            Op::Outside { .. } => Some(0),
            _ => None,
        }
    }

    /// The general registers with new values, other than those from inside of a call.
    pub(super) fn writes(self) -> u16 {
        match self {
            Op::Pop(register, _) => register.map_or(0, bit),
            Op::Swap(one, two) => bit(one) | bit(two),
            Op::Move { to, .. } | Op::Address(to, _) | Op::Load(to, _) => bit(to),
            Op::Add(register, _) | Op::Align(register) => bit(register),
            Op::Write(_, _, general) => general,
            Op::Data => u16::MAX,
            Op::Call(_) => 0,
            _ => self.changes().unwrap_or(0),
        }
    }

    /// Whether the table for the state may be another one after the instruction.
    pub(super) fn moves(self, state: &State) -> bool {
        let hides = matches!(self, Op::Change { address, .. } if state.may_hide(address));
        hides || self.changes().is_none_or(|general| state.needs(general))
    }
}

pub(super) fn bit(register: u8) -> u16 {
    1u16.checked_shl(u32::from(register)).unwrap_or(0)
}

fn is_memory(op: &Operand) -> bool {
    op.kind & MEMORY == MEMORY
}

/// The number of a general register and its size.
fn general(op: &Operand) -> Option<(u8, u64)> {
    if is_memory(op) || op.kind & REGISTER == 0 {
        return None;
    }
    let flags = register_flags(op.basereg);
    if flags & REG_CLASS_GPR == 0 {
        return None;
    }
    let number = register_value(op.basereg)?;
    let high = matches!(register_name(op.basereg), Some("ah" | "ch" | "dh" | "bh"));
    let number = if high { number & 3 } else { number };
    Some((number, flags & SIZE_MASK))
}

/// The number of a register that has all 64 bits. The registers after 15 belong to nobody, so
/// they do not matter.
fn whole(op: &Operand) -> Option<u8> {
    let (number, size) = general(op)?;
    (number < 16 && size == BITS64).then_some(number)
}

/// The number of a register of vectors and its size in bytes.
fn vector(op: &Operand) -> Option<(u8, u16)> {
    if is_memory(op) || op.kind & REGISTER == 0 {
        return None;
    }
    let flags = register_flags(op.basereg);
    let size = if flags & REG_CLASS_RM_XMM != 0 {
        16
    } else if flags & REG_CLASS_RM_YMM != 0 {
        32
    } else if flags & REG_CLASS_RM_ZMM != 0 {
        64
    } else {
        return None;
    };
    let number = register_value(op.basereg)?;
    (number < 16).then_some((number, size))
}

fn place(op: &Operand) -> Option<Place> {
    if !is_memory(op) || op.indexreg != -1 || op.segment != NO_SEG {
        return None;
    }
    let flags = register_flags(op.basereg);
    if flags & REG_CLASS_GPR == 0 || flags & SIZE_MASK != BITS64 {
        return None;
    }
    let base = register_value(op.basereg).filter(|number| *number < 16)?;
    let offset = op.offset;
    Some(Place { base, offset })
}

fn immediate(op: &Operand) -> Option<i64> {
    let plain = op.kind & IMMEDIATE != 0 && op.segment == NO_SEG && op.wrt == NO_SEG;
    plain.then_some(op.offset)
}

fn change(general: u16, vector: u16) -> Option<Op> {
    // The caller does not expect the first six registers of vectors to stay the same.
    let vector = vector & !0x3F;
    (general | vector != 0).then_some(Op::Change {
        general,
        vector,
        address: 0,
        shares: false,
    })
}

/// The general registers in the address of an operand. A place with a name is not on the stack.
fn address(op: &Operand) -> u16 {
    if !is_memory(op) || op.segment != NO_SEG {
        return 0;
    }
    let parts = [op.basereg, op.indexreg].into_iter();
    let parts = parts.filter(|part| register_flags(*part) & REG_CLASS_GPR != 0);
    let numbers = parts.filter_map(register_value);
    numbers.fold(0, |all, number| all | bit(number))
}

/// Adds the writes to an address that is not a [`Place`], and the ways of `rsp` to other places.
pub(super) fn trace(op: Option<Op>, insn: &Insn) -> Option<Op> {
    let (general, vector) = match op {
        Some(Op::Change {
            general, vector, ..
        }) => (general, vector),
        None => (0, 0),
        _ => return op,
    };
    let name = insn.opcode.name();
    let (first, second) = (insn.operand(0), insn.operand(1));
    let target = match name {
        b"maskmovq" | b"maskmovdqu" | b"vmaskmovdqu" => bit(RDI),
        b"movdir64b" => written(&first).0,
        // The kernel gets its arguments in these registers.
        b"syscall" => set(&[RDI, RSI, RDX, 8, 9, 10]),
        b"xchg" => address(&first) | address(&second),
        _ if insn.operands == 0 => match name.get(..4) {
            Some(b"movs" | b"stos" | b"insb" | b"insw" | b"insd") => bit(RDI),
            _ => 0,
        },
        _ if only_reads(name) || matches!(name, b"mul" | b"imul") => 0,
        _ if name.starts_with(b"push") || name.starts_with(b"enter") => bit(RSP),
        _ => address(&first),
    };
    // A comparison keeps nothing of its operands.
    let shares = !only_reads(name)
        && (1..insn.operands).any(|number| {
            let op = insn.operand(number);
            bit(RSP) & written(&op).0 != 0 || name == b"lea" && address(&op) & bit(RSP) != 0
        });
    let any = general | vector | target != 0 || shares;
    any.then_some(Op::Change {
        general,
        vector,
        address: target,
        shares,
    })
}

/// The bits of the registers that an operand names.
fn written(op: &Operand) -> (u16, u16) {
    (
        general(op).map_or(0, |(number, _)| bit(number)),
        vector(op).map_or(0, |(number, _)| bit(number)),
    )
}

/// The size in bytes of a value that goes into the memory, if it is known.
fn stored_size(name: &[u8], temp: &Template, operand: usize) -> Option<u16> {
    match name {
        b"fxsave" | b"fxsave64" => return Some(512),
        b"fsave" | b"fnsave" => return Some(108),
        b"fstenv" | b"fnstenv" => return Some(28),
        b"fbstp" => return Some(10),
        b"vmptrst" => return Some(8),
        b"bndmov" => return Some(16),
        _ => {}
    }
    let size = temp.opd.get(operand).map_or(0, |flags| flags & SIZE_MASK);
    let sizes = [
        (BITS8, IF_SB, 1),
        (BITS16, IF_SW, 2),
        (BITS32, IF_SD, 4),
        (BITS64, IF_SQ, 8),
        (BITS80, IF_ST, 10),
        (BITS128, IF_SO, 16),
        (BITS256, IF_SY, 32),
        (BITS512, IF_SZ, 64),
    ];
    // Some forms have the size only in their flags.
    let found = sizes.iter().find(|(bits, flag, _)| match size {
        0 => temp.flags.has(*flag),
        size => size == *bits,
    });
    found.map(|(_, _, bytes)| *bytes)
}

/// Whether an instruction only reads its first operand.
fn only_reads(name: &[u8]) -> bool {
    let has = |part: &[u8]| name.windows(part.len()).any(|window| window == part);
    matches!(
        name,
        b"cmp"
            | b"bt"
            | b"nop"
            | b"div"
            | b"idiv"
            | b"out"
            | b"ldmxcsr"
            | b"vldmxcsr"
            | b"fbld"
            | b"fild"
            | b"fiadd"
            | b"fimul"
            | b"fisub"
            | b"fisubr"
            | b"fidiv"
            | b"fidivr"
            | b"ficom"
            | b"ficomp"
            | b"fadd"
            | b"fmul"
            | b"fsub"
            | b"fsubr"
            | b"fdiv"
            | b"fdivr"
            | b"fcom"
            | b"fcomp"
            | b"frstor"
            | b"ldtilecfg"
            | b"lgdt"
            | b"lidt"
            | b"lldt"
            | b"ltr"
            | b"lmsw"
            | b"verr"
            | b"verw"
            | b"ptwrite"
            | b"invlpg"
            | b"cldemote"
            | b"clwb"
            | b"vmclear"
            | b"vmptrld"
            | b"vmxon"
            | b"bndstx"
    ) || has(b"test")
        || has(b"comi")
        || name.starts_with(b"prefetch")
        || name.starts_with(b"vgatherpf")
        || name.starts_with(b"vscatterpf")
        || name.starts_with(b"fld")
        || name.starts_with(b"fxrstor")
        || name.starts_with(b"xrstor")
        || name.starts_with(b"aesencwide")
        || name.starts_with(b"aesdecwide")
        || name.starts_with(b"clflush")
}

/// Whether an instruction copies whole registers of vectors to or from the memory.
fn is_vector_move(name: &[u8]) -> bool {
    let name = name.strip_prefix(b"v").unwrap_or(name);
    matches!(
        name,
        b"movaps"
            | b"movups"
            | b"movapd"
            | b"movupd"
            | b"movdqa"
            | b"movdqu"
            | b"movdqa32"
            | b"movdqa64"
            | b"movdqu8"
            | b"movdqu16"
            | b"movdqu32"
            | b"movdqu64"
            | b"movntdq"
            | b"movntps"
            | b"movntpd"
    )
}

/// The registers that an instruction changes without naming them.
fn hidden(name: &[u8], operands: usize) -> u16 {
    match name {
        b"cpuid" => set(&[RAX, RBX, RCX, RDX]),
        b"div" | b"idiv" | b"rdtsc" | b"rdtscp" | b"rdmsr" | b"rdpmc" | b"rdpkru" | b"xgetbv"
        | b"cwd" | b"cdq" | b"cqo" => set(&[RAX, RCX, RDX]),
        b"mul" | b"imul" if operands == 1 => set(&[RAX, RDX]),
        b"cmpxchg" | b"cbw" | b"cwde" | b"cdqe" | b"lahf" | b"xlat" | b"xlatb" => set(&[RAX]),
        b"pcmpestri" | b"pcmpistri" | b"vpcmpestri" | b"vpcmpistri" => set(&[RCX]),
        b"cmpxchg8b" | b"cmpxchg16b" => set(&[RAX, RDX]),
        b"syscall" => set(&[RAX, RCX, 11]),
        _ if operands == 0
            && matches!(
                name.get(..4),
                Some(b"movs" | b"stos" | b"lods" | b"cmps" | b"scas" | b"insb" | b"insw" | b"insd")
            ) =>
        {
            set(&[RAX, RCX, RSI, RDI])
        }
        _ if name.starts_with(b"outs") => set(&[RCX, RSI]),
        _ => 0,
    }
}

/// The target of a jump or a call in the same section.
fn target(op: &Operand, segment: i32) -> Option<i64> {
    let near = op.kind & IMMEDIATE != 0 && op.segment == segment && op.wrt == NO_SEG;
    near.then_some(op.offset)
}

/// The place in the same section that an operand in the memory names.
fn label(op: &Operand, segment: i32) -> Option<i64> {
    let plain = op.basereg == -1 && op.indexreg == -1 && op.wrt == NO_SEG;
    (is_memory(op) && plain && op.segment == segment).then_some(op.offset)
}

/// Returns nothing for an instruction that does not matter.
pub(super) fn decode(insn: &Insn, temp: &Template, segment: i32, end: i64) -> Option<Op> {
    let name = insn.opcode.name();
    let (first, second) = (insn.operand(0), insn.operand(1));
    let count = insn.operands;
    // Everything on the stack has 8 bytes, or 2 with a prefix.
    let short = |op: &Operand| {
        // A segment register has 2 bytes, but it takes 8 on the stack.
        let segment = op.kind & REGISTER != 0
            && !is_memory(op)
            && register_flags(op.basereg) & REG_CLASS_SREG != 0;
        let word = op.kind & SIZE_MASK == BITS16 && !segment;
        if insn.prefix(PPS_OSIZE) == P_O16 || word {
            2
        } else {
            8
        }
    };
    let lost = change(set(&[RSP]), 0);
    match name {
        b"push" | b"pushp" if count < 2 => return Some(Op::Push(whole(&first), short(&first))),
        b"pop" | b"popp" if count < 2 => {
            let size = short(&first);
            if is_memory(&first) {
                return Some(Op::PopTo(place(&first), size));
            }
            // A short `pop` leaves the rest of the register, and its value is not known either.
            let register = general(&first).map(|(number, _)| number);
            return Some(Op::Pop(register.filter(|number| *number < 16), size));
        }
        b"pushf" | b"pushfq" => return Some(Op::Push(None, short(&Operand::new()))),
        b"popf" | b"popfq" => return Some(Op::Pop(None, short(&Operand::new()))),
        b"pushfw" => return Some(Op::Push(None, 2)),
        b"popfw" => return Some(Op::Pop(None, 2)),
        // With two operands these are other names for `push2` and `pop2`.
        b"push" | b"pushp" | b"push2" | b"push2p" => return lost,
        b"pop" | b"popp" | b"pop2" | b"pop2p" => {
            let general = written(&first).0 | written(&second).0;
            return change(set(&[RSP]) | general, 0);
        }
        b"enterw" | b"enterd" | b"leavew" | b"leaved" => return change(set(&[RSP, RBP]), 0),
        b"enter" | b"enterq" | b"leave" | b"leaveq" if insn.prefix(PPS_OSIZE) == P_O16 => {
            return change(set(&[RSP, RBP]), 0);
        }
        b"enter" | b"enterq" => {
            return match (immediate(&first), immediate(&second)) {
                (Some(size), Some(0)) => Some(Op::Enter(size)),
                _ => change(set(&[RSP, RBP]), 0),
            };
        }
        b"leave" | b"leaveq" => return Some(Op::Leave),
        b"call" => {
            return Some(match (target(&first, segment), whole(&first)) {
                // The address of the next instruction goes on the stack and stays there.
                (Some(target), _) if target == end => Op::Push(None, 8),
                (Some(target), _) => Op::Call(Target::Place(target)),
                (None, Some(register)) => Op::Call(Target::Register(register)),
                (None, None) if first.kind & IMMEDIATE != 0 => {
                    Op::Call(Target::Outside(first.segment, first.offset))
                }
                (None, None) => Op::Call(Target::Unknown),
            });
        }
        b"jmp" => {
            return Some(match target(&first, segment) {
                Some(target) => Op::Jump {
                    target,
                    always: true,
                    general: 0,
                },
                None if first.kind & IMMEDIATE != 0 => Op::Outside {
                    segment: first.segment,
                    target: first.offset,
                    always: true,
                },
                None => Op::Indirect(whole(&first)),
            });
        }
        b"jmpabs" | b"jmpe" | b"sysret" | b"sysexit" => return Some(Op::End),
        b"hlt" | b"ud0" | b"ud1" | b"ud2" | b"ud2a" | b"ud2b" => return Some(Op::Stop),
        b"mov" if count == 2 => {
            if let (Some(to), Some(from)) = (whole(&first), whole(&second)) {
                return Some(Op::Move { to, from });
            }
            if let (Some(to), Some(place)) = (whole(&first), place(&second)) {
                return Some(Op::Load(to, place));
            }
            if let (Some(place), Some(from)) = (place(&first), whole(&second)) {
                return Some(Op::Store(from, place));
            }
        }
        b"lea" => {
            if let (Some(to), Some(place)) = (whole(&first), place(&second)) {
                return Some(Op::Address(to, place));
            }
            if let (Some(to), Some(target)) = (whole(&first), label(&second, segment)) {
                return Some(Op::Label(to, target));
            }
        }
        b"add" | b"sub" | b"and" if count == 2 => {
            if let (Some(register), Some(value)) = (whole(&first), immediate(&second)) {
                return Some(match name {
                    b"add" => Op::Add(register, value),
                    b"sub" => Op::Add(register, value.wrapping_neg()),
                    _ => Op::Align(register),
                });
            }
        }
        b"inc" | b"dec" if count == 1 => {
            if let Some(register) = whole(&first) {
                let value = if name == b"inc" { 1 } else { -1 };
                return Some(Op::Add(register, value));
            }
        }
        b"xchg" => {
            if let (Some(one), Some(two)) = (whole(&first), whole(&second)) {
                return Some(Op::Swap(one, two));
            }
        }
        _ if name.starts_with(b"ret") && immediate(&first).is_some_and(|size| size != 0) => {
            return Some(Op::Release);
        }
        _ if name.starts_with(b"ret") => return Some(Op::Return),
        _ if name.starts_with(b"iret") => return Some(Op::End),
        _ if name.starts_with(b"j") || name.starts_with(b"loop") || name == b"xbegin" => {
            let general = match name {
                b"xbegin" => set(&[RAX]),
                _ if name.starts_with(b"loop") => set(&[RCX]),
                _ => 0,
            };
            return Some(match target(&first, segment) {
                Some(target) => Op::Jump {
                    target,
                    always: false,
                    general,
                },
                None => Op::Outside {
                    segment: first.segment,
                    target: first.offset,
                    always: false,
                },
            });
        }
        _ => {}
    }

    let masked = (first.decoflags | second.decoflags) & (MASK | Z) != 0;
    if is_vector_move(name) && count == 2 && !masked {
        if let (Some(place), Some((from, size))) = (place(&first), vector(&second)) {
            return Some(Op::StoreVector(from, place, size));
        }
        if let (Some((to, _)), Some(place)) = (vector(&first), place(&second)) {
            return Some(Op::LoadVector(to, place));
        }
    }
    let hidden = hidden(name, count);
    if name.starts_with(b"fxrstor") || name.starts_with(b"xrstor") {
        return change(0, u16::MAX);
    }
    if matches!(
        name,
        b"aesencwide128kl" | b"aesencwide256kl" | b"aesdecwide128kl" | b"aesdecwide256kl"
    ) {
        return change(0, 0xFF);
    }
    if count == 0 {
        let all = if name == b"vzeroall" { u16::MAX } else { 0 };
        return change(hidden, all);
    }
    if only_reads(name) || matches!(name, b"mul" | b"imul") && count == 1 {
        return change(hidden, 0);
    }
    let (mut general, mut vector) = written(&first);
    general |= hidden;
    // These have a second result.
    let conditional = name.starts_with(b"cmp") && name.ends_with(b"xadd");
    // Only this form of `mul` has the flag. It is another name of `mulx`.
    let wide = count == 3 && (name == b"mulx" || name == b"mul" && temp.flags.has(IF_NF_R));
    if conditional || wide || matches!(name, b"xchg" | b"xadd") {
        general |= written(&second).0;
    }
    if name.starts_with(b"vgather") || name.starts_with(b"vpgather") {
        vector |= written(&insn.operand(2)).1;
    }
    let mut target = place(&first).map(|place| (place, stored_size(name, temp, 0)));
    if name == b"xchg" && target.is_none() {
        target = place(&second).map(|place| (place, stored_size(name, temp, 1)));
    }
    match target {
        Some((place, size)) => Some(Op::Write(place, size, general)),
        None => change(general, vector),
    }
}
