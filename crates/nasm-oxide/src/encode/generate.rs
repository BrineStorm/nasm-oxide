//! Writes the bytes of an instruction.

use super::size::{Codes, long_vex, operand_numbers, word_size};
use super::*;
use crate::assemble::{
    OUT_NOWARN, OUT_SIGNED, OUT_UNSIGNED, OUT_WRAP, OutData, OutKind, overflow_general,
};
use crate::error::{ERR_PASS2, Halt};
use crate::generated::iflags::*;
use crate::generated::warnings::{WARN_NUMBER_OVERFLOW, WARN_OTHER};
use crate::insn::{Insn, element_bytes};
use crate::output::Backend;
use crate::session::Core;
use crate::sign::Sign;
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{Template, register_value};

/// Whether this is an opcode of `NOP` with an operand.
pub(crate) fn is_hint_nop(opcode: i64) -> bool {
    let low = match opcode >> 8 {
        0 | 0x0f => opcode & 0xff,
        _ => return false,
    };
    low & !7 == 0x18 || low == 0x0d
}

/// The number of the register of an operand in the encoding.
fn register(op: &Operand) -> u8 {
    register_value(op.basereg).unwrap_or(0)
}

/// The EVEX prefix.
fn evex(insn: &Insn, temp: &Template) -> u32 {
    let (rex, reg) = (insn.rex, u32::from(insn.vexreg | insn.veximm));
    let deco = u32::from(insn.operand(0).decoflags);
    let mut evex = insn.evex;
    if deco & u32::from(Z) != 0 {
        evex ^= EVEX_Z;
    }
    if deco & u32::from(OPMASK_MASK) != 0 {
        evex ^= deco << 24 & EVEX_AAA;
    }
    evex ^= (rex & REX_BXR0) << 13;
    if rex & REX_B1 != 0 {
        evex ^= if rex & REX_BV != 0 { EVEX_X3 } else { EVEX_B4 };
    }
    if rex & REX_X1 != 0 {
        evex ^= if rex & REX_XV != 0 { EVEX_V4 } else { EVEX_X4 };
    }
    if rex & REX_R1 != 0 {
        evex ^= EVEX_R4;
    }
    if rex & REX_W != 0 {
        evex |= EVEX_W;
    }
    evex ^= (reg & 15) << 19;
    evex ^= (reg & 16) << 23;
    if insn.prefix(PPS_NF) == P_NF && temp.flags.has(IF_NF_E) {
        evex ^= EVEX_NF;
    }
    if insn.prefix(PPS_ZU) == P_ZU && temp.flags.has(IF_ZU_E) {
        evex ^= EVEX_ND;
    }
    evex
}

/// The VEX or XOP prefix.
fn vex(insn: &Insn) -> Vec<u8> {
    let last = (!insn.vexreg & 15) << 3 | insn.vex_wlp & 7;
    let (rex, missing) = (insn.rex as u8, !insn.rex as u8);
    if long_vex(insn) {
        let first = if insn.vex_cm >> 6 != 0 { 0x8f } else { 0xc4 };
        let map = insn.vex_cm & 31 | (missing & REX_BXR0 as u8) << 5;
        vec![first, map, (rex & REX_W as u8) << 4 | last]
    } else {
        vec![0xc5, (missing & REX_R as u8) << 5 | last]
    }
}

/// The REX or REX2 prefix with the first bytes of the opcode.
fn rex(insn: &Insn) -> Vec<u8> {
    let map = insn.vex_cm;
    if insn.rex & REX_2 != 0 {
        let low = insn.rex & (REX_BXR0 | REX_W) | (insn.rex & REX_BXR1) >> 8;
        return vec![0xd5, low as u8 | map << 7];
    }
    let mut bytes = Vec::new();
    let rex = insn.rex & (REX_MASK | REX_L);
    if rex == REX_L | REX_R {
        bytes.push(0xf0);
    } else if rex & REX_P != 0 {
        bytes.push(rex as u8);
    }
    match map {
        0 => {}
        1 => bytes.push(0x0f),
        _ => bytes.extend([0x0f, (map << 1).wrapping_add(0x34)]),
    }
    bytes
}

