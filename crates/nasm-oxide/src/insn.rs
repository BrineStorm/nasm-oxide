//! A parsed line of the source.

use crate::encode::Ea;
use crate::eval::EvalHints;
use crate::exprlib::NO_SEG;
use crate::generated::opcodes::{I_DB, I_DD, I_DO, I_DQ, I_DT, I_DW, I_DY, I_DZ};
use crate::generated::opcodes::{I_RESB, I_RESD, I_RESO, I_RESQ, I_REST, I_RESW, I_RESY, I_RESZ};
use crate::session::Location;
use crate::token::MAXPREFIX;
use crate::x86::tables::{I_NONE, MAX_OPERANDS, Opcode, Template};

/// The number in an item of a data declaration.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct ExtNum {
    pub(crate) offset: i64,
    pub(crate) segment: i32,
    pub(crate) wrt: i32,
    /// The current place is subtracted.
    pub(crate) relative: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub(crate) enum ExtValue {
    #[default]
    Nothing,
    /// The item `?`.
    Reserve,
    Text(Vec<u8>),
    /// The result of a string function.
    Made(Vec<u8>),
    Float(Vec<u8>),
    Number(ExtNum),
    Group(Vec<ExtOp>),
}

/// An item of a data declaration.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub(crate) struct ExtOp {
    pub(crate) dup: u64,
    /// The size of an element in bytes.
    pub(crate) elem: i32,
    pub(crate) value: ExtValue,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct Operand {
    pub(crate) kind: u64,
    /// The size of the operand, or of an element when it is broadcast.
    pub(crate) xsize: u64,
    /// The register, or the base of an address. No register is -1.
    pub(crate) basereg: i32,
    pub(crate) indexreg: i32,
    pub(crate) scale: i32,
    pub(crate) hint: EvalHints,
    pub(crate) segment: i32,
    pub(crate) offset: i64,
    pub(crate) wrt: i32,
    pub(crate) eaflags: u32,
    pub(crate) opflags: u32,
    /// The CPU feature that a named constant needs.
    pub(crate) iflag: i64,
    pub(crate) decoflags: u16,
    pub(crate) bcast: bool,
    pub(crate) disp_size: u8,
}

impl Operand {
    pub(crate) fn new() -> Operand {
        Operand {
            kind: 0,
            xsize: 0,
            basereg: -1,
            indexreg: -1,
            scale: 0,
            hint: EvalHints::default(),
            segment: NO_SEG,
            offset: 0,
            wrt: NO_SEG,
            eaflags: 0,
            opflags: 0,
            iflag: 0,
            decoflags: 0,
            bcast: false,
            disp_size: 0,
        }
    }
}

#[derive(Clone, Debug)]
pub(crate) struct Insn {
    pub(crate) opcode: Opcode,
    pub(crate) loc: Location,
    pub(crate) prefixes: [i32; MAXPREFIX as usize],
    pub(crate) label: Option<Vec<u8>>,
    pub(crate) eops: Vec<ExtOp>,
    pub(crate) times: i32,
    pub(crate) bits: u8,
    pub(crate) operands: usize,
    pub(crate) oprs: [Operand; MAX_OPERANDS],
    /// The optimizations that are off.
    pub(crate) opt: u32,
    /// The rounding decorator.
    pub(crate) evex_rm: i64,
    /// The operand with broadcasting or rounding.
    pub(crate) evex_brerop: Option<usize>,

    // The rest is what the encoder finds out.
    pub(crate) itemp: Option<Template>,
    pub(crate) itempindex: usize,
    /// The bits `REX_*`.
    pub(crate) rex: u32,
    pub(crate) rex_done: bool,
    /// The EVEX prefix with the first byte in the lowest bits.
    pub(crate) evex: u32,
    pub(crate) evex_tuple: u8,
    /// The register or the number that VEX and EVEX contain.
    pub(crate) vexreg: u8,
    pub(crate) veximm: u8,
    /// The class of the prefix and the map of the opcode.
    pub(crate) vex_cm: u8,
    /// The bits W, L and P.
    pub(crate) vex_wlp: u8,
    pub(crate) op_size: u8,
    pub(crate) addr_size: u8,
    /// The bytes that the instruction needs in the places of prefixes.
    pub(crate) need_pfx: [i32; MAXPREFIX as usize],
    pub(crate) ea: Ea,
    /// Only the size is wanted.
    pub(crate) dummy: bool,
}

impl Insn {
    pub(crate) fn new(loc: Location, bits: u8, opt: u32) -> Insn {
        Insn {
            opcode: I_NONE,
            loc,
            prefixes: [0; MAXPREFIX as usize],
            label: None,
            eops: Vec::new(),
            times: 1,
            bits,
            operands: 0,
            oprs: [Operand::new(); MAX_OPERANDS],
            opt,
            evex_rm: 0,
            evex_brerop: None,
            itemp: None,
            itempindex: 0,
            rex: 0,
            rex_done: false,
            evex: 0,
            evex_tuple: 0,
            vexreg: 0,
            veximm: 0,
            vex_cm: 0,
            vex_wlp: 0,
            op_size: 0,
            addr_size: 0,
            need_pfx: [0; MAXPREFIX as usize],
            ea: Ea::default(),
            dummy: false,
        }
    }

    /// The prefix in a `PPS_*` slot, 0 when there is none.
    pub(crate) fn prefix(&self, slot: u32) -> i32 {
        self.prefixes.get(slot as usize).copied().unwrap_or(0)
    }

    pub(crate) fn set_prefix(&mut self, slot: u32, value: i32) {
        if let Some(prefix) = self.prefixes.get_mut(slot as usize) {
            *prefix = value;
        }
    }

    pub(crate) fn operand(&self, number: usize) -> Operand {
        self.oprs.get(number).copied().unwrap_or_else(Operand::new)
    }

    pub(crate) fn set_operand(&mut self, number: usize, operand: Operand) {
        if let Some(place) = self.oprs.get_mut(number) {
            *place = operand;
        }
    }
}

/// The size of an element of `DB`, `RESB` and the like, or 0.
pub(crate) fn element_bytes(opcode: Opcode) -> i32 {
    match opcode {
        I_DB | I_RESB => 1,
        I_DW | I_RESW => 2,
        I_DD | I_RESD => 4,
        I_DQ | I_RESQ => 8,
        I_DT | I_REST => 10,
        I_DO | I_RESO => 16,
        I_DY | I_RESY => 32,
        I_DZ | I_RESZ => 64,
        _ => 0,
    }
}
