//! Debug information of ELF files, as DWARF or as stabs.

use super::{
    Elf, ElfKind, NAME_MAX, R_386_32, R_X86_64_32, R_X86_64_64, Reloc, RelocSymbol, SHF_EXECINSTR,
    SHT_PROGBITS, SHT_REL, SHT_RELA, SHT_STRTAB, STT_OBJECT, XSHN_ABS,
};
use crate::bytes::upto;
use crate::output::dwarf::{Lines, set_length};
use crate::output::typeinfo;
use crate::path::dirname;
use crate::session::Core;
use crate::sign::Sign;
use crate::srcfile::FileName;
use std::collections::HashMap;

const N_SO: u8 = 0x64;
const N_SLINE: u8 = 0x44;
const N_SOL: u8 = 0x84;

/// MIPS assembler, the usual language of assembler sources.
const LANGUAGE: u16 = 0x8001;

const ABBREVIATIONS: [u8; 29] = [
    1, 0x11, 1, // the unit, which has children
    0x11, 0x01, // the lowest address
    0x12, 0x01, // the highest address
    0x10, 0x06, // the table of lines
    0x03, 0x08, // the name
    0x1b, 0x08, // the directory
    0x25, 0x08, // the producer
    0x13, 0x05, // the language
    0, 0, //
    2, 0x2e, 0, // a subprogram without children
    0x11, 0x01, // the lowest address
    0x40, 0x18, // the frame base
    0, 0, 0,
];

pub(super) const STABS_SECTIONS: [&str; 3] = [".stab", ".stabstr", "*.stab"];
/// A star stands for the prefix of relocation sections.
pub(super) const DWARF_SECTIONS: [&str; 10] = [
    ".debug_aranges",
    "*.debug_aranges",
    ".debug_pubnames",
    ".debug_info",
    "*.debug_info",
    ".debug_abbrev",
    ".debug_line",
    "*.debug_line",
    ".debug_frame",
    ".debug_loc",
];
/// Where the sections with symbols are in the list above.
pub(super) const DWARF_SYMBOLS: [usize; 3] = [3, 5, 6];

struct StabLine {
    offset: u64,
    section: usize,
    line: i32,
    file: FileName,
}

#[derive(Default)]
pub(super) struct Stabs {
    /// A place in the source whose code is not known yet.
    place: Option<(FileName, i32)>,
    lines: Vec<StabLine>,
}

pub(super) struct Dwarf {
    lines: Lines,
    files: Vec<FileName>,
    numbers: HashMap<FileName, u32>,
}

pub(super) enum Debug {
    None,
    Stabs(Stabs),
    Dwarf(Dwarf),
}

impl Debug {
    pub(super) fn new(name: &str, pointer: u8) -> Debug {
        match name {
            "dwarf" => Debug::Dwarf(Dwarf {
                lines: Lines::new(pointer),
                files: Vec::new(),
                numbers: HashMap::new(),
            }),
            "stabs" => Debug::Stabs(Stabs::default()),
            _ => Debug::None,
        }
    }

    pub(super) fn section_names(&self) -> &'static [&'static str] {
        match self {
            Debug::None => &[],
            Debug::Stabs(_) => &STABS_SECTIONS,
            Debug::Dwarf(_) => &DWARF_SECTIONS,
        }
    }

    pub(super) fn linenum(&mut self, file: FileName, line: i32) {
        match self {
            Debug::None => {}
            Debug::Stabs(stabs) => stabs.place = Some((file, line)),
            Debug::Dwarf(dwarf) => {
                let files = &mut dwarf.files;
                let number = *dwarf.numbers.entry(file).or_insert_with(|| {
                    files.push(file);
                    files.len() as u32
                });
                dwarf.lines.set_place(number, line);
            }
        }
    }

    /// The next data goes to this place.
    pub(super) fn output(&mut self, section: usize, flags: u32, offset: u64) {
        if flags & SHF_EXECINSTR == 0 {
            return;
        }
        match self {
            Debug::None => {}
            Debug::Stabs(stabs) => {
                if let Some((file, line)) = stabs.place.take() {
                    stabs.lines.push(StabLine {
                        offset,
                        section,
                        line,
                        file,
                    });
                }
            }
            Debug::Dwarf(dwarf) => dwarf.lines.output(section as i32, offset),
        }
    }
}

/// A section with debug information.
#[derive(Default)]
pub(super) struct Row {
    pub(super) kind: u32,
    pub(super) data: Vec<u8>,
    /// The position of the section that this one belongs to in the list of names.
    pub(super) info: Option<usize>,
    pub(super) link: Option<usize>,
    pub(super) align: u64,
    pub(super) entsize: u64,
}

fn section_symbol(section: usize) -> RelocSymbol {
    // The empty symbol and the file come first.
    RelocSymbol::Index((section as u32).wrapping_add(2))
}

