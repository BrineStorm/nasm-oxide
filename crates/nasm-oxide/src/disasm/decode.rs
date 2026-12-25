//! Finds the instruction that a run of bytes stands for and writes it as text.

use super::byte;
use super::prefix::{self, Prefixes, RexType};
use super::sync::Sync;
use crate::bytes::bfmt;
use crate::encode::ea::disp8_shift;
use crate::encode::generate::is_hint_nop;
use crate::encode::*;
use crate::generated::disasm::*;
use crate::generated::iflags::*;
use crate::generated::registers::*;
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{
    Iflags, Opcode, Template, disasm_templates, register_flags, register_name,
};

// What is known about an operand. The size of its address is in the bits from 8.
const SEG_RELATIVE: u32 = 1;
const SEG_RMREG: u32 = 2;
const SEG_SIGNED: u32 = 128;
const SEG_RMMEM: u32 = 256;
const SEG_DFV: u32 = 512;
const SEG_BITMASK: u32 = (16 | 32 | 64) << 8;

/// The kind of the index register in an address.
#[derive(Clone, Copy, PartialEq, Eq)]
enum Index {
    General,
    Xmm,
    Ymm,
    Zmm,
}

#[derive(Clone, Copy, Debug, Default)]
struct Operand {
    kind: u64,
    segment: u32,
    basereg: i32,
    indexreg: i32,
    scale: u32,
    disp_size: i32,
    offset: i64,
    /// The address counts from the next instruction.
    rel: bool,
}

impl Operand {
    fn set_asize(&mut self, asize: i32) {
        self.segment = self.segment & !SEG_BITMASK | (asize as u32) << 8;
    }

    fn asize(&self) -> i32 {
        ((self.segment & SEG_BITMASK) >> 8) as i32
    }

    fn set_value(&mut self, value: i64, bits: i32) {
        self.offset = value;
        self.disp_size = bits;
    }

    fn set_relative(&mut self, value: i64, bits: i32, asize: i32) {
        self.set_value(value, bits);
        self.set_asize(asize);
        self.segment |= SEG_RELATIVE;
    }

    fn set_register(&mut self, register: i32) {
        self.basereg = register;
        self.segment |= SEG_RMREG;
    }
}

#[derive(Clone, Debug, Default)]
struct Found {
    /// The flags of the prefix that the template needs or implies.
    rex: u32,
    /// Bytecodes can name eight operands, although no instruction has as many.
    operands: [Operand; 8],
    prefixes: [i32; MAXPREFIX as usize],
    tuple: u8,
}

impl Found {
    fn operand(&mut self, number: u8) -> Option<&mut Operand> {
        self.operands.get_mut(usize::from(number))
    }

    fn prefix(&mut self, place: u32) -> Option<&mut i32> {
        self.prefixes.get_mut(place as usize)
    }

    /// Adds a prefix to an empty place.
    fn add_prefix(&mut self, place: u32, prefix: i32) -> Option<()> {
        let slot = self.prefix(place)?;
        if *slot != 0 {
            return None;
        }
        *slot = prefix;
        Some(())
    }
}

/// The bytes after the prefixes.
struct Cursor<'a> {
    data: &'a [u8],
    at: usize,
}

impl Cursor<'_> {
    fn u8(&mut self) -> u8 {
        let value = byte(self.data, self.at);
        self.at = self.at.wrapping_add(1);
        value
    }

    fn i8(&mut self) -> i64 {
        i64::from(self.u8() as i8)
    }

    /// The next number, which has this many bits.
    fn unsigned(&mut self, bits: i32) -> i64 {
        let mut value = 0;
        for shift in (0..bits as u32).step_by(8) {
            value |= i64::from(self.u8()).wrapping_shl(shift);
        }
        value
    }

    fn signed(&mut self, bits: i32) -> i64 {
        let value = self.unsigned(bits);
        match bits {
            16 => i64::from(value as i16),
            32 => i64::from(value as i32),
            _ => value,
        }
    }
}

fn numbered(table: &[i32; 32], number: u32) -> i32 {
    table.get(number as usize).copied().unwrap_or(0)
}

/// The register of a class, or 0. The number includes the bits of the prefix.
fn which_register(mut flags: u64, number: u32, rex: u32) -> i32 {
    static CLASSES: [&[i32; 32]; 15] = [
        &RD_REG16,
        &RD_REG32,
        &RD_REG64,
        &RD_SREG,
        &RD_CREG,
        &RD_DREG,
        &RD_TREG,
        &RD_FPUREG,
        &RD_MMXREG,
        &RD_XMMREG,
        &RD_YMMREG,
        &RD_ZMMREG,
        &RD_OPMASKREG,
        &RD_BNDREG,
        &RD_TMMREG,
    ];
    if number >= 32 || flags & (REGISTER | REGMEM) == 0 {
        return 0;
    }
    if flags & REG_CLASS_GPR == 0 {
        flags &= !SIZE_MASK;
    }
    if is_class(REG_CLASS_GPR | BITS8, flags) {
        let table = if rex & (REX_P | REX_NH) != 0 {
            &RD_REG8_REX
        } else {
            &RD_REG8
        };
        return numbered(table, number);
    }
    CLASSES
        .iter()
        .map(|table| numbered(table, number))
        .find(|register| is_class(flags, register_flags(*register)))
        .unwrap_or(0)
}

