//! Debug information of LADsoft.

use std::collections::HashMap;

use crate::output::typeinfo;

/// The segment for line numbers, which is always the first one.
pub(super) const LINES: &[u8] = b"??LINE";
/// The types from here on are arrays.
pub(super) const FIRST_ARRAY: u32 = 0x100;
const NEAR_LABEL: u32 = 0x10;

pub(super) struct Array {
    pub(super) size: u32,
    pub(super) element: u32,
}

#[derive(Default)]
pub(super) struct Ladsoft {
    pub(super) files: Vec<Vec<u8>>,
    /// The files by name in lower case.
    by_name: HashMap<Vec<u8>, usize>,
    pub(super) arrays: Vec<Array>,
}

impl Ladsoft {
    /// The number of a file, which has only one byte.
    pub(super) fn file(&mut self, name: &[u8]) -> u8 {
        let new = self.files.len();
        let file = *self.by_name.entry(name.to_ascii_lowercase()).or_insert(new);
        if file == new {
            self.files.push(name.to_vec());
        }
        file as u8
    }

    /// The number of the type for the data after a label.
    pub(super) fn data_type(&mut self, info: u32) -> u32 {
        let element = match typeinfo::kind(info) {
            typeinfo::BYTE => 1,
            typeinfo::WORD => 3,
            typeinfo::DWORD => 5,
            typeinfo::FLOAT => 9,
            typeinfo::QWORD => 10,
            typeinfo::TBYTE => 11,
            _ => NEAR_LABEL,
        };
        let size = info >> 8;
        if size <= 1 {
            return element;
        }
        self.arrays.push(Array { size, element });
        FIRST_ARRAY.wrapping_add(self.arrays.len() as u32)
    }
}
