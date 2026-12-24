//! The effective address, which is the ModRM byte with what follows it.

use super::{EVEX_B, EVEX_LL_SHIFT, EVEX_W, REX_FOR_B, REX_FOR_R, REX_FOR_X, absolute};
use super::{rex_flags, sext};
use crate::error::Halt;
use crate::eval::{Hint, OPFLAG_UNKNOWN};
use crate::exprlib::NO_SEG;
use crate::generated::registers::{R_BP, R_BX, R_DI, R_SI};
use crate::generated::warnings::{WARN_EA_ABSOLUTE, WARN_EA_DISPSIZE, WARN_OTHER};
use crate::insn::{Insn, Operand};
use crate::session::{Core, Pass};
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{is_register_class, register_flags, register_value};

const REG_NUM_ESP: i32 = 4;
const REG_NUM_EBP: i32 = 5;
const VECTORS: u64 = (XMMREG | YMMREG | ZMMREG) & !REG_EA;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) enum EaKind {
    #[default]
    Scalar,
    /// The index is a vector register.
    XmmIndex,
    YmmIndex,
    ZmmIndex,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct Ea {
    pub(super) kind: EaKind,
    pub(super) rex: u32,
    pub(super) modrm: u8,
    pub(super) sib: Option<u8>,
    /// The size of the displacement.
    pub(super) bytes: u8,
    /// The displacement counts from the end of the instruction.
    pub(super) rip: bool,
    pub(super) disp8: i8,
    pub(super) disp8_ok: bool,
}

impl Ea {
    /// The size of everything together.
    pub(super) fn size(&self) -> u8 {
        let sib = u8::from(self.sib.is_some());
        self.bytes.wrapping_add(1).wrapping_add(sib)
    }
}

/// Why there is no address.
enum Wrong {
    /// The message is about an invalid address.
    Address,
    Text(&'static str),
    Halt(Halt),
}

impl From<Halt> for Wrong {
    fn from(halt: Halt) -> Wrong {
        Wrong::Halt(halt)
    }
}

/// A register of an address.
#[derive(Clone, Copy, PartialEq, Eq)]
struct Reg {
    /// The number in the encoding, or -1.
    value: i32,
    flags: u64,
}

impl Reg {
    const NONE: Reg = Reg {
        value: -1,
        flags: 0,
    };

    fn new(number: i32) -> Reg {
        register_value(number).map_or(Reg::NONE, |value| Reg {
            value: i32::from(value),
            flags: register_flags(number),
        })
    }

    fn exists(self) -> bool {
        self.value != -1
    }

    fn vector(self) -> bool {
        self.flags & VECTORS != 0
    }
}

fn gen_modrm(modifier: u8, reg: i32, rm: i32) -> u8 {
    modifier << 6 | ((reg & 7) << 3 | rm & 7) as u8
}

fn gen_sib(scale: i32, index: i32, base: i32) -> Result<u8, Wrong> {
    let scale = match scale {
        1 => 0,
        2 => 1,
        4 => 2,
        8 => 3,
        _ => return Err(Wrong::Address),
    };
    Ok(gen_modrm(scale, index, base))
}

/// The displacement of one byte counts in units of 1 << this.
pub(crate) fn disp8_shift(evex: u32, tuple: u8) -> u32 {
    let broadcast = evex & EVEX_B != 0;
    let wide = u32::from(evex & EVEX_W != 0);
    let length = evex >> EVEX_LL_SHIFT & 3;
    let (base, more) = match tuple {
        // The full vector and a half of it.
        1 | 2 if broadcast => (2, wide),
        1 | 3 => (4, length),
        2 | 12 => (3, length),
        // Elements of a fixed size.
        5 => (1, 0),
        7 => (2, 0),
        8 => (3, 0),
        15 => (4, 0),
        // One, two, four and eight elements.
        6 => (2, wide),
        9 => (3, wide),
        10 => (4, wide),
        11 => (5, wide),
        // A quarter and an eighth of the vector.
        13 => (2, length),
        14 => (1, length),
        // `MOVDDUP`.
        16 if length == 0 => (3, 0),
        16 => (4, length),
        _ => (0, 0),
    };
    more.wrapping_add(base)
}

/// Selects the size of the displacement. Zero is possible only with `zero_ok`.
fn memory_mod(insn: &mut Insn, eaflags: u32, offset: i64, known: bool, zero_ok: bool) -> u8 {
    if eaflags & EAF_WORDOFFS != 0 {
        return 2;
    }
    let shift = disp8_shift(insn.evex, insn.evex_tuple);
    let disp8 = offset.wrapping_shr(shift) as i8;
    let full = sext(offset, u32::from(insn.addr_size));
    insn.ea.disp8 = disp8;
    insn.ea.disp8_ok = known && i64::from(disp8).wrapping_shl(shift) == full;
    if eaflags & EAF_BYTEOFFS != 0 {
        1
    } else if !known {
        2
    } else if offset == 0 && zero_ok {
        0
    } else if insn.ea.disp8_ok {
        1
    } else {
        2
    }
}

/// Whether registers of these sizes fit the size of the address.
fn size_fits(addr_size: u8, sizes: u64) -> bool {
    match addr_size {
        16 => false,
        32 => sizes & BITS32 != 0,
        _ => sizes & BITS64 != 0,
    }
}

/// An address with registers of 32 bits and more.
struct Address<'a> {
    op: &'a Operand,
    /// The register or the digit in the ModRM byte.
    field: i32,
    /// The displacement is a known number.
    known: bool,
    base: Reg,
    index: Reg,
    scale: i32,
}

impl Address<'_> {
    fn swap(&mut self) {
        (self.base, self.index) = (self.index, self.base);
    }

    /// Makes the index the base too, with the scale smaller by one.
    fn split(&mut self) {
        self.base = self.index;
        self.scale = self.scale.wrapping_sub(1);
    }

    /// Makes the base an index.
    fn only_index(&mut self) {
        (self.base, self.index, self.scale) = (Reg::NONE, self.base, 1);
    }

    /// The index is a vector register.
    fn vector(mut self, insn: &mut Insn) -> Result<(), Wrong> {
        if !self.index.exists() || self.base.vector() {
            if self.scale == 0 {
                self.scale = 1;
            } else if self.scale != 1 {
                return Err(Wrong::Address);
            }
            self.swap();
        }
        let mut sizes = BITS32 | BITS64;
        if self.base.exists() {
            let flags = self.base.flags;
            if !is_class(REG64, flags) && !is_class(REG32, flags) {
                return Err(Wrong::Address);
            }
            sizes &= flags;
        }
        if matches!(self.op.disp_size, 16 | 64) || !size_fits(insn.addr_size, sizes) {
            return Err(Wrong::Address);
        }
        insn.ea.kind = if self.index.flags & ZMMREG & !REG_EA != 0 {
            EaKind::ZmmIndex
        } else if self.index.flags & YMMREG & !REG_EA != 0 {
            EaKind::YmmIndex
        } else {
            EaKind::XmmIndex
        };
        self.rex(insn);
        self.with_sib(insn, self.index.value, self.scale)
    }

    /// All registers have 32 or 64 bits.
    fn general(mut self, insn: &mut Insn) -> Result<(), Wrong> {
        let mut sizes = BITS32 | BITS64;
        if self.index.exists() {
            let flags = self.index.flags;
            if !is_class(REG64, flags) && !is_class(REG32, flags) {
                return Err(Wrong::Address);
            }
            sizes &= flags;
        }
        if self.base.exists() {
            let flags = self.base.flags;
            if !is_class(REG_GPR, flags) || !sizes & flags & SIZE_MASK != 0 {
                return Err(Wrong::Address);
            }
            sizes &= flags;
        }
        if matches!(self.op.disp_size, 16 | 64) || !size_fits(insn.addr_size, sizes) {
            return Err(Wrong::Address);
        }

        self.arrange();
        let (base, index) = (self.base, self.index);
        if index.value == REG_NUM_ESP || index.exists() && !matches!(self.scale, 1 | 2 | 4 | 8) {
            return Err(Wrong::Address);
        }
        self.rex(insn);
        if index.exists() {
            self.with_sib(insn, index.value, self.scale)
        } else if base.value & 7 == REG_NUM_ESP || self.op.eaflags & EAF_SIB != 0 {
            self.with_sib(insn, 4, 1)
        } else {
            self.modrm(insn, if base.exists() { base.value } else { 5 });
            Ok(())
        }
    }

    /// Chooses the base and the index as the hints say and as the encoding allows.
    fn arrange(&mut self) {
        let index_number = if self.scale == 0 {
            -1
        } else {
            self.op.indexreg
        };
        let hint = self.op.hint;
        let on_index = hint.base == i64::from(index_number);
        let base_as_index = hint.base == i64::from(self.op.basereg) && hint.kind == Hint::NotBase;
        if self.scale == 1
            && self.base.value != self.index.value
            && self.base.exists()
            && self.index.exists()
            && (base_as_index || on_index && hint.kind == Hint::MakeBase)
        {
            self.swap();
        }
        if !self.base.exists() && self.scale == 1 && !(on_index && hint.kind == Hint::NotBase) {
            (self.base, self.index) = (self.index, Reg::NONE);
        }
        if self.op.eaflags & EAF_MIB != 0 {
            if !self.index.exists() && base_as_index {
                self.only_index();
            }
            if hint.kind == Hint::Summed && !self.base.exists() {
                self.split();
            }
        } else {
            let no_split = self.op.eaflags & EAF_TIMESTWO != 0;
            let twice = self.scale == 2
                && self.index.value != REG_NUM_ESP
                && (!no_split || hint.kind == Hint::Summed);
            if (twice || matches!(self.scale, 3 | 5 | 9)) && !self.base.exists() {
                // `EAX*3` is `EAX+EAX*2`.
                self.split();
            }
            if !self.index.exists()
                && self.base.value & 7 != REG_NUM_ESP
                && no_split
                && base_as_index
            {
                self.only_index();
            }
        }
        if self.scale == 1 && self.index.value == REG_NUM_ESP {
            self.swap();
        }
    }

    fn rex(&self, insn: &mut Insn) {
        insn.ea.rex |= rex_flags(self.index.value, self.index.flags, REX_FOR_X);
        insn.ea.rex |= rex_flags(self.base.value, self.base.flags, REX_FOR_B);
    }

    fn with_sib(&self, insn: &mut Insn, index: i32, scale: i32) -> Result<(), Wrong> {
        let base = if self.base.exists() {
            self.base.value
        } else {
            5
        };
        insn.ea.sib = Some(gen_sib(scale, index, base)?);
        self.modrm(insn, 4);
        Ok(())
    }

    /// Writes the ModRM byte and the size of the displacement.
    fn modrm(&self, insn: &mut Insn, rm: i32) {
        let mut modifier = 0;
        insn.ea.bytes = 4;
        if self.base.exists() {
            let zero_ok = self.base.value & 7 != REG_NUM_EBP;
            let offset = i64::from(self.op.offset as i32);
            modifier = memory_mod(insn, self.op.eaflags, offset, self.known, zero_ok);
            if modifier != 2 {
                insn.ea.bytes = modifier;
            }
        }
        insn.ea.modrm = gen_modrm(modifier, self.field, rm);
    }
}

