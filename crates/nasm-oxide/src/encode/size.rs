//! The size of an instruction and its prefixes.

use super::ea::EaKind;
use super::*;
use crate::assemble::OutData;
use crate::bytes::bfmt;
use crate::cmdline::OPTIM_STRICT_OSIZE;
use crate::error::{ERR_NONFATAL, ERR_PASS2, Halt};
use crate::eval::{EvalHints, Hint, OPFLAG_FORWARD};
use crate::generated::iflags::*;
use crate::generated::opcodes::I_XCHG;
use crate::generated::registers::*;
use crate::generated::warnings::*;
use crate::insn::{Insn, element_bytes};
use crate::output::Backend;
use crate::session::{Core, Pass};
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{Iflags, Template, register_flags, register_value};

// What stands in place of a prefix byte. All these are below zero.

/// The prefix has no byte.
pub(super) const PFE_NULL: i32 = -1;
/// The prefix selects an encoding.
const PFE_MULTI: i32 = -2;
/// The prefix is wrong in this mode.
const PFE_ERR: i32 = -3;
/// This is not a prefix.
const PFE_WHAT: i32 = -4;

/// The program in a template.
pub(super) struct Codes(pub(super) &'static [u8]);

impl Codes {
    /// The next byte, or zero after the last one.
    pub(super) fn next(&mut self) -> u8 {
        self.take(1).first().copied().unwrap_or(0)
    }

    pub(super) fn take(&mut self, count: u8) -> &'static [u8] {
        let (taken, rest) = self
            .0
            .split_at_checked(usize::from(count))
            .unwrap_or((self.0, &[]));
        self.0 = rest;
        taken
    }
}

/// The numbers of the operands that a code works with.
pub(super) fn operand_numbers(code: u8, extension: u8) -> (usize, usize) {
    let first = code & 3 | (extension & 1) << 2;
    let second = code >> 3 & 3 | (extension & 2) << 1;
    (usize::from(first), usize::from(second))
}

/// The size of an operand of 16 or 32 bits.
pub(super) fn word_size(kind: u64, sizes: u64, op_size: u8) -> u8 {
    let word = if kind & sizes != 0 {
        kind & BITS16 != 0
    } else {
        op_size == 16
    };
    if word { 2 } else { 4 }
}

/// The bytes of a legacy prefix, or one of the `PFE_` values.
fn prefix_byte(prefix: i32, bits: u8) -> i32 {
    let only_if = |used: bool, byte| if used { byte } else { PFE_NULL };
    match prefix {
        P_WAIT => 0x9b,
        P_LOCK => 0xf0,
        P_REPNE | P_REPNZ | P_XACQUIRE | P_BND => 0xf2,
        P_REPE | P_REPZ | P_REP | P_XRELEASE => 0xf3,
        R_CS | P_PN => 0x2e,
        R_DS | P_PT => 0x3e,
        R_ES => 0x26,
        R_FS => 0x64,
        R_GS => 0x65,
        R_SS => 0x36,
        P_A16 if bits == 64 => PFE_ERR,
        P_A16 => only_if(bits == 32, 0x67),
        P_A32 => only_if(bits != 32, 0x67),
        P_ASP => 0x67,
        P_O16 => only_if(bits != 16, 0x66),
        P_O32 => only_if(bits == 16, 0x66),
        P_O64 if bits == 64 => PFE_NULL,
        P_O64 => PFE_ERR,
        P_OSP => 0x66,
        P_REX | P_VEX | P_EVEX | P_VEX3 | P_VEX2 | P_REX2 => PFE_MULTI,
        P_NF | P_NOBND | P_ZU | P_NONE => PFE_NULL,
        _ => PFE_WHAT,
    }
}

/// What the codes of a template say apart from the fields of the instruction.
struct Sizing {
    length: i64,
    /// The kind of address that the instruction needs.
    expected: EaKind,
    hle: u8,
    /// The index register that is an operand of its own.
    mib_index: i32,
    /// The operand sizes that need no prefix.
    free_sizes: u8,
}