impl Core<'_> {
    fn out_byte(&mut self, be: &mut dyn Backend, data: &mut OutData, byte: u8) -> Result<(), Halt> {
        self.out_raw(be, data, &[byte])
    }

    fn out_imm(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        op: &Operand,
        size: u8,
        flags: u32,
    ) -> Result<(), Halt> {
        data.kind = if op.segment != NO_SEG && op.segment & 1 != 0 {
            if size < 2 {
                self.nonfatal("segment reference must be 16 bits")?;
            }
            OutKind::Segment
        } else if op.opflags & OPFLAG_RELATIVE != 0 {
            OutKind::Relative
        } else {
            OutKind::Address
        };
        data.flags = flags;
        data.toffset = op.offset;
        data.tsegment = op.segment;
        data.twrt = op.wrt;
        data.relbase = 0;
        data.size = u64::from(size);
        self.out(be, data, &[])
    }

    fn out_reladdr(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        op: &Operand,
        size: u8,
    ) -> Result<(), Halt> {
        if op.opflags & OPFLAG_RELATIVE != 0 {
            self.nonfatal("invalid use of self-relative expression")?;
        }
        let rest = i64::from(data.inslen.wrapping_sub(data.insoffs));
        data.kind = OutKind::Relative;
        data.flags = OUT_SIGNED;
        data.toffset = op.offset;
        data.tsegment = op.segment;
        data.twrt = op.wrt;
        data.relbase = data.loc.offset.wrapping_add(rest);
        data.size = u64::from(size);
        self.out(be, data, &[])
    }

    fn out_farseg(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        op: &Operand,
    ) -> Result<(), Halt> {
        if op.segment == NO_SEG {
            self.nonfatal("value referenced by FAR is not relocatable")?;
        }
        if op.opflags & OPFLAG_RELATIVE != 0 {
            self.nonfatal("segment references cannot be relative")?;
        }
        data.kind = OutKind::Segment;
        data.flags = OUT_UNSIGNED;
        data.toffset = 0;
        data.tsegment = be.segbase(self, op.segment | 1)?;
        data.twrt = op.wrt;
        data.size = 2;
        self.out(be, data, &[])
    }

    fn out_rex(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &mut Insn,
    ) -> Result<(), Halt> {
        if std::mem::replace(&mut insn.rex_done, true) || insn.rex & (REX_V | REX_EV) != 0 {
            return Ok(());
        }
        self.out_raw(be, data, &rex(insn))
    }

    /// Writes an instruction after `calcsize`, which has checked the codes.
    pub(crate) fn gencode(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &mut Insn,
        temp: &Template,
    ) -> Result<(), Halt> {
        insn.rex_done = false;
        self.emit_prefixes(be, data, insn, &temp.flags)?;
        let mut codes = Codes(temp.code);
        let mut extension = 0;
        loop {
            let code = codes.next();
            if code == 0 {
                return Ok(());
            }
            let numbers = operand_numbers(code, extension);
            extension = if matches!(code, 0o5..=0o7) { code } else { 0 };
            self.run_code(be, data, insn, temp, code, numbers, &mut codes)?;
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn run_code(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &mut Insn,
        temp: &Template,
        code: u8,
        (first, second): (usize, usize),
        codes: &mut Codes,
    ) -> Result<(), Halt> {
        let op = insn.operand(first);
        match code {
            0o1..=0o4 => {
                self.out_rex(be, data, insn)?;
                self.out_raw(be, data, codes.take(code))
            }
            0o10..=0o13 => {
                self.out_rex(be, data, insn)?;
                let register = if op.kind & IMMEDIATE != 0 {
                    op.offset as u8
                } else {
                    register(&op)
                };
                self.out_byte(be, data, codes.next().wrapping_add(register & 7))
            }
            0o20..=0o23 => self.out_imm(be, data, &op, 1, OUT_WRAP),
            0o24..=0o27 => self.out_imm(be, data, &op, 1, OUT_UNSIGNED),
            0o30..=0o33 => self.out_imm(be, data, &op, 2, OUT_WRAP),
            0o34..=0o37 => {
                let size = word_size(op.kind, BITS16 | BITS32, insn.op_size);
                self.out_imm(be, data, &op, size, OUT_WRAP)
            }
            0o40..=0o43 => self.out_imm(be, data, &op, 4, OUT_WRAP),
            0o44..=0o47 => self.out_imm(be, data, &op, insn.addr_size >> 3, OUT_WRAP),
            0o50..=0o53 => {
                if op.segment == data.loc.segment {
                    let rest = i64::from(data.inslen.wrapping_sub(data.insoffs));
                    let delta = op.offset.wrapping_sub(data.loc.offset).wrapping_sub(rest);
                    let delta = sext(delta, u32::from(insn.op_size));
                    if sext(delta, 8) != delta {
                        self.nonfatal("short jump is out of range")?;
                    }
                }
                self.out_reladdr(be, data, &op, 1)
            }
            0o54..=0o57 => self.out_imm(be, data, &op, 8, OUT_WRAP),
            0o60..=0o63 => self.out_reladdr(be, data, &op, 2),
            0o64..=0o67 => {
                let size = word_size(op.kind, BITS16 | BITS32 | BITS64, insn.op_size);
                self.out_reladdr(be, data, &op, size)
            }
            0o70..=0o73 => self.out_reladdr(be, data, &op, 4),
            0o74..=0o77 => self.out_farseg(be, data, &op),
            0o171 => {
                let byte = codes.next();
                let number = second & !3 | usize::from(byte >> 3 & 3);
                let register = register(&insn.operand(number));
                self.out_byte(be, data, byte & !0o70 | (register & 7) << 3)
            }
            0o172..=0o177 => self.out_is4(be, data, insn, code, first, codes),
            0o240..=0o243 | 0o250 => {
                codes.take(4);
                if insn.prefix(PPS_NF) == P_NF && temp.flags.has(IF_NF_N) {
                    self.warn(WARN_OTHER, "this instruction doesn't allow {nf}")?;
                }
                self.out_raw(be, data, &evex(insn, temp).to_le_bytes())
            }
            0o254..=0o257 => self.out_imm(be, data, &op, 4, OUT_SIGNED),
            0o264..=0o267 => self.out_imm(be, data, &op, 4, OUT_UNSIGNED),
            0o260..=0o263 | 0o270 => {
                codes.take(2);
                self.out_raw(be, data, &vex(insn))
            }
            0o274..=0o277 => self.out_signed_byte(be, data, &op, insn.op_size),
            0o300..=0o303 => {
                self.out_rex(be, data, insn)?;
                if !absolute(&op) {
                    return self.out_imm(be, data, &op, 1, OUT_UNSIGNED);
                }
                if !is_hint_nop(op.offset) {
                    self.warn(0, "not a valid hint-NOP opcode (0D, 18-1F)")?;
                }
                self.out_byte(be, data, op.offset as u8)
            }
            0o304..=0o307 => {
                let flags = u32::from(codes.next() & 3);
                let modifier = codes.next();
                let check = OutData {
                    size: 1,
                    flags,
                    what: Some("byte"),
                    ..*data
                };
                self.warn_overflow_out(op.offset, &check)?;
                self.out_byte(be, data, op.offset as u8 ^ modifier)
            }
            0o340 => {
                let elem = i64::from(element_bytes(insn.opcode));
                let size = insn.operand(0).offset.wrapping_mul(elem);
                self.out_reserve(be, data, size.unsigned())
            }
            0o355..=0o357 => Ok(()),
            0o373 => self.out_byte(be, data, if insn.bits == 16 { 3 } else { 5 }),
            0o100..=0o137 | 0o200..=0o237 => {
                let op = insn.operand(second);
                self.out_ea(be, data, insn, &op)
            }
            // The rest only affects the size.
            _ => Ok(()),
        }
    }

    /// A register in the high half of the last byte.
    fn out_is4(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &Insn,
        code: u8,
        first: usize,
        codes: &mut Codes,
    ) -> Result<(), Halt> {
        let (number, low) = match code {
            0o172 => {
                let byte = codes.next();
                let mask = if insn.prefix(PPS_REX) == P_EVEX {
                    7
                } else {
                    15
                };
                let number = usize::from(byte & 7);
                let op = insn.operand(number);
                if !absolute(&op) || number >= insn.operands {
                    let msg = format!("non-absolute expression not permitted as argument {number}");
                    self.nonfatal(msg)?;
                } else if op.offset & !mask != 0 {
                    self.warn(WARN_NUMBER_OVERFLOW, "is4 argument exceeds bounds")?;
                }
                (usize::from(byte >> 3 & 7), (op.offset & mask) as u8)
            }
            0o173 => {
                let byte = codes.next();
                (usize::from(byte >> 4), byte & 15)
            }
            _ => (first, 0),
        };
        let register = register(&insn.operand(number));
        self.out_byte(be, data, register << 4 | (register & 0x10) >> 1 | low)
    }

    /// A byte that the processor extends to the size of the operand.
    fn out_signed_byte(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        op: &Operand,
        op_size: u8,
    ) -> Result<(), Halt> {
        if !absolute(op) {
            return self.out_imm(be, data, op, 1, OUT_WRAP);
        }
        let value = op.offset.unsigned();
        // One more than the largest number of this size, zero for 64 bits.
        let limit = 2u64 << (u32::from(op_size).wrapping_sub(1) & 63);
        if value > 127
            && value < 128u64.wrapping_neg()
            && (value < limit.wrapping_sub(128) || value > limit.wrapping_sub(1))
        {
            let what = match op_size {
                _ if op.kind & BITS8 != 0 => "signed byte",
                16 => "word",
                32 => "dword",
                _ => "signed dword",
            };
            let msg = format!("{what} exceeds bounds");
            self.warn(WARN_NUMBER_OVERFLOW | ERR_PASS2, msg)?;
        }
        self.out_byte(be, data, value as u8)
    }

    /// The effective address.
    fn out_ea(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &Insn,
        op: &Operand,
    ) -> Result<(), Halt> {
        let ea = insn.ea;
        match ea.sib {
            Some(sib) => self.out_raw(be, data, &[ea.modrm, sib])?,
            None => self.out_byte(be, data, ea.modrm)?,
        }
        let overflow = match ea.bytes {
            0 => false,
            1 => {
                self.out_byte(be, data, ea.disp8.unsigned())?;
                !ea.disp8_ok
            }
            bytes if ea.rip => {
                self.out_reladdr(be, data, op, bytes)?;
                false
            }
            bytes => {
                let size = insn.addr_size >> 3;
                let sign = if size > bytes { OUT_SIGNED } else { OUT_WRAP };
                self.out_imm(be, data, op, bytes, sign | OUT_NOWARN)?;
                let full = sext(op.offset, u32::from(insn.addr_size));
                overflow_general(op.offset, u64::from(size))
                    || full != sext(op.offset, u32::from(bytes) << 3)
            }
        };
        if overflow {
            self.warn_overflow(u64::from(ea.bytes), "", "displacement")?;
        }
        Ok(())
    }
}
