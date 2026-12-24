//! Records of the `obj` format. A record that gets too long goes on in a new one.

use crate::bytes::{bfmt, upto};
use crate::error::Halt;
use crate::generated::warnings::WARN_OTHER;
use crate::session::Core;

/// The most bytes in a record without its type and its length.
pub(super) const MAX_LENGTH: usize = 1024 - 3;
const MAX_NAME: u8 = u8::MAX;

pub(super) const THEADR: u8 = 0x80;
pub(super) const COMENT: u8 = 0x88;
pub(super) const MODEND: u8 = 0x8a;
pub(super) const MODE32: u8 = 0x8b;
pub(super) const EXTDEF: u8 = 0x8c;
pub(super) const PUBDEF: u8 = 0x90;
pub(super) const LINNUM: u8 = 0x94;
pub(super) const LNAMES: u8 = 0x96;
pub(super) const SEGDEF: u8 = 0x98;
pub(super) const GRPDEF: u8 = 0x9a;
pub(super) const FIXUPP: u8 = 0x9c;
pub(super) const FIXU32: u8 = 0x9d;
pub(super) const LEDATA: u8 = 0xa0;
pub(super) const COMDEF: u8 = 0xb0;

/// The kind of a comment record with a symbol for the debugger.
pub(super) const SYMBOL_COMMENT: u32 = 0xc0e6;

/// What every part of a long record starts with.
#[derive(Clone, Copy, Default)]
pub(super) enum Start {
    #[default]
    Nothing,
    /// The parameters are the current offset, the segment and the offset where the part starts.
    Data,
    /// The parameters are the group, the segment and the frame when both are zero.
    Public,
    /// The parameters are the group and the segment.
    Lines,
    Symbols,
}

/// The size of the numbers that have 16 or 32 bits. All of them in a record are the same.
#[derive(Clone, Copy, Default, PartialEq, Eq)]
pub(super) enum Wide {
    #[default]
    Unknown,
    Short,
    Long,
}

#[derive(Default)]
pub(super) struct Record {
    pub(super) kind: u8,
    pub(super) start: Start,
    pub(super) params: [u32; 3],
    buffer: Vec<u8>,
    /// The bytes that stay here when the record goes on in a new one.
    committed: usize,
    wide: Wide,
    /// The record that follows this one in the file.
    child: Option<Box<Record>>,
    /// The finished records.
    pub(super) out: Vec<u8>,
}

impl Record {
    pub(super) fn new(kind: u8, start: Start, params: [u32; 3]) -> Record {
        Record {
            kind,
            start,
            params,
            ..Record::default()
        }
    }

    /// Finishes the record with its committed bytes and drops the others.
    pub(super) fn emit(&mut self) {
        if self.committed != 0 {
            let bytes = upto(&self.buffer, self.committed);
            let kind = self.kind | u8::from(self.wide == Wide::Long);
            let length = (bytes.len() as u16).wrapping_add(1).to_le_bytes();
            let sum = length.iter().chain(bytes);
            let sum = sum.fold(kind, |sum, &byte| sum.wrapping_add(byte));
            self.out.push(kind);
            self.out.extend_from_slice(&length);
            self.out.extend_from_slice(bytes);
            self.out.push(sum.wrapping_neg());
        }
        if let Some(mut child) = self.child.take() {
            child.emit();
            self.out.append(&mut child.out);
        }
        self.buffer.clear();
        self.committed = 0;
        self.wide = Wide::Unknown;
    }

    pub(super) fn commit(&mut self) {
        self.committed = self.buffer.len();
    }

    /// Finishes the record with all its bytes.
    pub(super) fn finish(&mut self) {
        self.commit();
        self.emit();
    }

    pub(super) fn is_empty(&self) -> bool {
        self.buffer.is_empty()
    }

    fn write_start(&mut self) {
        // The parts of the start must not write another start.
        self.committed = 1;
        let [first, second, third] = self.params;
        match self.start {
            Start::Nothing => {}
            Start::Data => {
                self.index(second);
                self.params = [first, second, first];
                self.number(first);
            }
            Start::Public => {
                self.index(first);
                self.index(second);
                if first | second == 0 {
                    self.word(third);
                }
            }
            Start::Lines => {
                self.index(first);
                self.index(second);
            }
            Start::Symbols => self.word_be(SYMBOL_COMMENT),
        }
        self.commit();
    }

    /// Goes on in a new record, which takes the bytes that are not committed.
    fn bump(&mut self) {
        let rest = self.buffer.split_off(self.committed.min(self.buffer.len()));
        self.emit();
        if !rest.is_empty() {
            self.write_start();
            self.buffer.extend_from_slice(&rest);
        }
    }