fn reloc(address: usize, symbol: RelocSymbol, kind: u32, addend: u64) -> Reloc {
    Reloc {
        address: address as u64,
        addend: addend.signed(),
        symbol,
        kind,
    }
}

fn plain(data: Vec<u8>, align: u64) -> Row {
    Row {
        kind: SHT_PROGBITS,
        data,
        align,
        ..Row::default()
    }
}

fn put_stab(out: &mut Vec<u8>, name: u32, kind: u8, desc: u16, value: u32) {
    out.extend_from_slice(&name.to_le_bytes());
    out.extend_from_slice(&[kind, 0]);
    out.extend_from_slice(&desc.to_le_bytes());
    out.extend_from_slice(&value.to_le_bytes());
}

impl Elf {
    /// Stores the type of the variable that got a label last.
    pub(super) fn set_type(&mut self, kind: u32) {
        let size = match typeinfo::kind(kind) {
            typeinfo::BYTE => 1,
            typeinfo::WORD => 2,
            typeinfo::DWORD | typeinfo::FLOAT => 4,
            typeinfo::QWORD => 8,
            typeinfo::TBYTE => 10,
            typeinfo::OWORD => 16,
            typeinfo::YWORD => 32,
            typeinfo::ZWORD => 64,
            _ => return,
        };
        if let Some(symbol) = self.symbols.last_mut() {
            if symbol.info == 0 && symbol.section != XSHN_ABS {
                symbol.size = size;
                symbol.info = STT_OBJECT;
            }
        }
    }

    pub(super) fn reloc_names(&self) -> (&'static str, u32) {
        if self.kind == ElfKind::Elf32 {
            (".rel", SHT_REL)
        } else {
            (".rela", SHT_RELA)
        }
    }

    pub(super) fn reloc_size(&self) -> u64 {
        match self.kind {
            ElfKind::Elf32 => 8,
            ElfKind::Elfx32 => 12,
            ElfKind::Elf64 => 24,
        }
    }

    /// The relocation for 32 bits and the one for an address.
    fn reloc_kinds(&self) -> (u32, u32) {
        match self.kind {
            ElfKind::Elf32 => (R_386_32, R_386_32),
            ElfKind::Elfx32 => (R_X86_64_32, R_X86_64_32),
            ElfKind::Elf64 => (R_X86_64_32, R_X86_64_64),
        }
    }

    fn reloc_row(&self, relocs: &[Reloc], info: usize) -> Row {
        Row {
            kind: self.reloc_names().1,
            data: self.reloc_table(relocs, 0),
            info: Some(info),
            align: self.word(),
            entsize: self.reloc_size(),
            ..Row::default()
        }
    }

    /// The sections with debug information in the order of their names.
    pub(super) fn debug_rows(&mut self, cx: &mut Core) -> Vec<Row> {
        let inname = cx.cmd.inname.clone().unwrap_or_default();
        let module = upto(&inname, NAME_MAX);
        match std::mem::replace(&mut self.debug, Debug::None) {
            Debug::None => Vec::new(),
            Debug::Stabs(stabs) => self.stabs_rows(cx, &stabs, module),
            Debug::Dwarf(dwarf) => {
                let full = cx.host.canonical(&inname);
                let dir = dirname(&full, cx.host.windows_paths());
                self.dwarf_rows(cx, dwarf, module, upto(dir, NAME_MAX))
            }
        }
    }

    fn stabs_rows(&self, cx: &Core, stabs: &Stabs, module: &[u8]) -> Vec<Row> {
        let mut strings = vec![0];
        let mut names = HashMap::new();
        let mut main = None;
        for line in &stabs.lines {
            names.entry(line.file).or_insert_with(|| {
                let name = cx.src.name(line.file);
                let position = strings.len() as u32;
                strings.extend_from_slice(name);
                strings.push(0);
                if name == module {
                    main = Some(line.file);
                }
                position
            });
        }

        let mut out = Vec::new();
        let mut relocs = Vec::new();
        let (kind, _) = self.reloc_kinds();
        let mut count = 0u16;
        if let Some(first) = stabs.lines.first() {
            let mut current = main.unwrap_or(first.file);
            let name = |file| names.get(&file).copied().unwrap_or(0);
            let mut put = |out: &mut Vec<u8>, name, stab, desc, value: u64, section| {
                put_stab(out, name, stab, desc, value as u32);
                let place = out.len().wrapping_sub(4);
                relocs.push(reloc(place, section_symbol(section), kind, value));
                count = count.wrapping_add(1);
            };
            put_stab(&mut out, name(first.file), 0, 0, strings.len() as u32);
            put(&mut out, name(current), N_SO, 0, 0, first.section);
            for line in &stabs.lines {
                if line.file != current {
                    current = line.file;
                    let name = name(current);
                    put(&mut out, name, N_SOL, 0, line.offset, line.section);
                }
                let desc = line.line as u16;
                put(&mut out, 0, N_SLINE, desc, line.offset, line.section);
            }
        }
        put_stab(&mut out, 0, N_SO, 0, 0);
        count = count.wrapping_add(1);
        // The first entry has the count of the others.
        for (place, byte) in out.iter_mut().skip(6).zip(count.to_le_bytes()) {
            *place = byte;
        }

        vec![
            Row {
                link: Some(1),
                entsize: 12,
                ..plain(out, 4)
            },
            Row {
                kind: SHT_STRTAB,
                ..plain(strings, 4)
            },
            self.reloc_row(&relocs, 0),
        ]
    }

