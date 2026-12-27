//! Debug information of Windows, the `cv8` format.

use super::{
    CNT_INITIALIZED, Coff, MEM_EXECUTE, MEM_READ, Reloc, RelocSymbol, Section, align_flags,
};
use crate::bytes::{at, bfmt};
use crate::error::Halt;
use crate::output::md5::md5;
use crate::output::{Symbol, SymbolKind, typeinfo};
use crate::session::Core;
use crate::sign::Sign;
use crate::srcfile::FileName;
use std::collections::{BTreeMap, HashMap};

const MEM_DISCARDABLE: u32 = 0x0200_0000;

/// The place of a symbol in its section, and the number of the section. The numbers are the same
/// for both processors.
const REL_SECREL: u16 = 0x0b;
const REL_SECTION: u16 = 0x0a;

const SYMBOLS: u32 = 0xf1;
const LINES: u32 = 0xf2;
const FILE_NAMES: u32 = 0xf3;
const FILES: u32 = 0xf4;

const S_OBJNAME: u16 = 0x1101;
const S_LABEL32: u16 = 0x1105;
const S_LDATA32: u16 = 0x110c;
const S_GDATA32: u16 = 0x110d;
const S_COMPILE2: u16 = 0x1116;

const CREATOR: &[u8] = b"The Netwide Assembler 3.02\0";

struct SourceFile {
    fullname: Vec<u8>,
    sum: [u8; 16],
    /// The offsets and the lines by the number of the section.
    lines: HashMap<usize, Vec<(u32, i32)>>,
}

struct DebugSymbol {
    name: Vec<u8>,
    /// Nothing for code.
    data: Option<u16>,
    symtype: u32,
}

pub(super) struct CodeView {
    symbol_section: usize,
    type_section: usize,
    files: Vec<SourceFile>,
    by_name: HashMap<FileName, usize>,
    symbols: Vec<DebugSymbol>,
}

fn put16(section: &mut Section, value: u16) {
    section.write(&value.to_le_bytes());
}

fn put32(section: &mut Section, value: u32) {
    section.write(&value.to_le_bytes());
}

fn align4(section: &mut Section) {
    let length = section.data.as_ref().map_or(0, Vec::len);
    let padding = length.wrapping_neg() & 3;
    section.write([0; 3].get(..padding).unwrap_or_default());
}

/// Writes the empty place of a symbol, which the linker fills in.
fn put_place(section: &mut Section, symbol: RelocSymbol) {
    let address = section.length;
    for (address, kind) in [
        (address, REL_SECREL),
        (address.wrapping_add(4), REL_SECTION),
    ] {
        section.relocs.push(Reloc {
            address,
            symbol,
            kind,
        });
    }
    section.write(&[0; 6]);
}

fn put_files(section: &mut Section, files: &[SourceFile]) {
    let names = files.iter().map(|file| file.fullname.len() as u32);
    let length = names
        .clone()
        .fold(1u32, |sum, len| sum.wrapping_add(len).wrapping_add(1));
    put32(section, FILE_NAMES);
    put32(section, length);
    section.write(&[0]);
    for file in files {
        section.write(&file.fullname);
        section.write(&[0]);
    }
    align4(section);

    put32(section, FILES);
    put32(section, (files.len() as u32).wrapping_mul(24));
    let mut position = 1u32;
    for (file, length) in files.iter().zip(names) {
        put32(section, position);
        put16(section, 0x0110);
        section.write(&file.sum);
        put16(section, 0);
        position = position.wrapping_add(length).wrapping_add(1);
    }
    align4(section);
}

fn put_types(section: &mut Section) {
    put32(section, 4);
    // An empty list of arguments.
    put16(section, 6);
    put16(section, 0x1201);
    put32(section, 0);
    // A procedure with this list and without a result.
    put16(section, 14);
    put16(section, 0x1008);
    put32(section, 3);
    put32(section, 0);
    put32(section, 0x1000);
}

impl CodeView {
    /// The line tables of all sections with code.
    fn put_lines(&self, section: &mut Section, lengths: &[u32]) {
        // The files of every section in the order of their numbers.
        let mut users: BTreeMap<usize, Vec<usize>> = BTreeMap::new();
        for (number, file) in self.files.iter().enumerate() {
            for user in file.lines.keys() {
                users.entry(*user).or_default().push(number);
            }
        }
        for (user, files) in users {
            let lines = |number: &usize| self.files.get(*number)?.lines.get(&user);
            let mut length = 12u32;
            for list in files.iter().filter_map(lines) {
                let size = (list.len() as u32).wrapping_mul(8).wrapping_add(12);
                length = length.wrapping_add(size);
            }
            put32(section, LINES);
            put32(section, length);
            put_place(section, RelocSymbol::Section((user as u32).wrapping_mul(2)));
            put16(section, 0);
            put32(section, lengths.get(user).copied().unwrap_or(0));
            // A file may have lines only in other sections.
            for number in &files {
                let Some(list) = lines(number) else {
                    continue;
                };
                let count = list.len() as u32;
                put32(section, (*number as u32).wrapping_mul(24));
                put32(section, count);
                put32(section, count.wrapping_mul(8).wrapping_add(12));
                for (offset, line) in list {
                    put32(section, *offset);
                    put32(section, line.unsigned() | 0x8000_0000);
                }
            }
        }
        align4(section);
    }
}

impl Coff {
    pub(super) fn codeview_init(&mut self, cx: &mut Core) {
        let flags = MEM_READ | MEM_DISCARDABLE | CNT_INITIALIZED | align_flags(1);
        self.codeview = Some(CodeView {
            symbol_section: self.make_section(cx, b".debug$S", flags),
            type_section: self.make_section(cx, b".debug$T", flags),
            files: Vec::new(),
            by_name: HashMap::new(),
            symbols: Vec::new(),
        });
    }