impl Core<'_> {
    /// How long the instruction would be with this template, or -1 after an error.
    pub(super) fn calcsize_speculative(
        &mut self,
        insn: &Insn,
        temp: &Template,
    ) -> Result<i64, Halt> {
        let mut copy = insn.clone();
        copy.dummy = true;
        self.err.hold_push();
        let size = self.calcsize(&mut copy, temp)?;
        let severity = self.error_hold_pop(false)?;
        Ok(if severity >= ERR_NONFATAL { -1 } else { size })
    }

    /// Prepares an instruction for `gencode` and returns its size, or -1 after an error.
    pub(crate) fn calcsize(&mut self, insn: &mut Insn, temp: &Template) -> Result<i64, Halt> {
        insn.rex = 0;
        insn.evex = 0;
        insn.vexreg = 0;
        insn.vex_cm = 0;
        insn.op_size = if insn.bits == 16 { 16 } else { 32 };
        let mut sizing = Sizing {
            length: 0,
            expected: EaKind::Scalar,
            hle: 0,
            mib_index: R_NONE,
            free_sizes: 0,
        };
        let mut codes = Codes(temp.code);
        let mut extension = 0;
        loop {
            let code = codes.next();
            if code == 0 {
                break;
            }
            let numbers = operand_numbers(code, extension);
            extension = if matches!(code, 0o5..=0o7) { code } else { 0 };
            if !self.size_code(insn, temp, &mut sizing, code, numbers, &mut codes)? {
                return Ok(-1);
            }
        }

        if insn.rex & REX_NH != 0 {
            if insn.rex & REX_H != 0 {
                self.nonfatal("instruction cannot use high registers")?;
                return Ok(-1);
            }
            insn.rex &= !REX_P;
        }
        if insn.prefix(PPS_OSIZE) == P_O64 && insn.rex & REX_NW == 0 {
            insn.rex |= REX_W;
        }
        if !self.asked_encoding(insn)? {
            return Ok(-1);
        }
        let mut length = sizing.length;
        let mut lock_as_rex = false;
        let encoding = if insn.rex & (REX_V | REX_EV) != 0 {
            self.vex_size(insn, temp)?
        } else if insn.rex & (REX_BXR1 | REX_2) != 0 {
            self.rex2_size(insn, temp)?
        } else if insn.rex & REX_MASK != 0 {
            self.rex_size(insn, &mut lock_as_rex)?
        } else {
            Some(0)
        };
        let Some(encoding) = encoding else {
            return Ok(-1);
        };
        length = length.wrapping_add(encoding);
        if insn.rex & (REX_2 | REX_V | REX_EV) == 0 {
            // The bytes 0F, 0F 38 and 0F 3A.
            length = length.wrapping_add(i64::from(insn.vex_cm.min(2)));
        }

        self.check_prefixes(insn, temp, sizing.hle, lock_as_rex)?;
        if self.globl.bnd && temp.flags.has(IF_BND) && insn.prefix(PPS_REP) != P_NOBND {
            insn.set_prefix(PPS_REP, P_BND);
        }
        if matches!(insn.prefix(PPS_SEG), P_PT | P_PN) && !temp.flags.has(IF_JCC_HINT) {
            let msg = "invalid branch hint prefix dropped";
            self.warn(WARN_PREFIX_HINT_DROPPED, msg)?;
            insn.set_prefix(PPS_SEG, 0);
        }
        let warn = self.pass != Pass::Final;
        let prefixes = self.legacy_prefixes(insn, &temp.flags, warn)?;
        Ok(length.wrapping_add(prefixes.len() as i64))
    }

    /// Applies one code. The result is false when the template does not fit after all.
    fn size_code(
        &mut self,
        insn: &mut Insn,
        temp: &Template,
        sizing: &mut Sizing,
        code: u8,
        (first, second): (usize, usize),
        codes: &mut Codes,
    ) -> Result<bool, Halt> {
        let op = insn.operand(first);
        let bits = insn.bits;
        let length = match code {
            0o1..=0o4 => codes.take(code).len() as i64,
            0o5..=0o7 => 0,
            0o10..=0o13 => {
                codes.next();
                insn.rex |= self.register_rex(op.basereg, REX_FOR_B)?;
                1
            }
            0o14..=0o17 => {
                sizing.mib_index = op.basereg;
                0
            }
            0o20..=0o27 | 0o50..=0o53 | 0o174..=0o177 | 0o274..=0o277 | 0o300..=0o303 | 0o373 => 1,
            0o30..=0o33 | 0o60..=0o63 | 0o74..=0o77 => 2,
            0o34..=0o37 | 0o64..=0o67 => {
                i64::from(word_size(op.kind, BITS16 | BITS32 | BITS64, insn.op_size))
            }
            0o40..=0o43 | 0o70..=0o73 | 0o254..=0o257 | 0o264..=0o267 => 4,
            0o44..=0o47 => i64::from(insn.addr_size >> 3),
            0o54..=0o57 => 8,
            0o171 => {
                let number = second & !3 | usize::from(codes.next() >> 3 & 3);
                let register = insn.operand(number).basereg;
                insn.rex |= self.register_rex(register, REX_FOR_R)?;
                1
            }
            0o172 | 0o173 => {
                codes.next();
                1
            }
            0o304..=0o307 => {
                codes.take(2);
                1
            }
            0o240..=0o243 | 0o250 => {
                self.vex_register(insn, code, first)?;
                insn.rex |= REX_EV;
                let [a, b, c, tuple] = [codes.next(), codes.next(), codes.next(), codes.next()];
                insn.evex = u32::from_le_bytes([0x62, a, b, c]);
                insn.evex_tuple = tuple.wrapping_sub(0o300);
                insn.vex_cm = a & 7 | 2 << 6;
                0
            }
            0o260..=0o263 | 0o270 => {
                self.vex_register(insn, code, first)?;
                insn.rex |= REX_V;
                insn.vex_cm = codes.next();
                insn.vex_wlp = codes.next();
                0
            }
            0o271..=0o273 => {
                sizing.hle = code & 3;
                0
            }
            0o310 | 0o311 | 0o313 => return Ok(address_size(insn, code)),
            0o312 | 0o314..=0o317 | 0o322 | 0o326 | 0o335 | 0o370 => 0,
            0o320 => return self.operand_size(insn, sizing, 16),
            0o321 => return self.operand_size(insn, sizing, 32),
            0o324 => return self.operand_size(insn, sizing, 64),
            0o323 => {
                insn.rex |= REX_NW;
                return self.operand_size(insn, sizing, 64);
            }
            0o327 => {
                if bits == 64 {
                    insn.rex |= REX_NW;
                    if insn.op_size == 32 {
                        insn.op_size = 64;
                    }
                }
                0
            }
            0o325 => {
                insn.rex |= REX_NH;
                0
            }
            0o330 => {
                let size = match insn.prefix(PPS_OSIZE) {
                    P_OSP if bits == 16 => 32,
                    P_OSP | P_O16 => 16,
                    P_O32 => 32,
                    P_O64 => 64,
                    _ => insn.op_size,
                };
                return self.operand_size(insn, sizing, size);
            }
            0o342 => return self.operand_size(insn, sizing, bits),
            0o331..=0o333 | 0o360 | 0o361 | 0o364..=0o367 => {
                needed_prefixes(insn, code);
                0
            }
            0o334 => {
                insn.rex |= REX_L;
                0
            }
            0o336 | 0o337 => {
                if self.cmd.optimizing & OPTIM_STRICT_OSIZE == 0 {
                    sizing.free_sizes = if code == 0o336 { 16 | 32 | 64 } else { 64 };
                }
                0
            }
            0o340 => {
                if !absolute(&op) || insn.operands == 0 {
                    self.nonfatal("attempt to reserve non-constant quantity of memory")?;
                    return Ok(false);
                } else if op.opflags & OPFLAG_FORWARD != 0 {
                    let name = insn.opcode.name();
                    let end = " can have unpredictable results";
                    self.warn(WARN_FORWARD, bfmt!("forward reference in ", name, end))?;
                }
                let elem = i64::from(element_bytes(insn.opcode));
                op.offset.wrapping_mul(elem)
            }
            0o341 => {
                if insn.prefix(PPS_WAIT) == 0 {
                    insn.set_prefix(PPS_WAIT, P_WAIT);
                }
                0
            }
            0o344..=0o347 => {
                insn.rex |= REX_P | 1 << (code & 3);
                0
            }
            0o350 => {
                insn.rex |= REX_P | REX_2;
                0
            }
            0o351 => {
                insn.rex |= REX_P | REX_2 | REX_W;
                0
            }
            0o355..=0o357 => {
                insn.vex_cm = code & 3;
                0
            }
            0o371 => {
                if insn.prefix(PPS_REP) == P_BND {
                    insn.set_prefix(PPS_REP, 0);
                    if !insn.dummy {
                        let msg = "jmp short does not init bnd regs - bnd prefix dropped";
                        self.warn(WARN_PREFIX_BND, msg)?;
                    }
                }
                0
            }
            0o374 => {
                sizing.expected = EaKind::XmmIndex;
                0
            }
            0o375 => {
                sizing.expected = EaKind::YmmIndex;
                0
            }
            0o376 => {
                sizing.expected = EaKind::ZmmIndex;
                0
            }
            0o100..=0o137 | 0o200..=0o237 => {
                return self.size_address(insn, temp, sizing, code, (first, second));
            }
            _ => {
                return Err(self.panic(format!(
                    "internal instruction table corrupt: instruction code \\{code:o} (0x{code:02X}) given"
                )));
            }
        };
        sizing.length = sizing.length.wrapping_add(length);
        Ok(true)
    }

    fn size_address(
        &mut self,
        insn: &mut Insn,
        temp: &Template,
        sizing: &mut Sizing,
        code: u8,
        (first, second): (usize, usize),
    ) -> Result<bool, Halt> {
        let (field, field_flags) = if code < 0o200 {
            let register = insn.operand(first).basereg;
            match register_value(register) {
                Some(value) => (i32::from(value), register_flags(register)),
                None => return Err(self.panic("invalid operand passed to regflag()")),
            }
        } else {
            (i32::from(code & 7), 0)
        };
        let mut op = insn.operand(second);
        if temp.flags.has(IF_MIB) {
            op.eaflags |= EAF_MIB;
            if sizing.mib_index != R_NONE {
                op.indexreg = sizing.mib_index;
                op.scale = 1;
                op.hint = EvalHints {
                    base: i64::from(sizing.mib_index),
                    kind: Hint::NotBase,
                };
            }
        }
        if temp.flags.has(IF_SIB) {
            op.eaflags |= EAF_SIB;
        }
        insn.set_operand(second, op);
        if !self.evex_rounding(insn, temp, op.decoflags)?
            || !self.process_ea(insn, second, field, field_flags, sizing.expected)?
        {
            return Ok(false);
        }
        insn.rex |= insn.ea.rex;
        sizing.length = sizing.length.wrapping_add(i64::from(insn.ea.size()));
        Ok(true)
    }

    fn register_rex(&mut self, register: i32, mask: u32) -> Result<u32, Halt> {
        match register_value(register) {
            Some(value) => Ok(rex_flags(i32::from(value), register_flags(register), mask)),
            None => Err(self.panic("invalid operand passed to op_rexflags()")),
        }
    }

    /// The operand that VEX and EVEX prefixes contain.
    fn vex_register(&mut self, insn: &mut Insn, code: u8, number: usize) -> Result<(), Halt> {
        let op = insn.operand(number);
        if matches!(code, 0o250 | 0o270) {
            insn.vexreg = 0;
        } else if is_class(op.kind, IMMEDIATE) {
            insn.veximm = op.offset as u8;
        } else if op.kind & IMMEDIATE != 0 {
            insn.vexreg = op.offset as u8;
        } else if let Some(value) = register_value(op.basereg) {
            insn.vexreg = value;
        } else {
            return Err(self.panic("invalid operand passed to regval()"));
        }
        Ok(())
    }

    /// Applies rounding and broadcasting to the EVEX prefix.
    fn evex_rounding(
        &mut self,
        insn: &mut Insn,
        temp: &Template,
        address_deco: u16,
    ) -> Result<bool, Halt> {
        let deco = insn
            .evex_brerop
            .map_or(0, |number| insn.operand(number).decoflags);
        if deco & (ER | SAE) != 0 {
            let length = insn.evex >> EVEX_LL_SHIFT & 3;
            if !temp.flags.has(IF_LIG) && length != 2 {
                let what = if deco & ER != 0 {
                    "embedded rounding"
                } else {
                    "suppress all exceptions"
                };
                let bits = 128u32 << length;
                self.nonfatal(format!("{what} not possible for {bits}-bit vectors"))?;
                return Ok(false);
            }
            insn.evex &= !EVEX_LL;
            insn.evex ^= EVEX_B;
            if deco & ER != 0 {
                let mode = insn.evex_rm.wrapping_sub(i64::from(BRC_RN)) & 3;
                insn.evex ^= (mode as u32) << EVEX_LL_SHIFT;
            }
        } else if address_deco & BRDCAST_MASK != 0 {
            insn.evex ^= EVEX_B;
        }
        Ok(true)
    }

    /// Selects the operand size and adds its prefix.
    fn operand_size(&mut self, insn: &mut Insn, sizing: &Sizing, size: u8) -> Result<bool, Halt> {
        let prefix = insn.prefix(PPS_OSIZE);
        insn.op_size = size;
        let (wanted, by_osp) = match size {
            16 => (P_O16, insn.bits != 16),
            32 => (P_O32, insn.bits == 16),
            _ => (P_O64, true),
        };
        if size == 32 && insn.rex & REX_NW != 0 {
            let msg = "instruction not valid with 32-bit operand size";
            self.nonfatalf(ERR_PASS2, msg)?;
            return Ok(false);
        }
        if by_osp && prefix == P_OSP {
            if size == 64 && insn.rex & REX_NW == 0 {
                insn.rex |= REX_W;
            }
        } else if prefix != P_NONE && prefix != wanted {
            let (name, wanted) = (prefix_name(prefix), prefix_name(wanted));
            let msg = format!("invalid operand size prefix {name}, must be {wanted}");
            self.warn(WARN_PREFIX_OPSIZE, msg)?;
        } else if sizing.free_sizes & size == 0 {
            insn.set_prefix(PPS_OSIZE, wanted);
        }
        Ok(true)
    }

    /// Checks that the encoding is the one that a prefix like `{evex}` asks for.
    fn asked_encoding(&mut self, insn: &mut Insn) -> Result<bool, Halt> {
        let bits = insn.bits;
        let asked = insn.prefix(PPS_REX);
        match asked {
            P_EVEX => return Ok(insn.rex & REX_EV != 0),
            P_VEX | P_VEX3 | P_VEX2 => return Ok(insn.rex & REX_V != 0),
            P_REX | P_REX2 if bits != 64 => {
                let name = if asked == P_REX { "REX" } else { "REX2" };
                let msg = format!("{name} encoding not supported in {bits}-bit mode");
                self.nonfatal(msg)?;
                return Ok(false);
            }
            P_REX if insn.rex & (REX_V | REX_EV | REX_2) != 0 => return Ok(false),
            P_REX => insn.rex |= REX_P,
            P_REX2 => {
                if insn.rex & (REX_V | REX_EV) != 0 || rex_high_vector(insn.rex) != 0 {
                    return Ok(false);
                }
                insn.rex |= REX_P | REX_2;
            }
            _ => {}
        }
        Ok(true)
    }

    fn vex_size(&mut self, insn: &mut Insn, temp: &Template) -> Result<Option<i64>, Halt> {
        let mut bad = REX_BXR;
        if insn.rex & REX_H != 0 {
            self.nonfatal("cannot use high byte register in this instruction")?;
            return Ok(None);
        }
        if temp.flags.has(IF_WW) {
            bad |= REX_W;
        } else {
            insn.rex = insn.rex & !REX_W | u32::from(insn.vex_wlp >> 4) & REX_W;
        }
        if insn.bits != 64 && (insn.rex & bad != 0 || insn.vexreg > 7) {
            self.nonfatal("invalid operands in non-64-bit mode")?;
            return Ok(None);
        }
        if insn.rex & REX_EV != 0 {
            return Ok(Some(4));
        }
        if insn.vexreg > 15 || insn.rex & REX_BXR1 != 0 {
            self.nonfatal("invalid high-16 register in VEX encoded instruction")?;
            return Ok(None);
        }
        if !long_vex(insn) {
            return Ok(Some(2));
        }
        if insn.prefix(PPS_REX) == P_VEX2 {
            self.nonfatal("instruction not encodable with {vex2} prefix")?;
        }
        Ok(Some(3))
    }

    fn rex2_size(&mut self, insn: &mut Insn, temp: &Template) -> Result<Option<i64>, Halt> {
        if insn.bits != 64 {
            let bits = insn.bits;
            self.nonfatal(format!("invalid operands in {bits}-bit mode"))?;
        } else if !self.cpu.has(IF_APX) {
            self.nonfatal("invalid operands in non-APX mode")?;
        } else if temp.flags.has(IF_NOAPX) || rex_high_vector(insn.rex) != 0 {
            let msg = "this use of registers 16-31 not supported for this instruction";
            self.nonfatal(msg)?;
        } else if insn.rex & REX_H != 0 {
            self.nonfatal("cannot use high byte register in this instruction")?;
        } else {
            insn.rex |= REX_2 | REX_P;
            return Ok(Some(2));
        }
        Ok(None)
    }

    fn rex_size(&mut self, insn: &mut Insn, lock: &mut bool) -> Result<Option<i64>, Halt> {
        if insn.rex & REX_H != 0 {
            self.nonfatal("cannot use high byte register in this instruction")?;
            return Ok(None);
        } else if insn.bits == 64 {
            insn.rex = insn.rex & !REX_L | REX_P;
        } else if insn.rex & (REX_L | REX_W | REX_BXR) == REX_L | REX_R
            && self.cpu.cpu_level_ok(IF_X86_64)
        {
            let prefix = insn.prefix(PPS_LOCK);
            if prefix != 0 {
                self.nonfatal(format!("invalid {} prefix", prefix_name(prefix)))?;
                return Ok(None);
            }
            *lock = true;
            insn.rex &= !REX_P;
        } else {
            let bits = insn.bits;
            self.nonfatal(format!("invalid operands in {bits}-bit mode"))?;
            return Ok(None);
        }
        Ok(Some(1))
    }

    /// Warns about `LOCK`, `XACQUIRE` and `XRELEASE` where they do nothing good.
    fn check_prefixes(
        &mut self,
        insn: &Insn,
        temp: &Template,
        hle: u8,
        lock_as_rex: bool,
    ) -> Result<(), Halt> {
        let locked = insn.prefix(PPS_LOCK) == P_LOCK;
        let memory = |number| is_class(MEMORY, insn.operand(number).kind);
        if !lock_as_rex && locked {
            let lockable =
                temp.flags.has(IF_LOCK) && memory(0) || temp.flags.has(IF_LOCK1) && memory(1);
            if !lockable {
                self.warn(WARN_PREFIX_LOCK_ERROR, "instruction is not lockable")?;
            } else if insn.opcode == I_XCHG {
                let msg = "superfluous LOCK prefix on XCHG instruction";
                self.warn(WARN_PREFIX_LOCK_XCHG, msg)?;
            }
        }

        let rep = insn.prefix(PPS_REP);
        if !matches!(rep, P_XACQUIRE | P_XRELEASE) {
            return Ok(());
        }
        let fine = hle == 2 || hle == 1 && rep == P_XRELEASE;
        let name = prefix_name(rep);
        if !memory(0) || !fine && hle != 3 {
            let msg = format!("{name} invalid with this instruction");
            self.warn(WARN_PREFIX_HLE, msg)?;
        } else if hle == 3 && !locked {
            let msg = format!("{name} with this instruction requires lock");
            self.warn(WARN_PREFIX_HLE, msg)?;
        }
        Ok(())
    }

    pub(super) fn emit_prefixes(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &Insn,
        flags: &Iflags,
    ) -> Result<(), Halt> {
        let prefixes = self.legacy_prefixes(insn, flags, true)?;
        self.out_raw(be, data, &prefixes)
    }

    /// The bytes of the prefixes that stand before REX, VEX and EVEX.
    fn legacy_prefixes(
        &mut self,
        insn: &Insn,
        flags: &Iflags,
        warn: bool,
    ) -> Result<Vec<u8>, Halt> {
        let bits = insn.bits;
        let mut bytes = Vec::new();
        for (&prefix, &needed) in insn.prefixes.iter().zip(&insn.need_pfx) {
            let mut byte = prefix_byte(prefix, bits);
            if needed != 0 && needed != byte && (needed > 0 || byte > 0) {
                if matches!(
                    prefix,
                    P_NONE | P_O16 | P_O32 | P_O64 | P_A16 | P_A32 | P_A64
                ) {
                    byte = needed;
                } else if warn {
                    let name = prefix_name(prefix);
                    let msg =
                        format!("invalid prefix {name} for instruction, result may be unexpected");
                    self.warn(WARN_PREFIX_INVALID, msg)?;
                }
            }

            match prefix {
                R_CS | R_DS if flags.has(IF_JCC_HINT) => {}
                R_CS | R_DS | R_ES | R_SS => {
                    if warn && bits == 64 {
                        let name = prefix_name(prefix);
                        let msg = format!("{name} segment override will be ignored in 64-bit mode");
                        self.warn(WARN_PREFIX_SEG, msg)?;
                    }
                }
                P_A16 => {
                    if bits == 64 {
                        self.nonfatal("16-bit addressing is not supported in 64-bit mode")?;
                    }
                }
                P_A64 => {
                    if bits != 64 {
                        self.nonfatal("64-bit addressing is only supported in 64-bit mode")?;
                    }
                }
                P_O64 => {
                    if bits != 64 {
                        self.nonfatal("64-bit operand size is only supported in 64-bit mode")?;
                    }
                }
                _ => match byte {
                    // VEX and EVEX contain these.
                    0x66 | 0xf2 | 0xf3 if insn.rex & (REX_V | REX_EV) != 0 => byte = PFE_NULL,
                    PFE_ERR => {
                        let name = prefix_name(prefix);
                        self.nonfatal(format!("invalid use of {name} prefix"))?;
                    }
                    PFE_WHAT => {
                        let name = prefix_name(prefix);
                        self.nonfatal(format!("{name} cannot be used as a prefix"))?;
                    }
                    _ => {}
                },
            }
            if let Ok(byte) = u8::try_from(byte) {
                bytes.push(byte);
            }
        }
        Ok(bytes)
    }
}