    /// Makes a new record if one with committed bytes is here. The segment has a gap.
    pub(super) fn skip(&mut self) {
        if self.committed != 0 {
            self.bump();
        }
    }

    /// Makes room for the next bytes.
    fn check(&mut self, size: usize) {
        if self.buffer.len().wrapping_add(size) > MAX_LENGTH {
            self.bump();
        }
        if self.committed == 0 {
            self.write_start();
        }
    }

    fn put(&mut self, bytes: &[u8]) {
        self.check(bytes.len());
        self.buffer.extend_from_slice(bytes);
    }

    /// Adds as many bytes as fit and commits them. Returns how many that were.
    pub(super) fn fill(&mut self, bytes: &[u8]) -> usize {
        self.check(1);
        let bytes = upto(bytes, MAX_LENGTH.saturating_sub(self.buffer.len()));
        self.buffer.extend_from_slice(bytes);
        self.commit();
        bytes.len()
    }

    pub(super) fn byte(&mut self, value: u32) {
        self.put(&[value as u8]);
    }

    pub(super) fn word(&mut self, value: u32) {
        self.put(&(value as u16).to_le_bytes());
    }

    pub(super) fn word_be(&mut self, value: u32) {
        self.put(&(value as u16).to_be_bytes());
    }

    pub(super) fn dword(&mut self, value: u32) {
        self.put(&value.to_le_bytes());
    }

    /// Sets the size of the numbers. Some linkers need the right one in records without numbers.
    pub(super) fn force(&mut self, wide: Wide) {
        if self.wide != Wide::Unknown && self.wide != wide {
            self.bump();
        }
        self.wide = wide;
    }

    /// Writes a number of 16 or 32 bits.
    pub(super) fn number(&mut self, value: u32) {
        if self.kind & 1 != 0 {
            self.wide = Wide::Long;
        }
        if value > 0xffff {
            self.force(Wide::Long);
        }
        if self.wide == Wide::Long {
            self.dword(value);
            // A new record does not have the size yet.
            self.wide = Wide::Long;
        } else {
            self.wide = Wide::Short;
            self.word(value);
        }
    }

    pub(super) fn index(&mut self, value: u32) {
        if value < 128 {
            self.byte(value);
        } else {
            self.word((value >> 8) | (value << 8) | 0x80);
        }
    }

    /// Writes a number that takes from one to five bytes.
    pub(super) fn variable(&mut self, value: u32) {
        match value {
            0..=128 => self.byte(value),
            129..=0xffff => {
                self.byte(129);
                self.word(value);
            }
            0x1_0000..=0xff_ffff => self.dword((value << 8).wrapping_add(132)),
            _ => {
                self.byte(136);
                self.dword(value);
            }
        }
    }

    pub(super) fn name(&mut self, cx: &mut Core, name: &[u8], uppercase: bool) -> Result<(), Halt> {
        let max = usize::from(MAX_NAME);
        if name.len() > max {
            let msg = bfmt!(
                "truncating object name `",
                upto(name, 64),
                "...' to ",
                max,
                " bytes"
            );
            cx.warn(WARN_OTHER, msg)?;
        }
        let name = upto(name, max);
        let mut bytes = vec![name.len() as u8];
        bytes.extend_from_slice(name);
        if uppercase {
            bytes
                .get_mut(1..)
                .unwrap_or_default()
                .make_ascii_uppercase();
        }
        self.put(&bytes);
        Ok(())
    }

    /// The record with the relocations of this one.
    pub(super) fn fixups(&mut self, kind: u8) -> &mut Record {
        let new = || Box::new(Record::new(kind, Start::Nothing, [0; 3]));
        self.child.get_or_insert_with(new)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn long_records() {
        let mut record = Record::new(LEDATA, Start::Data, [0, 1, 0]);
        let mut offset = 0;
        while offset < 2000 {
            let count = record.fill(&vec![0; 2000 - offset]);
            offset += count;
            record.params[0] = offset as u32;
        }
        record.emit();
        // The index and the offset take three bytes of every record.
        let first = MAX_LENGTH - 3;
        let second = 2000 - first;
        assert_eq!(record.out.len(), 2000 + 2 * (3 + 3 + 1));
        assert_eq!(record.out[..6], [LEDATA, 0xfe, 3, 1, 0, 0]);
        let next = &record.out[MAX_LENGTH + 4..];
        let length = (second as u16 + 4).to_le_bytes();
        let start = (first as u16).to_le_bytes();
        assert_eq!(
            next[..6],
            [LEDATA, length[0], length[1], 1, start[0], start[1]]
        );
        for part in [&record.out[..MAX_LENGTH + 4], next] {
            assert_eq!(
                part.iter().fold(0u8, |sum, byte| sum.wrapping_add(*byte)),
                0
            );
        }
    }
}