    pub(super) fn codeview_line(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        let Some(number) = self.find(segment) else {
            return Ok(());
        };
        let (Some(section), Some(codeview)) = (self.sections.get(number), &mut self.codeview)
        else {
            return Ok(());
        };
        if section.flags & MEM_EXECUTE == 0 {
            return Ok(());
        }
        let count = codeview.files.len();
        let place = *codeview.by_name.entry(file).or_insert(count);
        if place == count {
            let name = cx.src.name(file).to_vec();
            let fullname = cx.host.canonical(&name);
            let sum = if let Some(contents) = cx.pp_input(&fullname)? {
                md5(&contents)
            } else {
                cx.nonfatal(bfmt!(
                    "unable to hash file ",
                    fullname,
                    ". Debug information may be unavailable."
                ))?;
                [0; 16]
            };
            codeview.files.push(SourceFile {
                fullname,
                sum,
                lines: HashMap::new(),
            });
        }
        if let Some(file) = codeview.files.get_mut(place) {
            let lines = file.lines.entry(number).or_default();
            lines.push((section.length, line));
        }
        Ok(())
    }

    pub(super) fn codeview_symbol(&mut self, symbol: &Symbol) {
        let name = &symbol.name;
        // Labels inside macros.
        if name.starts_with(b"..@") && at(name, 3).is_ascii_digit() {
            return;
        }
        let number = self.find(symbol.segment);
        let section = number.and_then(|number| self.sections.get(number));
        let (Some(section), Some(codeview)) = (section, &mut self.codeview) else {
            return;
        };
        // The linker of Microsoft does not accept relocations to this section.
        if section.name == b".pdata" {
            return;
        }
        let data = if symbol.kind == SymbolKind::Local {
            S_LDATA32
        } else {
            S_GDATA32
        };
        codeview.symbols.push(DebugSymbol {
            name: name.clone(),
            data: (section.flags & MEM_EXECUTE == 0).then_some(data),
            symtype: 0,
        });
    }

    pub(super) fn codeview_type(&mut self, kind: u32) {
        let symbol = self.codeview.as_mut();
        let Some(symbol) = symbol.and_then(|codeview| codeview.symbols.last_mut()) else {
            return;
        };
        if symbol.symtype != 0 {
            return;
        }
        symbol.symtype = match typeinfo::kind(kind) {
            typeinfo::BYTE => 0x20,
            typeinfo::WORD => 0x21,
            typeinfo::DWORD => 0x22,
            typeinfo::QWORD => 0x23,
            typeinfo::FLOAT => 0x40,
            typeinfo::TBYTE => 0x42,
            typeinfo::OWORD => 0x43,
            typeinfo::YWORD => 0x44,
            typeinfo::ZWORD => 0x45,
            _ => return,
        };
    }

    /// Fills the sections with debug information.
    pub(super) fn codeview_finish(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let Some(codeview) = self.codeview.take() else {
            return Ok(());
        };
        let outname = cx.cmd.outname.clone().unwrap_or_default();
        let mut outname = cx.host.canonical(&outname);
        outname.push(0);
        let machine = if self.is_win64() { 0xd0 } else { 6 };
        let mut numbers = HashMap::new();
        for (number, symbol) in (0u32..).zip(&self.symbols) {
            numbers.entry(symbol.name.as_slice()).or_insert(number);
        }
        let lengths: Vec<u32> = self.sections.iter().map(|section| section.length).collect();

        if let Some(section) = self.sections.get_mut(codeview.symbol_section) {
            put32(section, 4);
            if !codeview.files.is_empty() {
                put_files(section, &codeview.files);
                codeview.put_lines(section, &lengths);
            }

            let object_length = (outname.len() as u32).wrapping_add(6);
            let creator_length = (CREATOR.len() as u32).wrapping_add(22);
            let mut length = object_length.wrapping_add(creator_length).wrapping_add(4);
            for symbol in &codeview.symbols {
                let fixed = if symbol.data.is_some() { 15 } else { 12 };
                length = length
                    .wrapping_add(symbol.name.len() as u32)
                    .wrapping_add(fixed);
            }
            put32(section, SYMBOLS);
            put32(section, length);

            put16(section, object_length as u16);
            put16(section, S_OBJNAME);
            put32(section, 0);
            section.write(&outname);

            put16(section, creator_length as u16);
            put16(section, S_COMPILE2);
            put32(section, u32::from(b'N'));
            for number in [machine, 0, 0, 0, 3, 2, 0] {
                put16(section, number);
            }
            section.write(CREATOR);
            put16(section, 0);

            for symbol in &codeview.symbols {
                let Some(number) = numbers.get(symbol.name.as_slice()) else {
                    return Err(cx.panic(bfmt!(
                        "codeview: relocation for unregistered symbol: ",
                        symbol.name
                    )));
                };
                let length = symbol.name.len() as u16;
                if let Some(kind) = symbol.data {
                    put16(section, length.wrapping_add(13));
                    put16(section, kind);
                    put32(section, symbol.symtype);
                    put_place(section, RelocSymbol::Real(*number));
                } else {
                    put16(section, length.wrapping_add(10));
                    put16(section, S_LABEL32);
                    put_place(section, RelocSymbol::Real(*number));
                    section.write(&[0]);
                }
                section.write(&symbol.name);
                section.write(&[0]);
            }
            align4(section);
        }
        if let Some(section) = self.sections.get_mut(codeview.type_section) {
            put_types(section);
        }
        Ok(())
    }
}
