//! The section `.eh_frame`, which tells debuggers and profilers on Linux where the caller is.

use super::decode::RSP;
use super::{Function, Table};

const DW_CFA_ADVANCE_LOC: u8 = 0x40;
const DW_CFA_OFFSET: u8 = 0x80;
const DW_CFA_RESTORE: u8 = 0xC0;
const DW_CFA_ADVANCE_LOC1: u8 = 0x02;
const DW_CFA_ADVANCE_LOC2: u8 = 0x03;
const DW_CFA_ADVANCE_LOC4: u8 = 0x04;
const DW_CFA_UNDEFINED: u8 = 0x07;
const DW_CFA_DEF_CFA: u8 = 0x0C;
const DW_CFA_DEF_CFA_OFFSET: u8 = 0x0E;
const DW_CFA_DEF_CFA_EXPRESSION: u8 = 0x0F;
const DW_CFA_EXPRESSION: u8 = 0x10;

const DW_OP_DEREF: u8 = 0x06;
const DW_OP_CONSTS: u8 = 0x11;
const DW_OP_PLUS: u8 = 0x22;
const DW_OP_PLUS_UCONST: u8 = 0x23;
const DW_OP_BREG0: u8 = 0x70;

/// The number of the return address among the registers.
const RETURN_ADDRESS: u8 = 16;

/// The start that all functions share. Addresses are relative to their own place and have 4
/// bytes. At the start of a function the address of the frame is `rsp + 8`, and the return
/// address is 8 bytes below it.
const COMMON: [u8; 24] = [
    20,
    0,
    0,
    0, // the size of the rest
    0,
    0,
    0,
    0, // this is not a function
    1,
    b'z',
    b'R',
    0, // the version and the kinds of additional data
    1,
    0x78, // the units of code and of the stack, 1 and -8
    RETURN_ADDRESS,
    1,
    0x1B, // the additional data, the kind of the addresses
    DW_CFA_DEF_CFA,
    7,
    8, // the frame
    DW_CFA_OFFSET | RETURN_ADDRESS,
    1, // the return address
    0,
    0,
];

/// Where the frame is. Its address is that of the return address and 8.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) enum Frame {
    /// The address in a register and a distance.
    Register(u8, u32),
    /// An address in the memory at a distance from `rsp`, and the distance from that one.
    Memory(i64, u32),
}

/// Where the value that a register had in the caller is.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Rule {
    /// At a distance from the address of the frame.
    Frame(i64),
    /// At a distance from the address in a register.
    Register(u8, i64),
}

/// What to know at one place to find the caller.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Row {
    pub(super) frame: Frame,
    /// The registers in order.
    pub(super) saved: Vec<(u8, Rule)>,
}

impl Row {
    fn entry() -> Row {
        Row {
            frame: Frame::Register(RSP, 8),
            saved: Vec::new(),
        }
    }

    pub(super) fn rule(&self, register: u8) -> Option<Rule> {
        let found = self.saved.iter().find(|(number, _)| *number == register);
        found.map(|(_, rule)| *rule)
    }

    /// Writes what is different from the row before.
    fn write(&self, before: &Row, out: &mut Vec<u8>) {
        match (&self.frame, &before.frame) {
            (new, old) if new == old => {}
            (Frame::Register(one, distance), Frame::Register(two, _)) if one == two => {
                out.push(DW_CFA_DEF_CFA_OFFSET);
                unsigned(u64::from(*distance), out);
            }
            (Frame::Register(register, distance), _) => {
                out.extend([DW_CFA_DEF_CFA, number(*register)]);
                unsigned(u64::from(*distance), out);
            }
            (Frame::Memory(place, distance), _) => {
                let mut block = vec![DW_OP_BREG0 | number(RSP)];
                signed(*place, &mut block);
                block.extend([DW_OP_DEREF, DW_OP_PLUS_UCONST]);
                unsigned(u64::from(*distance), &mut block);
                out.push(DW_CFA_DEF_CFA_EXPRESSION);
                add_block(&block, out);
            }
        }
        for (register, _) in &before.saved {
            if self.rule(*register).is_none() {
                out.push(DW_CFA_RESTORE | number(*register));
            }
        }
        for (register, rule) in &self.saved {
            if before.rule(*register) == Some(*rule) {
                continue;
            }
            let mut block = Vec::new();
            match *rule {
                Rule::Frame(distance) if distance <= 0 && distance % 8 == 0 => {
                    out.push(DW_CFA_OFFSET | number(*register));
                    unsigned(distance.unsigned_abs() / 8, out);
                    continue;
                }
                // The address of the frame is there at the start.
                Rule::Frame(distance) => {
                    block.push(DW_OP_CONSTS);
                    signed(distance, &mut block);
                    block.push(DW_OP_PLUS);
                }
                Rule::Register(base, distance) => {
                    block.push(DW_OP_BREG0 | number(base));
                    signed(distance, &mut block);
                }
            }
            out.extend([DW_CFA_EXPRESSION, number(*register)]);
            add_block(&block, out);
        }
    }
}