fn base_register(flags: u64, number: u32, rex: u32, prefix: &Prefixes) -> i32 {
    let high = if flags & REG_CLASS_VECTOR != 0 {
        prefix.rex.bregbv
    } else {
        prefix.rex.breg
    };
    which_register(flags, number.wrapping_add(high), rex)
}

fn reg_register(flags: u64, number: u32, rex: u32, prefix: &Prefixes) -> i32 {
    which_register(flags, number.wrapping_add(prefix.rex.rreg), rex)
}

/// The only register that an operand of this kind can be.
fn implicit_register(flags: u64) -> i32 {
    match flags {
        REG_AL => R_AL,
        REG_AX => R_AX,
        REG_EAX => R_EAX,
        REG_RAX => R_RAX,
        REG_DL => R_DL,
        REG_DX => R_DX,
        REG_EDX => R_EDX,
        REG_RDX => R_RDX,
        REG_CL => R_CL,
        REG_CX => R_CX,
        REG_ECX => R_ECX,
        REG_RCX => R_RCX,
        FPU0 => R_ST0,
        XMM0 => R_XMM0,
        YMM0 => R_YMM0,
        ZMM0 => R_ZMM0,
        REG_ES => R_ES,
        REG_CS => R_CS,
        REG_SS => R_SS,
        REG_DS => R_DS,
        REG_FS => R_FS,
        REG_GS => R_GS,
        OPMASK0 => R_K0,
        _ => 0,
    }
}

/// Reads the rest of an address after its ModRM byte.
fn effective_address(
    data: &mut Cursor<'_>,
    modrm: u8,
    bits: i32,
    kind: Index,
    op: &mut Operand,
    (rex, tuple): (u32, u8),
    prefix: &Prefixes,
) -> Option<()> {
    let mut mode = modrm >> 6;
    let low = u32::from(modrm & 7);
    let asize = prefix.asize;

    if mode == 3 {
        op.set_register(base_register(op.kind, low, rex, prefix));
        return (op.basereg != 0).then_some(());
    }

    op.disp_size = 0;
    op.rel = false;
    op.set_asize(asize);
    op.segment |= SEG_RMMEM;
    op.basereg = 0;
    op.indexreg = 0;
    let size = if asize == 16 {
        if kind != Index::General {
            return None;
        }
        op.scale = 1;
        (op.basereg, op.indexreg) = match low {
            0 => (R_BX, R_SI),
            1 => (R_BX, R_DI),
            2 => (R_BP, R_SI),
            3 => (R_BP, R_DI),
            4 => (R_SI, 0),
            5 => (R_DI, 0),
            6 => (R_BP, 0),
            _ => (R_BX, 0),
        };
        if mode == 0 && low == 6 {
            op.basereg = 0;
            mode = 2;
        }
        16
    } else {
        let registers = if asize == 64 { &RD_REG64 } else { &RD_REG32 };
        let mut base = low;
        if low == 4 {
            let sib = u32::from(data.u8());
            let index = sib >> 3 & 7;
            base = sib & 7;
            op.scale = 1u32.wrapping_shl(sib >> 6);
            let vector = index.wrapping_add(prefix.rex.xregxv);
            op.indexreg = match kind {
                Index::Xmm => numbered(&RD_XMMREG, vector),
                Index::Ymm => numbered(&RD_YMMREG, vector),
                Index::Zmm => numbered(&RD_ZMMREG, vector),
                Index::General => match index.wrapping_add(prefix.rex.xreg) {
                    // The stack pointer cannot be an index.
                    4 => 0,
                    index => numbered(registers, index),
                },
            };
        } else if kind != Index::General {
            return None;
        }
        if base == 5 && mode == 0 {
            if low != 4 && bits == 64 {
                op.rel = true;
                op.segment |= SEG_RELATIVE;
            }
            mode = 2;
        } else {
            op.basereg = numbered(registers, base.wrapping_add(prefix.rex.breg));
        }
        32
    };
    match mode {
        1 => {
            let offset = data.i8().wrapping_shl(disp8_shift(0, tuple));
            op.set_value(offset, 8);
        }
        2 => op.set_value(data.signed(size), size),
        _ => {}
    }
    Some(())
}