/// Whether the VEX prefix needs three bytes.
pub(super) fn long_vex(insn: &Insn) -> bool {
    insn.vex_cm != 1 || insn.rex & (REX_B | REX_X | REX_W) != 0 || insn.prefix(PPS_REX) == P_VEX3
}

/// Selects the address size of a code from 0310 to 0313. The result is false when a prefix
/// asks for another size.
fn address_size(insn: &mut Insn, code: u8) -> bool {
    let bits = insn.bits;
    let prefix = insn.prefix(PPS_ASIZE);
    let (size, wanted, possible, by_asp) = match code {
        0o310 => (16, P_A16, bits != 64, bits == 32),
        0o311 => (32, P_A32, true, bits != 32),
        _ => (64, P_A64, bits == 64, false),
    };
    insn.addr_size = size;
    if !possible || prefix != 0 && prefix != wanted && !(by_asp && prefix == P_ASP) {
        return false;
    }
    if prefix == 0 {
        insn.set_prefix(PPS_ASIZE, wanted);
    }
    true
}

/// The bytes that the instruction needs in place of prefixes.
fn needed_prefixes(insn: &mut Insn, code: u8) {
    let needed: &[(u32, i32)] = match code {
        0o331 => &[(PPS_REP, PFE_NULL)],
        0o332 => &[(PPS_REP, 0xf2)],
        0o333 => &[(PPS_REP, 0xf3)],
        0o360 => &[(PPS_REP, PFE_NULL), (PPS_OSIZE, PFE_NULL)],
        0o361 => &[(PPS_REP, PFE_NULL), (PPS_OSIZE, 0x66)],
        0o364 => &[(PPS_OSIZE, PFE_NULL)],
        0o365 => &[(PPS_ASIZE, PFE_NULL)],
        0o366 => &[(PPS_OSIZE, 0x66)],
        0o367 => &[(PPS_ASIZE, 0x67)],
        _ => &[],
    };
    for &(slot, byte) in needed {
        if let Some(place) = insn.need_pfx.get_mut(slot as usize) {
            *place = byte;
        }
    }
}
