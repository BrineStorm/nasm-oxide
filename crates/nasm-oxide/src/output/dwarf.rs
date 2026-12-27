//! The line programs of DWARF, which ELF and Mach-O share.

use crate::sign::Sign;
use std::collections::HashMap;

/// The smallest step of a line in a special opcode.
const LINE_BASE: i32 = -5;
const LINE_RANGE: i32 = 14;
const OPCODE_BASE: i32 = 13;

const DW_LNS_EXTENDED: u8 = 0;
const DW_LNS_COPY: u8 = 1;
const DW_LNS_ADVANCE_PC: u8 = 2;
const DW_LNS_ADVANCE_LINE: u8 = 3;
const DW_LNS_SET_FILE: u8 = 4;
const DW_LNE_END_SEQUENCE: u8 = 1;
const DW_LNE_SET_ADDRESS: u8 = 2;

fn put_uleb(out: &mut Vec<u8>, mut value: u64) {
    loop {
        let byte = value as u8 & 0x7f;
        value >>= 7;
        if value == 0 {
            out.push(byte);
            return;
        }
        out.push(byte | 0x80);
    }
}

fn put_sleb(out: &mut Vec<u8>, mut value: i32) {
    loop {
        let byte = value as u8 & 0x7f;
        let rest = value >> 6;
        value >>= 7;
        if rest == 0 || rest == -1 {
            out.push(byte);
            return;
        }
        out.push(byte | 0x80);
    }
}

/// The lines of one section.
pub(super) struct Program {
    pub(super) key: i32,
    pub(super) code: Vec<u8>,
    line: i32,
    file: u32,
    offset: u64,
}

/// The lines of all sections with code.
pub(super) struct Lines {
    /// The size of an address.
    pointer: u8,
    pub(super) programs: Vec<Program>,
    by_key: HashMap<i32, usize>,
    line: i32,
    file: u32,
    /// A line is known, and its code is not.
    pending: bool,
}

impl Lines {
    pub(super) fn new(pointer: u8) -> Lines {
        Lines {
            pointer,
            programs: Vec::new(),
            by_key: HashMap::new(),
            line: 0,
            file: 0,
            pending: false,
        }
    }

    pub(super) fn set_place(&mut self, file: u32, line: i32) {
        self.file = file;
        self.line = line;
        self.pending = true;
    }

    /// Code of the current line goes to this offset.
    pub(super) fn output(&mut self, key: i32, offset: u64) {
        let count = self.programs.len();
        let number = *self.by_key.entry(key).or_insert(count);
        if number == count {
            let length = self.pointer.wrapping_add(1);
            let mut code = vec![DW_LNS_EXTENDED, length, DW_LNE_SET_ADDRESS];
            code.resize(code.len().wrapping_add(usize::from(self.pointer)), 0);
            self.programs.push(Program {
                key,
                code,
                line: 1,
                file: 1,
                offset: 0,
            });
        }
        if !self.pending {
            return;
        }
        let Some(program) = self.programs.get_mut(number) else {
            return;
        };
        let code = &mut program.code;
        if self.file != program.file {
            code.extend_from_slice(&[DW_LNS_SET_FILE, self.file as u8]);
            program.file = self.file;
        }
        let line_step = self.line.wrapping_sub(program.line);
        let step = (offset as i32).wrapping_sub(program.offset as i32);
        if line_step != 0 {
            let special = line_step
                .wrapping_sub(LINE_BASE)
                .wrapping_add(LINE_RANGE.wrapping_mul(step))
                .wrapping_add(OPCODE_BASE);
            let near = (LINE_BASE..LINE_BASE.wrapping_add(LINE_RANGE)).contains(&line_step);
            if near && special < 256 {
                code.push(special as u8);
            } else {
                code.push(DW_LNS_ADVANCE_LINE);
                put_sleb(code, line_step);
                if step != 0 {
                    code.push(DW_LNS_ADVANCE_PC);
                    put_uleb(code, i64::from(step).unsigned());
                }
                code.push(DW_LNS_COPY);
            }
            program.line = self.line;
            program.offset = offset;
        }
        self.pending = false;
    }

    /// Ends every program at the end of its section, and returns the size of all sections.
    pub(super) fn finish(&mut self, length: impl Fn(i32) -> u64) -> u64 {
        let mut high = 0u64;
        for program in &mut self.programs {
            let length = length(program.key);
            program.code.extend_from_slice(&[
                DW_LNS_ADVANCE_PC,
                length.wrapping_sub(program.offset) as u8,
                DW_LNS_EXTENDED,
                1,
                DW_LNE_END_SEQUENCE,
            ]);
            high = high.wrapping_add(length);
        }
        high
    }

    /// The table of lines. Files have the number of their directory. Also returns where the
    /// first program starts.
    pub(super) fn table(
        &self,
        version: u16,
        dirs: &[Vec<u8>],
        files: &[(Vec<u8>, u32)],
    ) -> (Vec<u8>, usize) {
        let mut header = vec![1, 1, LINE_BASE as u8, LINE_RANGE as u8, OPCODE_BASE as u8];
        // The count of arguments for every standard opcode.
        header.extend_from_slice(&[0, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 1]);
        for dir in dirs {
            header.extend_from_slice(dir);
            header.push(0);
        }
        header.push(0);
        for (name, dir) in files {
            header.extend_from_slice(name);
            header.extend_from_slice(&[0, *dir as u8, 0, 0]);
        }
        header.push(0);

        let mut out = vec![0; 4];
        out.extend_from_slice(&version.to_le_bytes());
        out.extend_from_slice(&(header.len() as u32).to_le_bytes());
        out.extend_from_slice(&header);
        let start = out.len();
        for program in &self.programs {
            out.extend_from_slice(&program.code);
        }
        set_length(&mut out);
        (out, start)
    }
}

/// Puts the size of the data into its first four bytes, which do not count.
pub(super) fn set_length(data: &mut [u8]) {
    let length = (data.len() as u32).wrapping_sub(4);
    if let Some(place) = data.first_chunk_mut::<4>() {
        *place = length.to_le_bytes();
    }
}
