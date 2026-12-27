//! Debug information of Mach-O files, as DWARF.

use super::{Macho, SOME_INSTRUCTIONS, section_key};
use crate::error::Halt;
use crate::output::dwarf::{Lines, set_length};
use crate::path::{basename, dirname};
use crate::session::Core;
use crate::srcfile::FileName;
use std::collections::HashMap;

/// MIPS assembler, the usual language of assembler sources.
const LANGUAGE: u16 = 0x8001;

const ABBREVIATIONS: [u8; 29] = [
    1, 0x11, 1, // the unit, which has children
    0x25, 0x0e, // the producer
    0x13, 0x05, // the language
    0x03, 0x0e, // the name
    0x1b, 0x0e, // the directory
    0x10, 0x06, // the table of lines
    0x11, 0x01, // the lowest address
    0x12, 0x01, // the highest address
    0, 0, //
    2, 0x2e, 0, // a subprogram without children
    0x11, 0x01, // the lowest address
    0x40, 0x01, // the frame base
    0, 0, 0,
];

pub(super) struct Dwarf {
    lines: Lines,
    dirs: Vec<Vec<u8>>,
    /// Every file has the number of its directory.
    files: Vec<(Vec<u8>, u32)>,
    by_dir: HashMap<Vec<u8>, u32>,
    by_file: HashMap<(Vec<u8>, u32), u32>,
    by_name: HashMap<FileName, u32>,
}

impl Dwarf {
    pub(super) fn new(pointer: u8) -> Dwarf {
        Dwarf {
            lines: Lines::new(pointer),
            dirs: Vec::new(),
            files: Vec::new(),
            by_dir: HashMap::new(),
            by_file: HashMap::new(),
            by_name: HashMap::new(),
        }
    }

    fn file_number(&mut self, cx: &Core, file: FileName) -> u32 {
        if let Some(number) = self.by_name.get(&file) {
            return *number;
        }
        let windows = cx.host.windows_paths();
        let name = cx.src.name(file);
        let dir = dirname(name, windows).to_vec();
        let dirs = &mut self.dirs;
        let dir = *self.by_dir.entry(dir).or_insert_with_key(|dir| {
            dirs.push(dir.clone());
            (dirs.len() as u32).wrapping_sub(1)
        });
        let entry = (basename(name, windows).to_vec(), dir);
        let files = &mut self.files;
        // The numbers of files start with one.
        let number = *self.by_file.entry(entry).or_insert_with_key(|entry| {
            files.push(entry.clone());
            files.len() as u32
        });
        self.by_name.insert(file, number);
        number
    }

    pub(super) fn linenum(&mut self, cx: &Core, file: FileName, line: i32) {
        let number = self.file_number(cx, file);
        self.lines.set_place(number, line);
    }

    /// The next data goes to this place.
    pub(super) fn output(&mut self, segment: i32, flags: u32, offset: u64) {
        if flags & SOME_INSTRUCTIONS != 0 {
            self.lines.output(segment, offset);
        }
    }
}

impl Macho {
    fn write_debug(&mut self, name: &[u8], data: &[u8]) {
        let number = self.by_name.get(&section_key(b"__DWARF", name));
        if let Some(number) = number {
            if let Some(section) = self.sections.get_mut(*number) {
                section.write(data);
            }
        }
    }

    /// Creates the sections with debug information.
    pub(super) fn debug_finish(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let Some(mut dwarf) = self.dwarf.take() else {
            return Ok(());
        };
        for name in [".debug_abbrev", ".debug_info", ".debug_line", ".debug_str"] {
            self.declare(cx, name.as_bytes())?;
        }
        let high = dwarf.lines.finish(|segment| {
            let number = self.by_segment.get(&segment);
            let section = number.and_then(|number| self.sections.get(*number));
            section.map_or(0, |section| section.size)
        });
        let (table, _) = dwarf.lines.table(2, &dwarf.dirs, &dwarf.files);
        self.write_debug(b"__debug_line", &table);

        let inname = cx.cmd.inname.clone().unwrap_or_default();
        let full = cx.host.canonical(&inname);
        let windows = cx.host.windows_paths();
        let mut strings = Vec::new();
        let mut positions = [0u32; 3];
        let texts = [
            cx.signature().as_bytes(),
            basename(&full, windows),
            dirname(&full, windows),
        ];
        for (position, text) in positions.iter_mut().zip(texts) {
            *position = strings.len() as u32;
            strings.extend_from_slice(text);
            strings.push(0);
        }
        self.write_debug(b"__debug_str", &strings);

        let [producer, name, dir] = positions;
        let mut info = vec![0; 4];
        info.extend_from_slice(&[2, 0, 0, 0, 0, 0]);
        info.extend_from_slice(&[if self.is_64() { 8 } else { 4 }, 1]);
        info.extend_from_slice(&producer.to_le_bytes());
        info.extend_from_slice(&LANGUAGE.to_le_bytes());
        info.extend_from_slice(&name.to_le_bytes());
        info.extend_from_slice(&dir.to_le_bytes());
        info.extend_from_slice(&[0; 4]);
        self.put_pointer(&mut info, 0);
        self.put_pointer(&mut info, high);
        info.push(2);
        self.put_pointer(&mut info, 0);
        self.put_pointer(&mut info, 0);
        info.push(0);
        set_length(&mut info);
        self.write_debug(b"__debug_info", &info);
        self.write_debug(b"__debug_abbrev", &ABBREVIATIONS);
        Ok(())
    }
}