/// Compares the bytes after the prefixes with a template. Returns how many of them it takes.
fn matches(data: &[u8], prefix: &Prefixes, t: &Template, bits: i32) -> Option<(Found, usize)> {
    let has = |flag| t.flags.has(flag);
    let mut data = Cursor { data, at: 0 };
    let mut found = Found::default();
    let mut code = 0usize;
    let mut next = || {
        let value = byte(t.code, code);
        code = code.wrapping_add(1);
        value
    };
    let mut a_used = false;
    let mut o_used = false;
    let mut osize = prefix.osize;
    let asize = prefix.asize;
    let defosize = if bits == 16 { 16 } else { 32 };
    let mut opex = 0u8;
    let regmask = if bits == 64 { 31 } else { 7 };
    let mut kind = Index::General;
    let mut decoflags = 0;

    if bits == 64 && prefix.rex.w && (prefix.rex.kind < RexType::Vex || has(IF_WW)) {
        osize = 64;
    }

    let templates = t.opd.iter().zip(&t.deco).take(usize::from(t.operands));
    for (op, (flags, deco)) in found.operands.iter_mut().zip(templates) {
        op.kind = *flags;
        // The mode is among the flags too.
        op.segment = bits as u32;
        if is_class(IMMEDIATE, *flags) {
            op.set_asize(bits);
        } else {
            op.set_asize(asize);
            if is_class(MEM_OFFS, *flags) {
                a_used = true;
                op.segment |= SEG_RMMEM;
            }
        }
        decoflags |= *deco;
    }

    // Only EVEX has decorators.
    if decoflags != 0 && prefix.rex.kind != RexType::Evex {
        return None;
    }
    found.rex = prefix.rex.flags;
    if has(if bits == 64 { IF_NOLONG } else { IF_LONG }) {
        return None;
    }

    let mut drep = match prefix.rep {
        0xf2 if has(IF_BND) => P_BND,
        0xf2 => P_REPNE,
        0xf3 => P_REP,
        _ => 0,
    };
    let mut dwait = if prefix.wait { P_WAIT } else { 0 };
    let mut dlock = if prefix.lock { P_LOCK } else { 0 };

    loop {
        let c = next();
        let op1 = (c & 3) | (opex & 1) << 2;
        let op2 = (c >> 3 & 3) | (opex & 2) << 1;
        opex = 0;

        let rex = prefix.rex.flags;
        let vector = found.rex & (REX_V | REX_EV) != 0;
        let ok = match c {
            0 => break,
            0o1..=0o4 => (0..c).all(|_| next() == data.u8()),
            0o5..=0o7 => {
                opex = c;
                true
            }
            0o10..=0o13 => {
                let number = data.u8().wrapping_sub(next());
                let flags = found.rex;
                let op = found.operand(op1)?;
                if number <= 7 {
                    let register = base_register(op.kind, u32::from(number), flags, prefix);
                    op.set_register(register);
                }
                number <= 7
            }
            // The separate index of an MIB address.
            0o14..=0o17 => true,
            0o274..=0o277 => {
                let op = found.operand(op1)?;
                op.set_value(data.i8(), 8);
                op.segment |= SEG_SIGNED;
                true
            }
            0o300..=0o303 => {
                let value = data.unsigned(8);
                found.operand(op1)?.set_value(value, 8);
                is_hint_nop(value)
            }
            0o20..=0o27 => {
                found.operand(op1)?.set_value(data.unsigned(8), 8);
                true
            }
            0o30..=0o33 => {
                found.operand(op1)?.set_value(data.unsigned(16), 16);
                true
            }
            0o34..=0o37 => {
                let size = if osize == 32 { 32 } else { 16 };
                found.operand(op1)?.set_value(data.unsigned(size), size);
                true
            }
            0o40..=0o43 => {
                found.operand(op1)?.set_value(data.unsigned(32), 32);
                true
            }
            0o254..=0o257 => {
                found.operand(op1)?.set_value(data.signed(32), 32);
                true
            }
            0o44..=0o47 => {
                let op = found.operand(op1)?;
                op.disp_size = asize;
                if matches!(asize, 16 | 32 | 64) {
                    op.offset = data.unsigned(asize);
                }
                true
            }
            0o50..=0o53 => {
                let op = found.operand(op1)?;
                op.set_value(data.i8(), 8);
                op.segment |= SEG_RELATIVE;
                true
            }
            0o54..=0o57 => {
                found.operand(op1)?.set_value(data.unsigned(64), 64);
                true
            }
            0o60..=0o63 => {
                let op = found.operand(op1)?;
                op.set_relative(data.signed(16), 16, 16);
                true
            }
            0o64..=0o67 => {
                let (size, asize) = match (bits, osize) {
                    (64, _) => (32, 64),
                    (_, 32) => (32, 32),
                    _ => (16, 16),
                };
                let op = found.operand(op1)?;
                op.set_relative(data.signed(size), size, asize);
                true
            }
            0o70..=0o73 => {
                let asize = if bits == 64 { 64 } else { 32 };
                let op = found.operand(op1)?;
                op.set_relative(data.signed(32), 32, asize);
                true
            }
            0o100..=0o103 | 0o110..=0o113 | 0o120..=0o123 | 0o130..=0o133 => {
                let modrm = data.u8();
                let flags = found.rex;
                let info = (flags, found.tuple);
                let op = found.operand(op2)?;
                effective_address(&mut data, modrm, bits, kind, op, info, prefix)?;
                a_used |= op.segment & SEG_RMMEM != 0;
                let op = found.operand(op1)?;
                let number = u32::from(modrm >> 3 & 7);
                op.set_register(reg_register(op.kind, number, flags, prefix));
                op.basereg != 0
            }
            0o171 => {
                let template = next();
                let value = data.u8();
                let flags = found.rex;
                let op = found.operand((op2 & !3) | (template >> 3 & 3))?;
                let number = u32::from(value >> 3 & 7);
                op.set_register(reg_register(op.kind, number, flags, prefix));
                (value ^ template) & !0o70 == 0 && op.basereg != 0
            }
            0o172..=0o177 => {
                let value = data.u8();
                let mut ok = true;
                let register = match c {
                    0o172 => {
                        let operands = next();
                        found.operand(operands & 7)?.offset = i64::from(value & 7);
                        operands >> 3 & 7
                    }
                    0o173 => {
                        let operands = next();
                        ok = (operands ^ value) & 7 == 0;
                        operands >> 4 & 7
                    }
                    _ => op1,
                };
                let flags = found.rex;
                let op = found.operand(register)?;
                let number = u32::from(value >> 4 | (value & 8) << 1) & regmask;
                op.set_register(base_register(op.kind, number, flags, prefix));
                ok && op.basereg != 0
            }
            0o200..=0o237 => {
                let modrm = data.u8();
                if modrm >> 3 & 7 != c & 7 {
                    return None;
                }
                let info = (found.rex, found.tuple);
                let op = found.operand(op2)?;
                effective_address(&mut data, modrm, bits, kind, op, info, prefix)?;
                a_used |= op.segment & SEG_RMMEM != 0;
                true
            }
            0o240..=0o243 | 0o250 => {
                if prefix.rex.kind != RexType::Evex {
                    return None;
                }
                found.rex |= REX_EV;
                let template = u32::from_le_bytes([0x62, next(), next(), next()]);
                let tuple = next();
                let mut mismatch = prefix.rex.raw ^ template;
                // The tuple is read as a ModRM code here.
                let memory = matches!(tuple & 0o344, 0o100 | 0o200)
                    && byte(data.data, data.at.wrapping_add(1)) < 0o300;
                let mut mask = !(EVEX_B4 | EVEX_R4 | EVEX_B3 | EVEX_X3 | EVEX_R3 | EVEX_X4);
                if c != 0o250 || (memory && !has(IF_SCC)) {
                    mask &= !EVEX_V4;
                }
                let flags = found.rex;
                let op = found.operand(op1)?;
                let field = if c == 0o250 {
                    0
                } else if is_class(IMMEDIATE, op.kind) {
                    op.offset = i64::from(mismatch >> 19 & 15);
                    if has(IF_DFV) {
                        op.segment |= SEG_DFV;
                    }
                    15
                } else {
                    let number = if kind == Index::General {
                        prefix.rex.vreg
                    } else {
                        prefix.rex.vregxv
                    };
                    op.set_register(which_register(op.kind, number & regmask, flags));
                    if op.basereg == 0 {
                        return None;
                    }
                    regmask & 15
                };
                mask &= !(field << 19);
                if prefix.rex.w {
                    found.rex |= REX_W;
                }
                if has(IF_WIG) {
                    found.rex = found.rex & !REX_W | REX_NW;
                    mask &= !EVEX_W;
                }
                if has(IF_LIG) || prefix.rex.b && !memory {
                    mask &= !EVEX_LL;
                }
                if decoflags & MASK != 0 {
                    mismatch &= !EVEX_AAA;
                }
                if decoflags & Z != 0 {
                    mask &= !EVEX_Z;
                }
                if has(IF_NF_E) {
                    mask &= !EVEX_NF;
                    if prefix.rex.nf {
                        *found.prefix(PPS_NF)? = P_NF;
                    }
                }
                if has(IF_ZU_E) {
                    mask &= !EVEX_ZU;
                    if prefix.rex.b {
                        *found.prefix(PPS_ZU)? = P_ZU;
                    }
                }
                found.tuple = tuple.wrapping_sub(0o300);
                mismatch & mask == 0
            }
            0o260..=0o263 | 0o270 => {
                let map = next();
                let fields = next();
                found.rex |= REX_V;
                let flags = found.rex;
                let fits = prefix.rex.kind == RexType::Vex
                    && u32::from(map & 0x1f) == prefix.rex.map
                    && (has(IF_WIG) || prefix.rex.w == (fields & 0x80 != 0))
                    && u32::from(fields & 3) == prefix.rex.pp
                    && (has(IF_LIG) || u32::from(fields >> 2 & 3) == prefix.rex.l);
                if !fits {
                    return None;
                }
                if c == 0o270 {
                    prefix.rex.vreg == 0
                } else {
                    let op = found.operand(op1)?;
                    op.set_register(which_register(op.kind, prefix.rex.vreg, flags));
                    op.basereg != 0
                }
            }
            0o271..=0o273 => {
                if c != 0o273 || prefix.lock {
                    match prefix.rep {
                        0xf3 => drep = P_XRELEASE,
                        0xf2 if c != 0o271 => drep = P_XACQUIRE,
                        _ => {}
                    }
                }
                true
            }
            0o310..=0o313 => {
                a_used = true;
                asize
                    == match c {
                        0o310 => 16,
                        0o311 => 32,
                        0o312 => bits,
                        _ => 64,
                    }
            }
            0o314 => rex & REX_B == 0,
            0o315 => rex & REX_X == 0,
            0o316 => rex & REX_R == 0,
            0o317 => rex & REX_W == 0,
            0o320..=0o322 => {
                let size = match c {
                    0o320 => 16,
                    0o321 => 32,
                    _ => defosize,
                };
                if vector {
                    osize = size;
                }
                o_used = true;
                osize == size
            }
            0o327 if bits != 64 => true,
            0o323 | 0o327 => {
                if osize != 16 {
                    osize = 64;
                }
                found.rex |= REX_NW;
                true
            }
            0o324 => {
                o_used = true;
                osize == 64
            }
            0o325 => {
                found.rex |= REX_NH;
                true
            }
            0o326 => prefix.rep != 0xf3,
            0o331 => prefix.rep == 0,
            0o332 | 0o333 => {
                drep = 0;
                prefix.rep == if c == 0o332 { 0xf2 } else { 0xf3 }
            }
            0o334 => {
                if bits != 64 && prefix.lock {
                    found.rex |= REX_R;
                    dlock = 0;
                }
                true
            }
            0o335 => {
                if drep == P_REP {
                    drep = P_REPE;
                }
                true
            }
            0o330 | 0o336 | 0o337 | 0o370 | 0o371 => true,
            0o340 => false,
            0o341 => {
                dwait = 0;
                prefix.wait
            }
            0o342 => {
                o_used = true;
                osize == bits
            }
            0o344..=0o347 => {
                found.rex |= match c {
                    0o344 => REX_B,
                    0o345 => REX_X,
                    0o346 => REX_R,
                    _ => REX_W,
                };
                true
            }
            0o350 | 0o351 => {
                found.rex |= if c == 0o350 { REX_2 } else { REX_2 | REX_W };
                prefix.rex.kind == RexType::Rex2
            }
            // The table for the map has only templates of the map.
            0o355..=0o357 => prefix.rex.map == u32::from(c & 3),
            0o360 => !prefix.osp && prefix.rep == 0,
            0o361 => {
                o_used = true;
                prefix.osp && prefix.rep == 0
            }
            0o364 => !prefix.osp,
            0o365 => !prefix.asp,
            0o366 => {
                o_used = true;
                prefix.osp
            }
            0o367 => {
                a_used = true;
                prefix.asp
            }
            0o374..=0o376 => {
                kind = match c {
                    0o374 => Index::Xmm,
                    0o375 => Index::Ymm,
                    _ => Index::Zmm,
                };
                true
            }
            // The original prints a message. A test checks that no template has other codes.
            _ => false,
        };
        if !ok {
            return None;
        }
    }

    // The kind of the prefix differs, or bits that the template needs are missing.
    let flags = prefix.rex.flags;
    if (flags ^ found.rex) & (REX_V | REX_EV) != 0
        || found.rex & !flags & (REX_2 | REX_P | REX_B | REX_X | REX_R | REX_W) != 0
    {
        return None;
    }

    if dlock != 0 {
        if found.rex & (REX_V | REX_EV) != 0 || !has(IF_LOCK) {
            return None;
        }
        *found.prefix(PPS_LOCK)? = dlock;
    }
    if drep != 0 {
        found.add_prefix(PPS_REP, drep)?;
    }
    *found.prefix(PPS_WAIT)? = dwait;

    if prefix.rex.w && osize == 64 && found.rex & REX_NW != 0 {
        o_used = false;
    }
    if !o_used {
        let name = if prefix.osp {
            match (osize, bits) {
                (16, 16) => P_OSP,
                (16, _) => P_O16,
                (32, 16) => P_O32,
                _ => P_OSP,
            }
        } else if prefix.rex.w && osize == 64 {
            P_O64
        } else {
            0
        };
        found.add_prefix(PPS_OSIZE, name)?;
    }

    if has(IF_JCC_HINT) {
        match prefix.seg {
            0x2e => *found.prefix(PPS_SEG)? = P_PN,
            0x3e => *found.prefix(PPS_SEG)? = P_PT,
            _ => {}
        }
    }
    if !a_used {
        // A segment that no address shows.
        let segment = found.prefix(PPS_SEG)?;
        if *segment == 0 {
            *segment = prefix.segover;
        }
        if prefix.asp {
            let name = if asize == 16 { P_A16 } else { P_A32 };
            found.add_prefix(PPS_ASIZE, name)?;
        }
    }
    if has(IF_NF_R) {
        *found.prefix(PPS_NF)? = P_NF;
    }
    if has(IF_ZU_R) {
        *found.prefix(PPS_ZU)? = P_ZU;
    }
    if has(IF_LATEVEX) && prefix.rex.kind == RexType::Vex {
        *found.prefix(PPS_REX)? = P_VEX;
    }
    if prefix.rex.raw & 0x0080_7fff == 0x61c4 {
        // The shorter prefix would do.
        *found.prefix(PPS_REX)? = P_VEX3;
    }

    for op in found.operands.iter_mut().take(usize::from(t.operands)) {
        if op.segment & SEG_RMREG != 0 {
            op.kind = register_flags(op.basereg);
        } else if op.segment & SEG_RMMEM != 0 {
            op.kind = op.kind & !(REGISTER | IMMEDIATE) | MEMORY;
        } else if is_class(REGISTER, op.kind) && op.basereg == 0 {
            op.set_register(implicit_register(op.kind));
            if op.basereg == 0 {
                return None;
            }
        }
    }
    Some((found, data.at))
}

