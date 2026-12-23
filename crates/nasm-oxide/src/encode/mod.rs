//! Turns an instruction into bytes.

mod ea;
mod generate;
mod matching;
mod size;

pub(crate) use ea::Ea;

use crate::eval::OPFLAG_RELATIVE;
use crate::exprlib::NO_SEG;
use crate::insn::Operand;
use crate::token::PREFIX_ENUM_START;
use crate::x86::opflags::{REG_CLASS_VECTOR, REG_HIGH, REG8, REGISTER, is_class};
use crate::x86::tables::register_name;

// What the prefixes REX, REX2, VEX and EVEX need. The first byte is the REX prefix itself.

/// The bits of a REX prefix.
const REX_MASK: u32 = 0x4f;
const REX_B: u32 = 0x01;
const REX_X: u32 = 0x02;
const REX_R: u32 = 0x04;
const REX_W: u32 = 0x08;
/// `LOCK` in place of REX.R outside 64-bit mode.
const REX_L: u32 = 0x20;
/// The prefix is there even without other bits.
const REX_P: u32 = 0x40;
/// A high register such as `AH`, which forbids the prefix.
const REX_H: u32 = 0x80;
const REX_V: u32 = 0x100;
/// High registers do not ask for the prefix.
const REX_NH: u32 = 0x200;
const REX_EV: u32 = 0x400;
const REX_2: u32 = 0x800;
const REX_B1: u32 = 0x1000;
const REX_X1: u32 = 0x2000;
const REX_R1: u32 = 0x4000;
/// The instruction is 64 bits wide without REX.W.
const REX_NW: u32 = 0x8000;
const REX_BV: u32 = 0x10000;
const REX_XV: u32 = 0x20000;
const REX_RV: u32 = 0x40000;
const REX_BXR0: u32 = REX_B | REX_X | REX_R;
const REX_BXR1: u32 = REX_B1 | REX_X1 | REX_R1;
const REX_BXR: u32 = REX_BXR0 | REX_BXR1;
const REX_FOR_B: u32 = REX_B | REX_B1 | REX_BV | REX_H | REX_P;
const REX_FOR_X: u32 = REX_X | REX_X1 | REX_XV | REX_H | REX_P;
const REX_FOR_R: u32 = REX_R | REX_R1 | REX_RV | REX_H | REX_P;

const EVEX_B4: u32 = 1 << 11;
const EVEX_R4: u32 = 1 << 12;
const EVEX_X3: u32 = 1 << 14;
const EVEX_X4: u32 = 1 << 18;
const EVEX_W: u32 = 1 << 23;
const EVEX_AAA: u32 = 7 << 24;
const EVEX_NF: u32 = 1 << 26;
const EVEX_V4: u32 = 1 << 27;
const EVEX_B: u32 = 1 << 28;
const EVEX_ND: u32 = 1 << 28;
/// The length of the vector or the rounding mode.
const EVEX_LL_SHIFT: u32 = 29;
const EVEX_LL: u32 = 3 << EVEX_LL_SHIFT;
const EVEX_Z: u32 = 1 << 31;

/// The lowest `bits` bits of a value with their sign.
fn sext(value: i64, bits: u32) -> i64 {
    let shift = 64u32.saturating_sub(bits);
    value.wrapping_shl(shift).wrapping_shr(shift)
}

/// Whether the value of an operand is known without the output format.
fn absolute(op: &Operand) -> bool {
    op.segment == NO_SEG && op.wrt == NO_SEG && op.opflags & OPFLAG_RELATIVE == 0
}

/// The bits of the prefix for a register, of those in `mask`. No register is -1.
fn rex_flags(value: i32, flags: u64, mask: u32) -> u32 {
    let mut rex = 0;
    if value < 0 || !is_class(REGISTER, flags) {
        return 0;
    }
    if value & 8 != 0 {
        rex |= REX_BXR0;
    }
    if value & 16 != 0 {
        rex |= REX_BXR1;
    }
    if flags & REG_CLASS_VECTOR != 0 {
        rex |= REX_BV | REX_XV | REX_RV;
    } else if is_class(REG8, flags) {
        if is_class(REG_HIGH, flags) {
            rex |= REX_H;
        } else if value >= 4 {
            // `SPL` and the like.
            rex |= REX_P;
        }
    }
    rex & mask
}

/// The registers above 15 that are not general, which REX2 cannot encode.
fn rex_high_vector(rex: u32) -> u32 {
    rex & (rex >> 4) & REX_BXR1
}

/// The name of a prefix in messages.
fn prefix_name(prefix: i32) -> &'static str {
    const NAMES: [&str; 29] = [
        "a16", "a32", "a64", "asp", "lock", "o16", "o32", "o64", "osp", "rep", "repe", "repne",
        "repnz", "repz", "wait", "xacquire", "xrelease", "bnd", "nobnd", "{rex}", "{rex2}",
        "{evex}", "{vex}", "{vex3}", "{vex2}", "{nf}", "{zu}", "{pt}", "{pn}",
    ];
    if let Some(name) = register_name(prefix) {
        return name;
    }
    usize::try_from(prefix.wrapping_sub(PREFIX_ENUM_START))
        .ok()
        .and_then(|number| NAMES.get(number))
        .copied()
        .unwrap_or("???")
}