/// An address with registers of 16 bits.
fn narrow_address(insn: &mut Insn, op: &Operand, field: i32, known: bool) -> Result<(), Wrong> {
    let index = if op.scale == 0 { -1 } else { op.indexreg };
    if insn.addr_size == 64 || matches!(op.disp_size, 32 | 64) || op.scale != 1 && index != -1 {
        return Err(Wrong::Address);
    }
    let rm = match (op.basereg, index) {
        (R_BX, R_SI) | (R_SI, R_BX) => 0,
        (R_BX, R_DI) | (R_DI, R_BX) => 1,
        (R_BP, R_SI) | (R_SI, R_BP) => 2,
        (R_BP, R_DI) | (R_DI, R_BP) => 3,
        (R_SI, -1) | (-1, R_SI) => 4,
        (R_DI, -1) | (-1, R_DI) => 5,
        (R_BP, -1) | (-1, R_BP) => 6,
        (R_BX, -1) | (-1, R_BX) => 7,
        _ => return Err(Wrong::Address),
    };
    let offset = i64::from(op.offset as i16);
    let modifier = memory_mod(insn, op.eaflags, offset, known, rm != 6);
    insn.ea.bytes = modifier;
    insn.ea.modrm = gen_modrm(modifier, field, rm);
    Ok(())
}