/// Whether the operands have the types of the template.
fn types_fit(found: &Found, t: &Template) -> bool {
    let operands = found.operands.iter().zip(&t.opd);
    operands.take(usize::from(t.operands)).all(|(op, flags)| {
        let mut flags = *flags;
        if !is_class(REG_GPR, op.kind) {
            flags &= !SIZE_MASK;
        }
        if is_class(IMMEDIATE, flags) {
            flags &= !SUBCLASS_MASK;
        }
        is_class(flags, op.kind)
    })
}

/// Drops the sizes that follow from those of other operands.
fn remove_redundant_sizes(operands: &mut [Operand], t: &Template) {
    let same = t.flags.0.first().copied().unwrap_or(0) & 0x1f;
    let has = |number: usize| same.wrapping_shr(number as u32) & 1 != 0;
    let mut sized = 0;
    for (number, op) in operands.iter().enumerate() {
        if has(number) && op.kind & REGISTER != 0 {
            sized |= op.kind & SIZE_MASK;
        }
    }
    for (number, op) in operands.iter_mut().enumerate() {
        if sized.count_ones() > 1 {
            break;
        }
        if has(number) {
            if op.kind & SIZE_MASK == sized {
                op.kind &= !sized;
            } else {
                sized |= op.kind & SIZE_MASK;
            }
        }
    }
}