    fn dwarf_rows(&self, cx: &Core, mut dwarf: Dwarf, module: &[u8], dir: &[u8]) -> Vec<Row> {
        let length = |section: i32| {
            let section = self.sections.get(section as usize);
            section.map_or(0, |section| section.length)
        };
        let high = dwarf.lines.finish(length);
        let mut ranges = Vec::new();
        let mut range_relocs = Vec::new();
        let mut info = Vec::new();
        let mut info_relocs = Vec::new();
        let mut abbreviations = Vec::new();
        let mut table = Vec::new();
        let mut table_relocs = Vec::new();

        if let Some(first) = dwarf.lines.programs.first() {
            let (kind, address_kind) = self.reloc_kinds();
            // The sections with debug information have symbols after the other sections.
            let symbol = |number| section_symbol(self.sections.len().wrapping_add(number));
            let (info_symbol, abbreviation_symbol, line_symbol) = (symbol(0), symbol(1), symbol(2));
            let pointer = self.word() as u8;
            let version: u16 = if self.kind == ElfKind::Elf32 { 2 } else { 3 };

            ranges.extend_from_slice(&[0, 0, 0, 0, 2, 0]);
            range_relocs.push(reloc(ranges.len(), info_symbol, kind, 0));
            ranges.extend_from_slice(&[0, 0, 0, 0, pointer, 0, 0, 0, 0, 0]);
            for program in &dwarf.lines.programs {
                let symbol = section_symbol(program.key as usize);
                range_relocs.push(reloc(ranges.len(), symbol, address_kind, 0));
                self.put_word(&mut ranges, 0);
                self.put_word(&mut ranges, length(program.key));
            }
            self.put_word(&mut ranges, 0);
            self.put_word(&mut ranges, 0);
            set_length(&mut ranges);

            let code = section_symbol(first.key as usize);
            info.extend_from_slice(&[0; 4]);
            info.extend_from_slice(&version.to_le_bytes());
            info_relocs.push(reloc(info.len(), abbreviation_symbol, kind, 0));
            info.extend_from_slice(&[0, 0, 0, 0, pointer, 1]);
            info_relocs.push(reloc(info.len(), code, address_kind, 0));
            self.put_word(&mut info, 0);
            info_relocs.push(reloc(info.len(), code, address_kind, high));
            let in_place = self.kind == ElfKind::Elf32;
            self.put_word(&mut info, if in_place { high } else { 0 });
            info_relocs.push(reloc(info.len(), line_symbol, kind, 0));
            info.extend_from_slice(&[0; 4]);
            for text in [module, dir, cx.signature().as_bytes()] {
                info.extend_from_slice(text);
                info.push(0);
            }
            info.extend_from_slice(&LANGUAGE.to_le_bytes());
            info.push(2);
            info_relocs.push(reloc(info.len(), code, address_kind, 0));
            self.put_word(&mut info, 0);
            info.extend_from_slice(&[0, 0]);
            set_length(&mut info);

            abbreviations = ABBREVIATIONS.to_vec();

            let name = |&file: &FileName| (cx.src.name(file).to_vec(), 0);
            let files: Vec<_> = dwarf.files.iter().map(name).collect();
            let (data, mut position) = dwarf.lines.table(version, &[], &files);
            table = data;
            for program in &dwarf.lines.programs {
                let symbol = section_symbol(program.key as usize);
                // The address is after the three bytes of its opcode.
                let place = position.wrapping_add(3);
                table_relocs.push(reloc(place, symbol, address_kind, 0));
                position = position.wrapping_add(program.code.len());
            }
        }

        vec![
            plain(ranges, 1),
            self.reloc_row(&range_relocs, 0),
            plain(Vec::new(), 1),
            plain(info, 1),
            self.reloc_row(&info_relocs, 3),
            plain(abbreviations, 1),
            plain(table, 1),
            self.reloc_row(&table_relocs, 6),
            plain(Vec::new(), 8),
            plain(Vec::new(), 1),
        ]
    }
}