impl Core<'_> {
    /// Encodes the operand with this number as an address. After an error the result is false.
    pub(super) fn process_ea(
        &mut self,
        insn: &mut Insn,
        number: usize,
        field: i32,
        field_flags: u64,
        expected: EaKind,
    ) -> Result<bool, Halt> {
        insn.ea = Ea {
            rex: rex_flags(field, field_flags, REX_FOR_R),
            ..Ea::default()
        };
        let result = match self.address(insn, number, field) {
            Ok(()) if insn.ea.kind != expected => Err(Wrong::Address),
            result => result,
        };
        match result {
            Ok(()) => return Ok(true),
            Err(Wrong::Address) => {
                let bits = insn.addr_size;
                self.nonfatal(format!("invalid {bits}-bit effective address"))?;
            }
            Err(Wrong::Text(text)) => self.nonfatal(text)?,
            Err(Wrong::Halt(halt)) => return Err(halt),
        }
        Ok(false)
    }

    fn address(&mut self, insn: &mut Insn, number: usize, field: i32) -> Result<(), Wrong> {
        let op = insn.operand(number);
        if is_class(REGISTER, op.kind) {
            if !is_register_class(REG_EA, op.basereg) {
                return Err(Wrong::Address);
            }
            if op.decoflags & BRDCAST_MASK != 0 {
                return Err(Wrong::Text("broadcast not allowed with register operand"));
            }
            let reg = Reg::new(op.basereg);
            insn.ea.rex |= rex_flags(reg.value, reg.flags, REX_FOR_B);
            insn.ea.modrm = gen_modrm(3, field, reg.value);
            return Ok(());
        }
        if op.decoflags & (ER | SAE) != 0 {
            let msg = "embedded rounding is available only with register-register operations";
            return Err(Wrong::Text(msg));
        }
        if op.basereg == -1 && (op.indexreg == -1 || op.scale == 0) {
            return self.pure_offset(insn, number, field);
        }

        let known = op.opflags & OPFLAG_UNKNOWN == 0 && op.segment == NO_SEG;
        let address = Address {
            op: &op,
            field,
            known,
            base: Reg::new(op.basereg),
            index: if op.scale == 0 {
                Reg::NONE
            } else {
                Reg::new(op.indexreg)
            },
            scale: op.scale,
        };
        if address.base.vector() || address.index.vector() {
            address.vector(insn)?;
        } else if (address.base.flags | address.index.flags) & (BITS32 | BITS64) != 0 {
            address.general(insn)?;
        } else {
            narrow_address(insn, &op, field, known)?;
        }
        if op.eaflags & EAF_REL != 0 {
            let msg = "indirect address displacements cannot be RIP-relative";
            self.warn(WARN_OTHER, msg)?;
        }
        Ok(())
    }

    /// An address without registers.
    fn pure_offset(&mut self, insn: &mut Insn, number: usize, field: i32) -> Result<(), Wrong> {
        let mut op = insn.operand(number);
        let long = insn.bits == 64;
        let wide = insn.addr_size != 16;
        let sib = op.eaflags & EAF_SIB != 0;
        if long {
            let relative = op.eaflags & EAF_REL != 0 || self.globl.rel != 0;
            if is_class(IMMEDIATE, op.kind) && op.eaflags & EAF_ABS == 0 && relative {
                op.kind |= IP_REL;
            }
            if is_class(IP_REL, op.kind) && self.pass > Pass::First && absolute(&op) {
                let msg = "absolute address can not be RIP-relative";
                self.warn(WARN_EA_ABSOLUTE, msg)?;
                op.kind = op.kind & !IP_REL | MEMORY;
            }
            insn.set_operand(number, op);
        }
        let relative = long && is_class(IP_REL, op.kind);
        if relative && sib {
            let msg = "instruction requires SIB encoding, cannot be RIP-relative";
            return Err(Wrong::Text(msg));
        }
        let default = if wide { 32 } else { 16 };
        let word = op.eaflags & EAF_WORDOFFS != 0 && op.disp_size != default;
        if op.eaflags & EAF_BYTEOFFS != 0 || word {
            let msg = "displacement size ignored on absolute address";
            self.warn(WARN_EA_DISPSIZE, msg)?;
        }
        let ea = &mut insn.ea;
        if sib || long && !relative {
            ea.sib = Some(gen_modrm(0, 4, 5));
            ea.bytes = 4;
            ea.modrm = gen_modrm(0, field, 4);
        } else {
            ea.bytes = if wide { 4 } else { 2 };
            ea.modrm = gen_modrm(0, field, if wide { 5 } else { 6 });
            ea.rip = long;
        }
        Ok(())
    }
}