fn mask_decorators(out: &mut Vec<u8>, deco: u16, prefix: &Prefixes) {
    if deco & MASK != 0 && prefix.rex.aaa != 0 {
        let name = name_of(numbered(&RD_OPMASKREG, prefix.rex.aaa));
        out.extend(bfmt!("{", name, "}"));
        if deco & Z != 0 && prefix.rex.z {
            out.extend(b"{z}");
        }
    }
}

fn name_of(register: i32) -> &'static str {
    register_name(register).unwrap_or("")
}

fn push_hex(out: &mut Vec<u8>, value: i64) {
    out.extend(format!("0x{value:x}").bytes());
}

fn index_text(out: &mut Vec<u8>, op: &Operand) {
    out.extend(name_of(op.indexreg).bytes());
    if op.scale > 1 {
        out.extend(format!("*{}", op.scale).bytes());
    }
}

#[derive(Clone, Copy)]
pub(super) struct Settings {
    pub(super) bits: i32,
    /// The flags of the vendor whose instructions are better.
    pub(super) prefer: Iflags,
}

/// The instruction at the start of `data` as text, and its length.
pub(super) fn disassemble(
    data: &[u8],
    settings: Settings,
    offset: u64,
    mut autosync: Option<&mut Sync>,
) -> Option<(Vec<u8>, usize)> {
    let bits = settings.bits;
    let (prefix, start) = prefix::parse(data, bits)?;
    let rest = data.get(start..)?;
    // `WAIT` is not a part of the instruction.
    let most = 15usize
        .wrapping_add(usize::from(prefix.wait))
        .wrapping_sub(start);

    let mut best: Option<(Opcode, Template, Found, usize)> = None;
    let mut rank = (usize::MAX, [u32::MAX; IF_FIELD_COUNT]);
    for (opcode, template) in disasm_templates(prefix.rex.xmap, byte(rest, 0)) {
        // The mode has 8 bits here.
        let mode = i32::from(bits as u8);
        let Some((found, length)) = matches(rest, &prefix, &template, mode) else {
            continue;
        };
        if length == 0 || length > most || !types_fit(&found, &template) {
            continue;
        }
        // A template that includes the prefixes is better, and then one of the chosen vendor.
        let count = found.prefixes.iter().filter(|name| **name != 0).count();
        let mut goodness = Iflags::default();
        for vendor in [IF_CYRIX, IF_AMD] {
            goodness.set(vendor, template.flags.has(vendor));
        }
        for (field, other) in goodness.0.iter_mut().zip(settings.prefer.0) {
            *field ^= other;
        }
        goodness.0.reverse();
        let last = template.flags.has(IF_BESTDIS);
        if (count, goodness.0) < rank {
            rank = (count, goodness.0);
            best = Some((opcode, template, found, length));
        }
        if last {
            break;
        }
    }
    let (opcode, template, mut found, length) = best?;
    let length = length.wrapping_add(start);

    let mut out = Vec::new();
    for name in found.prefixes.into_iter().filter(|name| *name != 0) {
        out.extend(bfmt!(prefix_name(name), " "));
    }
    out.extend(opcode.name());

    let operands = found
        .operands
        .get_mut(..usize::from(template.operands))
        .unwrap_or_default();
    remove_redundant_sizes(operands, &template);

    let mut separator = b' ';
    for (number, (op, deco)) in operands.iter().zip(template.deco).enumerate() {
        let mut kind = op.kind;
        let mut value = op.offset;
        let asize = op.asize();
        let relative = op.segment & SEG_RELATIVE != 0;

        out.push(separator);
        if relative {
            // The bits of the address that do not count.
            let unused = 64i32.wrapping_sub(asize) as u32;
            value = value
                .wrapping_add(offset as i64)
                .wrapping_add(length as i64);
            value = (value as u64).wrapping_shl(unused).wrapping_shr(unused) as i64;
            if kind & (IMMEDIATE | SIZE_MASK) == IMMEDIATE && asize != bits {
                kind |= match asize {
                    16 => BITS16,
                    32 => BITS32,
                    64 => BITS64,
                    _ => 0,
                };
            }
            if let Some(sync) = autosync.as_deref_mut() {
                sync.add(value as u64, 0);
            }
        }
        separator = if kind & COLON != 0 { b':' } else { b',' };

        if kind & (REGISTER | FPUREG) != 0 || op.segment & SEG_RMREG != 0 {
            if kind & TO != 0 {
                out.extend(b"to ");
            }
            out.extend(name_of(op.basereg).bytes());
            let set = (kind & REGSET_MASK) >> REGSET_SHIFT;
            if set != 0 {
                let more = set.wrapping_mul(2).wrapping_sub(1);
                out.extend(format!("+{more}").bytes());
            }
            mask_decorators(&mut out, deco, &prefix);
            if prefix.rex.b && deco & ER != 0 {
                let name = match prefix.rex.l {
                    0 => ",{rn-sae}",
                    1 => ",{rd-sae}",
                    2 => ",{ru-sae}",
                    _ => ",{rz-sae}",
                };
                out.extend(name.bytes());
            } else if prefix.rex.b && deco & SAE != 0 {
                out.extend(b",{sae}");
            }
        } else if kind & IMMEDIATE != 0 {
            if is_class(UNITY, kind) {
                out.push(b'1');
            } else if op.segment & SEG_DFV != 0 {
                let set: Vec<&str> = [(1, "cf"), (2, "zf"), (4, "sf"), (8, "of")]
                    .iter()
                    .filter(|(flag, _)| value & flag != 0)
                    .map(|(_, name)| *name)
                    .collect();
                out.extend(b"{dfv=");
                out.extend(set.join(",").bytes());
                out.push(b'}');
                separator = b' ';
            } else {
                let sizes = [
                    (BITS8, "byte "),
                    (BITS16, "word "),
                    (BITS32, "dword "),
                    (BITS64, "qword "),
                    (NEAR, "near "),
                    (SHORT, "short "),
                ];
                let size = sizes.iter().find(|(flag, _)| kind & flag != 0);
                if let Some((flag, name)) = size.filter(|_| !relative) {
                    out.extend(name.bytes());
                    if *flag == BITS8 && op.segment & SEG_SIGNED != 0 {
                        out.push(if value < 0 { b'-' } else { b'+' });
                        value = value.wrapping_abs();
                    }
                }
                push_hex(&mut out, value);
            }
        } else if is_class(REGMEM, kind) {
            memory_text(
                &mut out,
                &Operand { kind, ..*op },
                value,
                deco,
                &template,
                &prefix,
                bits,
            );
        } else {
            out.extend(format!("<operand{number}>").bytes());
        }
    }
    Some((out, length))
}