/// The number of a general register, which is another one than in instructions.
fn number(register: u8) -> u8 {
    match register {
        1 => 2,
        2 => 1,
        4 => 7,
        5 => 6,
        6 => 4,
        7 => 5,
        other => other & 15,
    }
}

fn unsigned(mut value: u64, out: &mut Vec<u8>) {
    while value > 0x7F {
        out.push(value as u8 | 0x80);
        value >>= 7;
    }
    out.push(value as u8);
}

fn signed(mut value: i64, out: &mut Vec<u8>) {
    while !(-0x40..0x40).contains(&value) {
        out.push(value as u8 | 0x80);
        value >>= 7;
    }
    out.push(value as u8 & 0x7F);
}

/// Adds an expression, which is always short.
fn add_block(block: &[u8], out: &mut Vec<u8>) {
    unsigned(block.len() as u64, out);
    out.extend(block);
}

fn advance(distance: u32, out: &mut Vec<u8>) {
    if distance < 0x40 {
        out.push(DW_CFA_ADVANCE_LOC | distance as u8);
    } else if let Ok(distance) = u8::try_from(distance) {
        out.extend([DW_CFA_ADVANCE_LOC1, distance]);
    } else if let Ok(distance) = u16::try_from(distance) {
        out.push(DW_CFA_ADVANCE_LOC2);
        out.extend(distance.to_le_bytes());
    } else {
        out.push(DW_CFA_ADVANCE_LOC4);
        out.extend(distance.to_le_bytes());
    }
}

/// The contents of the section.
#[derive(Default)]
pub(super) struct Frames {
    pub(super) data: Vec<u8>,
    /// The places of 4 bytes for the addresses of code, with the section and the offset.
    pub(super) addresses: Vec<(usize, i32, i64)>,
}

impl Frames {
    /// Adds a function. The program starts at a function without a caller.
    pub(super) fn add(&mut self, segment: i32, function: &Function, outermost: bool) {
        // Each part without a hole is on its own.
        let holes = |one: &super::Range, two: &super::Range| one.end == two.start;
        for part in function.ranges.chunk_by(holes) {
            let (Some(first), Some(last)) = (part.first(), part.last()) else {
                continue;
            };
            let Ok(size) = u32::try_from(last.end.wrapping_sub(first.start)) else {
                continue;
            };
            let mut codes = Vec::new();
            if outermost {
                codes.extend([DW_CFA_UNDEFINED, RETURN_ADDRESS]);
            }
            let entry = Row::entry();
            let (mut place, mut before) = (first.start, &entry);
            for range in part {
                let Table::Row(row) = &range.info else {
                    continue;
                };
                if row == before {
                    continue;
                }
                // The distance is not more than the size.
                match u32::try_from(range.start.wrapping_sub(place)) {
                    Ok(distance) if distance > 0 => advance(distance, &mut codes),
                    _ => {}
                }
                row.write(before, &mut codes);
                (place, before) = (range.start, row);
            }
            self.write(segment, first.start, size, &codes);
        }
    }

    fn write(&mut self, segment: i32, start: i64, size: u32, codes: &[u8]) {
        if self.data.is_empty() {
            self.data.extend(COMMON);
        }
        // The addresses, the size of the additional data and the codes, up to a multiple of 8.
        let length = codes.len().saturating_add(4 + 4 + 4 + 1);
        let length = length.saturating_add(4).next_multiple_of(8).wrapping_sub(4);
        let place = self.data.len();
        let (Ok(short), Ok(back)) = (
            u32::try_from(length),
            u32::try_from(place.saturating_add(4)),
        ) else {
            return;
        };
        self.data.extend(short.to_le_bytes());
        self.data.extend(back.to_le_bytes());
        self.addresses.push((self.data.len(), segment, start));
        self.data.extend([0; 4]);
        self.data.extend(size.to_le_bytes());
        self.data.push(0);
        self.data.extend(codes);
        let end = place.saturating_add(4).saturating_add(length);
        self.data.resize(end, 0);
    }
}
