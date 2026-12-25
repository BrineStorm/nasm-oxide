//! The prefixes before the opcode of an instruction.

use super::byte;
use crate::encode::{REX_2, REX_EV, REX_P, REX_V};
use crate::generated::disasm::*;
use crate::generated::registers::{R_CS, R_DS, R_ES, R_FS, R_GS, R_SS};

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, PartialOrd, Ord)]
pub(super) enum RexType {
    #[default]
    None,
    Rex,
    Rex2,
    /// `XOP` too.
    Vex,
    Evex,
}

/// The fields of a `REX`, `REX2`, `VEX`, `XOP` or `EVEX` prefix.
#[derive(Clone, Debug, Default)]
pub(super) struct Rex {
    pub(super) kind: RexType,
    pub(super) raw: u32,
    /// The `REX_*` flags.
    pub(super) flags: u32,
    pub(super) breg: u32,
    /// The same bits when the register is a vector.
    pub(super) bregbv: u32,
    pub(super) xreg: u32,
    pub(super) xregxv: u32,
    pub(super) vreg: u32,
    pub(super) vregxv: u32,
    pub(super) rreg: u32,
    pub(super) map: u32,
    /// The number of the table with the opcodes.
    pub(super) xmap: u32,
    pub(super) pp: u32,
    pub(super) w: bool,
    pub(super) l: u32,
    pub(super) z: bool,
    pub(super) b: bool,
    pub(super) aaa: u32,
    pub(super) nf: bool,
}

#[derive(Clone, Debug, Default)]
pub(super) struct Prefixes {
    pub(super) osize: i32,
    pub(super) asize: i32,
    pub(super) osp: bool,
    pub(super) asp: bool,
    pub(super) rep: u8,
    pub(super) seg: u8,
    pub(super) wait: bool,
    pub(super) lock: bool,
    /// The register of the segment override.
    pub(super) segover: i32,
    pub(super) rex: Rex,
}

/// Moves a field of `count` bits from one place to another.
fn bits(value: u32, from: u32, count: u32, to: u32) -> u32 {
    let mask = 1u32.wrapping_shl(count).wrapping_sub(1);
    (value.wrapping_shr(from) & mask).wrapping_shl(to)
}

fn word(data: &[u8], start: usize, count: usize) -> u32 {
    (0..count).rev().fold(0, |value, offset| {
        value << 8 | u32::from(byte(data, start.wrapping_add(offset)))
    })
}

fn parse_evex(rex: &mut Rex, raw: u32) {
    // The bits that the prefix has inverted.
    let value = raw ^ 0x087c_f000;
    let one = |from, to| bits(value, from, 1, to);
    rex.kind = RexType::Evex;
    rex.raw = raw;
    rex.breg = one(13, 3) | one(11, 4);
    rex.bregbv = one(13, 3) | one(14, 4);
    rex.xreg = one(14, 3) | one(18, 4);
    rex.xregxv = one(14, 3) | one(27, 4);
    rex.vregxv = bits(value, 19, 4, 0);
    rex.vreg = rex.vregxv | one(27, 4);
    rex.rreg = one(15, 3) | one(12, 4);
    rex.map = bits(value, 8, 3, 0);
    rex.xmap = rex.map.wrapping_add(MAP_BASE_EVEX);
    rex.pp = bits(value, 16, 2, 0);
    rex.l = bits(value, 29, 2, 0);
    rex.w = one(23, 0) != 0;
    rex.z = one(31, 0) != 0;
    rex.b = one(28, 0) != 0;
    rex.aaa = bits(value, 24, 3, 0);
    rex.nf = one(26, 0) != 0;
    rex.flags = REX_EV | REX_P | (!raw >> 13 & 7) | one(23, 3);
}