fn memory_text(
    out: &mut Vec<u8>,
    op: &Operand,
    value: i64,
    deco: u16,
    template: &Template,
    prefix: &Prefixes,
    bits: i32,
) {
    let broadcast = prefix.rex.b && deco & BRDCAST_MASK != 0;
    let sizes = [
        (BITS8, "byte "),
        (BITS16, "word "),
        (BITS32, "dword "),
        (BITS64, "qword "),
        (BITS80, "tword "),
    ];
    let vectors = [
        (BITS128, "oword "),
        (BITS256, "yword "),
        (BITS512, "zword "),
    ];
    let vectors = if broadcast { &[][..] } else { &vectors };
    for (flag, name) in sizes.iter().chain(vectors) {
        if op.kind & flag != 0 {
            out.extend(name.bytes());
        }
    }
    if broadcast {
        // The size of one element.
        if deco & BR_BITS16 != 0 {
            out.extend(b"word ");
        } else if deco & BR_BITS32 != 0 {
            out.extend(b"dword ");
        } else if deco & BR_BITS64 != 0 {
            out.extend(b"qword ");
        }
    }
    if op.kind & FAR != 0 {
        out.extend(b"far ");
    }
    if op.kind & NEAR != 0 {
        out.extend(b"near ");
    }

    out.push(b'[');
    if prefix.segover != 0 {
        out.extend(bfmt!(name_of(prefix.segover), ":"));
    }
    let mut started = op.basereg != 0;
    out.extend(name_of(op.basereg).bytes());
    let separate = template.flags.has(IF_MIB);
    if op.indexreg != 0 && !separate {
        if started {
            out.push(b'+');
        }
        index_text(out, op);
        started = true;
    }
    if op.disp_size != 0 {
        let asize = op.asize();
        let unused = 64i32.wrapping_sub(asize) as u32;
        let usual = if asize == 16 { 16 } else { 32 };
        let signed = started || op.segment & SEG_SIGNED != 0;
        if op.rel {
            out.extend(b"rel ");
        } else if !started && bits == 64 {
            out.extend(b"abs ");
        }
        if op.disp_size != usual || !started && asize != bits {
            let name = match op.disp_size {
                16 => "word ",
                32 => "dword ",
                64 => "qword ",
                _ => "",
            };
            out.extend(name.bytes());
        }
        let mut offset = if signed || op.disp_size < asize {
            value.wrapping_shl(unused).wrapping_shr(unused)
        } else {
            (value as u64).wrapping_shl(unused).wrapping_shr(unused) as i64
        };
        if signed && offset < 0 {
            out.push(b'-');
            offset = offset.wrapping_neg();
        } else if started {
            out.push(b'+');
        }
        push_hex(out, offset);
    }
    if op.indexreg != 0 && separate {
        out.push(b',');
        index_text(out, op);
    }
    out.push(b']');

    if broadcast {
        let element = brsize_to_size(deco & BRSIZE_MASK);
        // The order of the divisions matters.
        let count = (op.kind & SIZE_MASK)
            .checked_div(BITS128)
            .unwrap_or(0)
            .wrapping_mul(BITS64)
            .checked_div(element)
            .unwrap_or(0)
            .wrapping_mul(2);
        out.extend(format!("{{1to{}}}", count as i32).bytes());
    }
    mask_decorators(out, deco, prefix);
}

