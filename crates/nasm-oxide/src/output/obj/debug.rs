//! Debug information of Borland.

use std::collections::HashMap;

use super::record::{COMENT, LINNUM, Record, Start};
use super::{DEFAULT_LABEL_TYPE, Obj};
use crate::error::Halt;
use crate::output::typeinfo;
use crate::session::Core;
use crate::sign::Sign;

const TYPE_COMMENT: u32 = 0xc0e3;
const FILE_COMMENT: u32 = 0xc0e8;
const COMPILER_COMMENT: u32 = 0xc0ea;
/// The number of the first array type.
const FIRST_ARRAY: u32 = 31;
const ARRAY: u32 = 0x1a;

/// The types that are always there, as the number, the size and the description.
const TYPES: [(u32, u32, &[u8]); 7] = [
    (0x18, 6, &[0x2a]),
    (0x19, 0, &[0x24, 0]),
    (0x1a, 0, &[0x24, 1]),
    (0x1b, 0, &[0x23, 0, 0, 0]),
    (0x1c, 0, &[0x23, 0, 4, 0]),
    (0x1d, 0, &[0x23, 0, 1, 0]),
    (0x1e, 0, &[0x23, 0, 5, 0]),
];

struct Line {
    segment: usize,
    offset: u32,
    number: u32,
}

struct File {
    name: Vec<u8>,
    lines: Vec<Line>,
}

struct Array {
    size: u32,
    element: u32,
}

#[derive(Default)]
pub(super) struct Borland {
    files: Vec<File>,
    /// The files by name in lower case.
    by_name: HashMap<Vec<u8>, usize>,
    arrays: Vec<Array>,
    /// The segment and the number of the label that gets the next type.
    pub(super) last_label: Option<(usize, usize)>,
}

impl Borland {
    pub(super) fn add_line(&mut self, name: &[u8], segment: usize, offset: u32, number: i32) {
        let new = self.files.len();
        let file = *self.by_name.entry(name.to_ascii_lowercase()).or_insert(new);
        if file == new {
            self.files.push(File {
                name: name.to_vec(),
                lines: Vec::new(),
            });
        }
        if let Some(file) = self.files.get_mut(file) {
            file.lines.push(Line {
                segment,
                offset,
                number: number.unsigned(),
            });
        }
    }

    /// The number of the type for the data after a label.
    pub(super) fn data_type(&mut self, info: u32) -> u32 {
        let (kind, size) = match typeinfo::kind(info) {
            typeinfo::BYTE => (8, 1),
            typeinfo::WORD => (10, 2),
            typeinfo::DWORD => (12, 4),
            typeinfo::FLOAT => (14, 4),
            typeinfo::QWORD => (15, 8),
            typeinfo::TBYTE => (16, 10),
            _ => (DEFAULT_LABEL_TYPE, 0),
        };
        let count = info >> 8;
        if count <= 1 {
            return kind;
        }
        let number = FIRST_ARRAY.wrapping_add(self.arrays.len() as u32);
        self.arrays.push(Array {
            size: count.wrapping_mul(size),
            element: kind,
        });
        number
    }

    pub(super) fn write_types(&self, record: &mut Record) {
        record.kind = COMENT;
        record.word_be(COMPILER_COMMENT);
        record.byte(4);
        record.byte(0);
        record.finish();
        for (number, size, description) in TYPES {
            record.word_be(TYPE_COMMENT);
            record.word(number);
            record.word(size);
            for &byte in description {
                record.byte(byte.into());
            }
            record.finish();
        }
        for (number, array) in (FIRST_ARRAY..).zip(&self.arrays) {
            record.word_be(TYPE_COMMENT);
            record.word(number);
            record.word(array.size);
            record.byte(ARRAY);
            record.byte(array.element);
            record.finish();
        }
    }
}

impl Obj {
    pub(super) fn write_lines(
        &self,
        cx: &mut Core,
        borland: &Borland,
        record: &mut Record,
    ) -> Result<(), Halt> {
        for file in &borland.files {
            record.kind = COMENT;
            record.start = Start::Nothing;
            record.word_be(FILE_COMMENT);
            record.byte(0);
            record.name(cx, &file.name, self.uppercase)?;
            record.dword(0);
            record.finish();

            record.kind = LINNUM;
            record.start = Start::Lines;
            let mut segment = None;
            for line in &file.lines {
                if segment != Some(line.segment) {
                    segment = Some(line.segment);
                    record.emit();
                }
                let [group, number] = self.segment_place(line.segment);
                record.params = [group, number, 0];
                record.word(line.number);
                record.number(line.offset);
                record.commit();
            }
            record.emit();
        }
        Ok(())
    }
}
