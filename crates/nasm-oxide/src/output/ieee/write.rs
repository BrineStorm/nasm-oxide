//! The text of the file.

use std::fmt::Write as _;

use super::debug::{FIRST_ARRAY, LINES};
use super::{
    BLOCK, Combine, Fixup, FixupKind, Frame, Ieee, NO_BLOCK, Public, Segment, header_time,
    number_of,
};
use crate::bytes::{bfmt, from};
use crate::error::Halt;
use crate::exprlib::SEG_ABS;
use crate::session::Core;

const LINE_BYTES: usize = 32;
/// How many zeros there are before a block.
const ZEROS_BEFORE: usize = 2;
/// The longest part of the text.
const PRINT_BUFFER: usize = 256;
const TOO_LONG: &str =
    "assertion l < sizeof(buffer) failed in ieee_putascii at output/outieee.c:1126";
const DIGITS: &[u8; 16] = b"0123456789ABCDEF";

struct Writer<'a> {
    out: &'a mut Vec<u8>,
    checksum: u8,
    uppercase: bool,
}

impl Writer<'_> {
    /// Adds text of any length.
    fn add(&mut self, cx: &mut Core, text: &[u8]) -> Result<(), Halt> {
        let counted = text.iter().filter(|&&c| c > 31);
        self.checksum = counted.fold(self.checksum, |sum, &c| sum.wrapping_add(c));
        cx.append(self.out, text)
    }

    /// Adds a line that the original prints at once.
    fn line(&mut self, cx: &mut Core, text: &[u8]) -> Result<(), Halt> {
        if text.len() >= PRINT_BUFFER {
            return Err(cx.panic(TOO_LONG));
        }
        self.add(cx, text)
    }

    /// Adds a line that ends with a text and its length.
    fn text(&mut self, cx: &mut Core, start: &str, text: &[u8]) -> Result<(), Halt> {
        let len = format!("{:02X}", text.len());
        self.line(cx, &bfmt!(start, len, text, ".\n"))
    }

    fn name(&mut self, cx: &mut Core, start: &str, name: &[u8]) -> Result<(), Halt> {
        if self.uppercase {
            self.text(cx, start, &name.to_ascii_uppercase())
        } else {
            self.text(cx, start, name)
        }
    }

    fn checksum(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let sum = self.checksum.wrapping_add(b'C').wrapping_add(b'S') & 127;
        self.line(cx, format!("CS{sum:02X}.\n").as_bytes())?;
        self.checksum = 0;
        Ok(())
    }

    /// Adds symbols with their addresses and types. `first` is the number of the first one.
    fn symbols(
        &mut self,
        cx: &mut Core,
        list: &[Public],
        segment: Option<i32>,
        letter: char,
        first: u32,
        with_types: bool,
    ) -> Result<(), Halt> {
        for (number, symbol) in (first..).zip(list) {
            self.name(cx, &format!("N{letter}{number:X},"), &symbol.name)?;
            let offset = symbol.offset;
            let mut text = if let Some(segment) = segment {
                format!("AS{letter}{number:X},R{segment:X},{offset:X},+.\n")
            } else {
                let address = symbol.frame.wrapping_mul(16);
                format!("AS{letter}{number:X},{address:X},{offset:X},+.\n")
            };
            if with_types {
                let kind = symbol.kind;
                // Adding to a string never fails.
                let _ = if kind >= FIRST_ARRAY {
                    let array = kind.wrapping_sub(FIRST_ARRAY);
                    writeln!(text, "AT{letter}{number:X},T{array:X}.")
                } else {
                    writeln!(text, "AT{letter}{number:X},{kind:X}.")
                };
            }
            self.add(cx, text.as_bytes())?;
        }
        Ok(())
    }

    /// Adds the bytes of a segment between two positions, which are in the given block.
    fn data(
        &mut self,
        cx: &mut Core,
        segment: &Segment,
        block: usize,
        [start, end]: [i32; 2],
    ) -> Result<(), Halt> {
        let Ok(len) = usize::try_from(end.wrapping_sub(start)) else {
            return Err(cx.panic(NO_BLOCK));
        };
        if len == 0 {
            return Ok(());
        }
        let before = start.min(0).unsigned_abs() as usize;
        if before > ZEROS_BEFORE {
            return Err(cx.panic(NO_BLOCK));
        }
        let start = start.max(0).unsigned_abs() as usize;
        let bytes = from(&segment.data, block.wrapping_mul(BLOCK));
        if bytes.is_empty() {
            return Err(cx.panic(NO_BLOCK));
        }
        // Zeros follow the block.
        let bytes = bytes.iter().take(BLOCK).copied();
        let bytes = bytes.chain(std::iter::repeat(0)).skip(start % BLOCK);
        let mut bytes = std::iter::repeat_n(0, before).chain(bytes);
        let mut rest = len;
        while rest != 0 {
            let count = rest.min(LINE_BYTES);
            let mut line = b"LD".to_vec();
            for byte in bytes.by_ref().take(count) {
                for digit in [byte >> 4, byte & 15] {
                    line.extend(DIGITS.get(usize::from(digit)));
                }
            }
            line.extend_from_slice(b".\n");
            self.add(cx, &line)?;
            rest = rest.wrapping_sub(count);
        }
        Ok(())
    }

    fn fixup(&mut self, cx: &mut Core, fixup: &Fixup) -> Result<(), Halt> {
        let (size, addend) = (i32::from(fixup.size), fixup.addend);
        let text = match fixup.kind {
            FixupKind::Segment(number) => format!("L{number:X},10,/"),
            FixupKind::Offset(number) => format!("R{number:X},{addend:X},+"),
            FixupKind::Relative(number) => format!("R{number:X},{addend:X},+,P,-,{size:X},-"),
            FixupKind::Wrt(number, frame) => {
                let frame = match frame {
                    Frame::Segment(frame) => frame,
                    Frame::Absolute(address) => address.wrapping_neg(),
                };
                format!("R{number:X},{addend:X},+,L{number:X},+,L{frame:X},-")
            }
            FixupKind::External(number) => format!("X{number:X}"),
            FixupKind::ExternalRelative(number) => format!("X{number:X},P,-,{size:X},-"),
            FixupKind::ExternalSegment(number) => format!("Y{number:X},10,/"),
            FixupKind::ExternalWrt(number, frame) => {
                format!("X{number:X},Y{number:X},+,L{frame:X},-")
            }
        };
        self.line(cx, format!("LR({text},{size:X}).\n").as_bytes())
    }

    fn segment(&mut self, cx: &mut Core, number: i32, segment: &Segment) -> Result<(), Halt> {
        const SIZE: i32 = BLOCK as i32;
        self.line(cx, format!("SB{number:X}.\n").as_bytes())?;
        let mut position = 0i32;
        let mut block = 0usize;
        for fixup in &segment.fixups {
            loop {
                let rest = SIZE.wrapping_sub(position % SIZE);
                let end = position.wrapping_add(rest);
                let end = end.min(segment.position).min(fixup.offset);
                self.data(cx, segment, block, [position, end])?;
                let is_stuck = end == position && end != fixup.offset;
                position = end;
                let is_block_end = position % SIZE == 0;
                let is_missing = block.wrapping_mul(BLOCK) >= segment.data.len();
                if is_stuck && !is_block_end || is_block_end && is_missing {
                    return Err(cx.panic(NO_BLOCK));
                }
                if is_block_end {
                    block = block.wrapping_add(1);
                }
                if position == fixup.offset {
                    break;
                }
            }
            self.fixup(cx, fixup)?;
            position = position.wrapping_add(fixup.size.into());
        }
        while position < segment.position && block.wrapping_mul(BLOCK) < segment.data.len() {
            let end = segment.position.min(position.wrapping_add(SIZE));
            self.data(cx, segment, block, [position, end])?;
            position = end;
            block = block.wrapping_add(1);
        }
        self.checksum(cx)
    }
}