/// One byte that belongs to no instruction.
pub(super) fn single_byte(value: u8, bits: i32) -> Vec<u8> {
    let name = match value {
        0xf2 => "repne",
        0xf3 => "rep",
        0x9b => "wait",
        0xf0 => "lock",
        0x2e => "cs",
        0x36 => "ss",
        0x3e => "ds",
        0x26 => "es",
        0x64 => "fs",
        0x65 => "gs",
        0x66 if bits == 16 => "o32",
        0x66 => "o16",
        0x67 if bits == 32 => "a16",
        0x67 => "a32",
        0x40 if bits == 64 => "rex",
        0x41..=0x4f if bits == 64 => {
            let mut text = b"rex.".to_vec();
            for (flag, letter) in [(8, b'w'), (4, b'r'), (2, b'x'), (1, b'b')] {
                if value & flag != 0 {
                    text.push(letter);
                }
            }
            return text;
        }
        _ => return format!("db 0x{value:02x}").into_bytes(),
    };
    name.into()
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The number of bytes after a bytecode, if the decoder knows it.
    fn arguments(code: u8) -> Option<usize> {
        Some(match code {
            0o1..=0o4 => usize::from(code),
            0o10..=0o13 | 0o171..=0o173 => 1,
            0o240..=0o243 | 0o250 => 4,
            0o260..=0o263 | 0o270 => 2,
            0o5..=0o7
            | 0o14..=0o73
            | 0o100..=0o103
            | 0o110..=0o113
            | 0o120..=0o123
            | 0o130..=0o133
            | 0o174..=0o177
            | 0o200..=0o237
            | 0o254..=0o257
            | 0o271..=0o277
            | 0o300..=0o303
            | 0o310..=0o327
            | 0o330..=0o337
            | 0o340..=0o342
            | 0o344..=0o347
            | 0o350
            | 0o351
            | 0o355..=0o357
            | 0o360
            | 0o361
            | 0o364..=0o367
            | 0o370
            | 0o371
            | 0o374..=0o376 => 0,
            _ => return None,
        })
    }

    #[test]
    fn known_bytecodes() {
        let mut count = 0;
        for map in 0..MAPS as u32 {
            for first in 0..=255 {
                for (opcode, template) in disasm_templates(map, first) {
                    let mut code = template.code;
                    while code[0] != 0 {
                        let length = arguments(code[0]);
                        let name = String::from_utf8_lossy(opcode.name());
                        let length = length.unwrap_or_else(|| panic!("{:o} of {name}", code[0]));
                        code = &code[1 + length..];
                    }
                    count += 1;
                }
            }
        }
        assert!(count > 9000, "{count}");
    }
}