/// Reads the prefix at an offset and returns its length.
fn parse_rex(rex: &mut Rex, data: &[u8], start: usize) -> usize {
    let first = byte(data, start);
    let length = match first {
        0x62 => {
            parse_evex(rex, word(data, start, 4));
            return 4;
        }
        0xd5 => {
            let raw = word(data, start, 2);
            let one = |from, to| bits(raw, from, 1, to);
            rex.kind = RexType::Rex2;
            rex.raw = raw;
            rex.flags = REX_2 | REX_P | (raw >> 8 & 15);
            rex.breg = one(12, 4) | one(8, 3);
            rex.xreg = one(13, 4) | one(9, 3);
            rex.rreg = one(14, 4) | one(10, 3);
            rex.w = one(11, 0) != 0;
            rex.map = one(15, 0);
            rex.xmap = rex.map.wrapping_add(MAP_BASE_REX2);
            2
        }
        0xc4 | 0xc5 | 0x8f => {
            let (value, length) = if first == 0xc5 {
                rex.raw = word(data, start, 2);
                // The same prefix with three bytes.
                let long = (rex.raw & 0x7f00) << 8;
                ((rex.raw & 0x80fe).wrapping_add(long) | 0x6100, 2)
            } else {
                rex.raw = word(data, start, 3);
                (rex.raw, 3)
            };
            let one = |from, to| bits(value, from, 1, to);
            let inverted = |from, count, to| bits(!value, from, count, to);
            let base = if first == 0x8f {
                MAP_BASE_XOP
            } else {
                MAP_BASE_VEX
            };
            rex.kind = RexType::Vex;
            rex.map = bits(value, 8, 5, 0);
            rex.xmap = rex.map.wrapping_add(base);
            rex.breg = inverted(13, 1, 3);
            rex.xreg = inverted(14, 1, 3);
            rex.rreg = inverted(15, 1, 3);
            rex.vreg = inverted(19, 4, 0);
            rex.pp = bits(value, 16, 2, 0);
            rex.l = one(18, 0);
            rex.w = one(23, 0) != 0;
            // These come from the byte of the map.
            rex.flags = REX_P | REX_V | (!value >> 8 & 7) | one(23, 3);
            length
        }
        _ => {
            let one = |from, to| bits(u32::from(first), from, 1, to);
            rex.kind = RexType::Rex;
            rex.raw = u32::from(first);
            rex.flags = rex.raw;
            rex.breg = one(0, 3);
            rex.xreg = one(1, 3);
            rex.rreg = one(2, 3);
            rex.w = one(3, 0) != 0;
            1
        }
    };
    rex.bregbv = rex.breg;
    rex.xregxv = rex.xreg;
    rex.vregxv = rex.vreg;
    length
}

/// Reads all prefixes and returns their length. `None` means that they fit no instruction.
pub(super) fn parse(data: &[u8], mode: i32) -> Option<(Prefixes, usize)> {
    let mut found = Prefixes {
        // These two have 8 bits.
        asize: i32::from(mode as u8),
        osize: if mode == 64 {
            32
        } else {
            i32::from(mode as u8)
        },
        ..Prefixes::default()
    };
    let mut at = 0usize;
    // An instruction has at most 15 bytes, and one is for the opcode.
    let mut last = 14usize;
    // `WAIT` is an instruction on its own, which only the first byte may add to the next one.
    if byte(data, 0) == 0x9b {
        found.wait = true;
        at = 1;
        last = 15;
    }
    loop {
        let mut end = false;
        let first = byte(data, at);
        let second = byte(data, at.wrapping_add(1));
        let segment = match first {
            0x26 => R_ES,
            0x2e => R_CS,
            0x36 => R_SS,
            0x3e => R_DS,
            0x64 => R_FS,
            0x65 => R_GS,
            _ => 0,
        };
        let mut length = 1;
        match first {
            _ if segment != 0 => {
                found.segover = segment;
                found.seg = first;
            }
            0xf2 | 0xf3 => {
                found.rep = first;
                found.rex.pp = u32::from(first ^ 0xfd);
            }
            0xf0 => found.lock = true,
            0x66 => {
                found.osize = if mode == 16 { 32 } else { 16 };
                found.osp = true;
                found.rex.pp = 1;
            }
            0x67 => {
                found.asize = if mode == 32 { 16 } else { 32 };
                found.asp = true;
            }
            _ => {
                end = true;
                let rex = match first {
                    0x40..=0x4f | 0xd5 => mode == 64,
                    // The lower numbers of a map belong to `POP`.
                    0x8f if second & 0o30 == 0 => false,
                    0x8f | 0xc4 | 0xc5 | 0x62 => mode == 64 || second & 0xe0 == 0xe0,
                    _ => false,
                };
                length = if rex {
                    parse_rex(&mut found.rex, data, at)
                } else {
                    0
                };
            }
        }
        at = at.wrapping_add(length);
        if at > last {
            return None;
        }
        if end {
            break;
        }
    }
    match found.rex.kind {
        RexType::Vex | RexType::Evex if found.osp || found.rep != 0 => return None,
        RexType::Vex | RexType::Evex | RexType::Rex2 => {}
        RexType::Rex | RexType::None => {
            if found.rex.kind == RexType::Rex {
                while byte(data, at) & 0xf0 == 0x40 {
                    at = at.wrapping_add(1);
                    if at > last {
                        return None;
                    }
                }
            }
            if byte(data, at) == 0x0f {
                at = at.wrapping_add(1);
                found.rex.map = match byte(data, at) {
                    0x38 => 2,
                    0x3a => 3,
                    _ => 1,
                };
                if found.rex.map > 1 {
                    at = at.wrapping_add(1);
                }
            }
            found.rex.xmap = found.rex.map.wrapping_add(MAP_BASE_NOVEX);
        }
    }
    (at <= last).then_some((found, at))
}