impl Ieee {
    pub(super) fn write_file(&self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        let mut to = Writer {
            out,
            checksum: 0,
            uppercase: self.uppercase,
        };
        let inname = cx.cmd.inname.clone().unwrap_or_default();
        to.text(cx, "MBFNASM,", &inname)?;
        let comment = cx.comment();
        to.text(cx, "CO0,", comment.as_bytes())?;
        to.line(cx, b"AD8,4,L.\n")?;
        let time = header_time(cx);
        to.line(cx, time.as_bytes())?;
        for file in self.ladsoft.iter().flat_map(|ladsoft| &ladsoft.files) {
            to.text(cx, "C0105,", file)?;
        }
        to.line(cx, b"CO101,07ENDHEAD.\n")?;
        to.checksum(cx)?;

        let has_debug = self.ladsoft.is_some();
        let skip = !has_debug && self.segments.first().is_some_and(|s| s.name == LINES);
        let segments = || {
            let numbered = self.segments.iter().enumerate();
            let numbered = numbered.map(|(position, segment)| (number_of(position), segment));
            numbered.skip(usize::from(skip))
        };
        for (number, segment) in segments() {
            if segment.align >= SEG_ABS {
                to.name(cx, &format!("ST{number:X},A,"), &segment.name)?;
                let address = segment.align.wrapping_sub(SEG_ABS).wrapping_mul(16);
                to.line(cx, format!("ASL{number:X},{address:X}.\n").as_bytes())?;
                continue;
            }
            let combine = match segment.combine {
                Combine::Private => 'S',
                Combine::Public => 'C',
                Combine::Common => 'M',
            };
            to.name(cx, &format!("ST{number:X},{combine},"), &segment.name)?;
            let (align, size) = (segment.align, segment.position);
            let text = format!("SA{number:X},{align:X}.\nASS{number:X},{size:X}.\n");
            to.add(cx, text.as_bytes())?;
        }

        // A source needs `..start`.
        let (entry, offset) = self.entry;
        if entry != 0 && !self.segments.is_empty() {
            let Some(number) = self.segment_number(entry) else {
                return Err(cx.panic("Start address records are incorrect"));
            };
            to.line(cx, format!("ASG,R{number:X},{offset:X},+.\n").as_bytes())?;
        }
        to.checksum(cx)?;

        let mut first = 1u32;
        for (position, segment) in self.segments.iter().enumerate() {
            let number = Some(number_of(position));
            to.symbols(cx, &segment.publics, number, 'I', first, has_debug)?;
            first = first.wrapping_add(segment.publics.len() as u32);
        }
        // The numbers start again.
        to.symbols(cx, &self.publics, None, 'I', 1, has_debug)?;
        for (number, name) in (1u32..).zip(&self.externals) {
            to.name(cx, &format!("NX{number:X},"), name)?;
        }
        to.checksum(cx)?;

        to.line(cx, b"CO100,06ENDSYM.\n")?;
        if let Some(ladsoft) = &self.ladsoft {
            for (number, array) in (1u32..).zip(&ladsoft.arrays) {
                let text = format!("TY{number:X},20,{:X},{:X}.\n", array.element, array.size);
                to.line(cx, text.as_bytes())?;
            }
            let mut first = 1u32;
            for (position, segment) in self.segments.iter().enumerate() {
                let number = Some(number_of(position));
                to.symbols(cx, &segment.locals, number, 'N', first, true)?;
                first = first.wrapping_add(segment.locals.len() as u32);
            }
        }
        for (number, segment) in segments() {
            if segment.has_lost_data {
                return Err(cx.panic(NO_BLOCK));
            }
            if segment.position != 0 {
                to.segment(cx, number, segment)?;
            }
        }
        to.line(cx, b"ME.\n")
    }
}
