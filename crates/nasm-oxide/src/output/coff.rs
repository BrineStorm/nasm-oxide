//! The `coff`, `win32` and `win64` formats.

use std::collections::{HashMap, HashSet};

use super::{Backend, Dfmt, DirResult, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, atoi, bfmt, from, is_space, starts_with_nocase, upto};
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::srcfile::FileName;
use codeview::CodeView;

mod codeview;

const CNT_CODE: u32 = 0x20;
const CNT_INITIALIZED: u32 = 0x40;
const CNT_UNINITIALIZED: u32 = 0x80;
const LNK_INFO: u32 = 0x200;
const LNK_REMOVE: u32 = 0x800;
const LNK_COMDAT: u32 = 0x1000;
const ALIGN_MASK: u32 = 0x00f0_0000;
const NRELOC_OVFL: u32 = 0x0100_0000;
const MEM_EXECUTE: u32 = 0x2000_0000;
const MEM_READ: u32 = 0x4000_0000;
const MEM_WRITE: u32 = 0x8000_0000;

const PDATA_FLAGS: u32 = CNT_INITIALIZED | align_flags(4) | MEM_READ;
const XDATA_FLAGS: u32 = CNT_INITIALIZED | align_flags(8) | MEM_READ;
const INFO_FLAGS: u32 = align_flags(1) | LNK_INFO | LNK_REMOVE;

/// A section has a special mark for this many relocations and more.
const MAX_RELOCS: u32 = 0xffff;
const MAX_ALIGNMENT: u32 = 8192;
/// The kind of a section that belongs to another one.
const SELECT_ASSOCIATIVE: i8 = 5;
const PLACEHOLDER_NAME: &[u8] = b".tmpcmdt";
const EXPORT_SECTION: &[u8] = b".drectve";
const TYPE_FUNCTION: u16 = 0x20;

const REL_I386_DIR32: u16 = 6;
const REL_I386_REL32: u16 = 0x14;
const REL_AMD64_ADDR64: u16 = 1;
const REL_AMD64_ADDR32: u16 = 2;
const REL_AMD64_ADDR32NB: u16 = 3;
const REL_AMD64_REL32: u16 = 4;

const PANIC_TEXT: &str = "strange segment conditions in COFF driver";

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum CoffKind {
    Coff,
    Win32,
    Win64,
}

const fn align_flags(align: u32) -> u32 {
    align.trailing_zeros().wrapping_add(1) << 20
}

#[derive(Clone, Copy)]
enum RelocSymbol {
    Section(u32),
    Absolute,
    Real(u32),
}

struct Reloc {
    address: u32,
    symbol: RelocSymbol,
    kind: u16,
}

/// A place for the number of a symbol.
struct IndexFixup {
    symbol: u32,
    offset: usize,
    size: usize,
}

#[derive(Default)]
struct Section {
    /// Nothing for sections without data in the file.
    data: Option<Vec<u8>>,
    length: u32,
    index: i32,
    relocs: Vec<Reloc>,
    fixups: Vec<IndexFixup>,
    flags: u32,
    /// The alignment from the source as flags.
    align: u32,
    /// The least alignment from the `SECTALIGN` directive.
    sectalign: u32,
    name: Vec<u8>,
    /// The place of a long name in the strings.
    strpos: Option<u32>,
    last_seen: i64,
    comdat: Option<Vec<u8>>,
    selection: i8,
    /// Whether the symbol table has the name of the `comdat`.
    has_comdat_symbol: bool,
    associated: u32,
}

impl Section {
    fn write(&mut self, data: &[u8]) {
        if let Some(contents) = &mut self.data {
            contents.extend_from_slice(data);
        }
        self.length = self.length.wrapping_add(data.len() as u32);
    }

    /// The count for the file. It has one more for the special mark.
    fn reloc_count(&self) -> u32 {
        let extra = u32::from(self.flags & NRELOC_OVFL != 0);
        (self.relocs.len() as u32).wrapping_add(extra)
    }
}

struct CoffSymbol {
    name: Vec<u8>,
    strpos: Option<u32>,
    value: i32,
    /// The number from one, 0 for symbols from other files and -1 without a section.
    section: i32,
    is_global: bool,
    kind: u16,
}

/// The names from `EXPORT` directives.
#[derive(Default)]
struct Exports {
    names: Vec<Vec<u8>>,
    /// All names but the last one.
    seen: HashSet<Vec<u8>>,
    section: usize,
}

pub(super) struct Coff {
    kind: CoffKind,
    sections: Vec<Section>,
    /// The first section with the segment number.
    by_index: HashMap<i32, usize>,
    symbols: Vec<CoffSymbol>,
    strings: Vec<u8>,
    /// The number and the value of symbols from other files by segment.
    externals: HashMap<i32, (u32, i32)>,
    default_segment: i32,
    imagebase: i32,
    symtab: i32,
    exports: Exports,
    safeseh: Option<usize>,
    codeview: Option<CodeView>,
}

/// The first word, and the text from the next one on.
pub(super) fn next_word(text: &[u8]) -> (&[u8], &[u8]) {
    let end = text.iter().position(|&c| is_space(c));
    let end = end.unwrap_or(text.len());
    let rest = from(text, end);
    let start = rest.iter().position(|&c| !is_space(c));
    (upto(text, end), from(rest, start.unwrap_or(rest.len())))
}

/// The number at the start as `strtoul` reads it, and the text after it.
fn selection_number(text: &[u8]) -> (i8, &[u8]) {
    let sign = usize::from(matches!(at(text, 0), b'-' | b'+'));
    let digits = from(text, sign);
    let count = digits.iter().take_while(|c| c.is_ascii_digit()).count();
    if count == 0 {
        return (0, text);
    }
    let mut value = Some(0u64);
    for &digit in upto(digits, count) {
        let digit = u64::from(digit.wrapping_sub(b'0'));
        value = value.and_then(|value| value.checked_mul(10)?.checked_add(digit));
    }
    let value = match value {
        Some(value) if at(text, 0) == b'-' => value.wrapping_neg(),
        Some(value) => value,
        None => u64::MAX,
    };
    (value as i8, from(digits, count))
}

fn crc32(data: &[u8]) -> u32 {
    let mut table = [0u32; 256];
    for (value, entry) in (0u32..).zip(&mut table) {
        *entry = (0..8).fold(value, |crc, _| {
            (crc >> 1) ^ if crc & 1 != 0 { 0xedb8_8320 } else { 0 }
        });
    }
    data.iter().fold(0, |crc, &byte| {
        let entry = table.get(usize::from(crc as u8 ^ byte));
        (crc >> 8) ^ entry.copied().unwrap_or(0)
    })
}

/// The first eight bytes, with zeros after a shorter name.
fn short_name(name: &[u8]) -> [u8; 8] {
    let mut out = [0; 8];
    for (place, &byte) in out.iter_mut().zip(name) {
        *place = byte;
    }
    out
}

/// Writes a line of the symbol table.
fn put_symbol(
    out: &mut Vec<u8>,
    name: [u8; 8],
    value: i32,
    section: i32,
    kind: u16,
    class: u8,
    extra: u8,
) {
    out.extend_from_slice(&name);
    out.extend_from_slice(&value.to_le_bytes());
    out.extend_from_slice(&(section as u16).to_le_bytes());
    out.extend_from_slice(&kind.to_le_bytes());
    out.extend_from_slice(&[class, extra]);
}

impl Coff {
    pub(super) fn new(kind: CoffKind) -> Coff {
        Coff {
            kind,
            sections: Vec::new(),
            by_index: HashMap::new(),
            symbols: Vec::new(),
            strings: Vec::new(),
            externals: HashMap::new(),
            default_segment: NO_SEG,
            imagebase: NO_SEG,
            symtab: NO_SEG,
            exports: Exports::default(),
            safeseh: None,
            codeview: None,
        }
    }

    fn is_win(&self) -> bool {
        self.kind != CoffKind::Coff
    }

    fn is_win64(&self) -> bool {
        self.kind == CoffKind::Win64
    }

    /// Flags that only the Windows formats have.
    fn win(&self, flags: u32) -> u32 {
        if self.is_win() { flags } else { 0 }
    }

    fn text_flags(&self) -> u32 {
        CNT_CODE | self.win(align_flags(16) | MEM_EXECUTE | MEM_READ)
    }

    fn data_flags(&self) -> u32 {
        CNT_INITIALIZED | self.win(align_flags(4) | MEM_READ | MEM_WRITE)
    }

    fn rdata_flags(&self) -> u32 {
        CNT_INITIALIZED | self.win(align_flags(8) | MEM_READ)
    }

    fn bss_flags(&self) -> u32 {
        CNT_UNINITIALIZED | self.win(align_flags(4) | MEM_READ | MEM_WRITE)
    }

    fn default_flags(&self, name: &[u8]) -> u32 {
        match name {
            b".data" => self.data_flags(),
            b".rdata" => self.rdata_flags(),
            b".bss" => self.bss_flags(),
            b".pdata" if self.is_win64() => PDATA_FLAGS,
            b".xdata" if self.is_win64() => XDATA_FLAGS,
            _ => self.text_flags(),
        }
    }

    /// Adds a long name to the strings. Returns its place in the file.
    fn add_string(&mut self, name: &[u8]) -> u32 {
        let position = (self.strings.len() as u32).wrapping_add(4);
        self.strings.extend_from_slice(name);
        self.strings.push(0);
        position
    }

    /// The name of a section and its place in the strings.
    fn section_name(&mut self, name: &[u8]) -> (Vec<u8>, Option<u32>) {
        if name.len() <= 8 {
            (name.to_vec(), None)
        } else if self.is_win() {
            (name.to_vec(), Some(self.add_string(name)))
        } else {
            (upto(name, 8).to_vec(), None)
        }
    }

    fn make_section(&mut self, cx: &mut Core, name: &[u8], flags: u32) -> usize {
        let index = if name == b".text" {
            self.default_segment
        } else {
            cx.seg_alloc()
        };
        cx.meter.keep(name.len().saturating_mul(4));
        let (name, strpos) = self.section_name(name);
        let number = self.sections.len();
        self.by_index.entry(index).or_insert(number);
        self.sections.push(Section {
            data: (flags != self.bss_flags()).then(Vec::new),
            index,
            flags,
            name,
            strpos,
            ..Section::default()
        });
        number
    }

    fn find(&self, segment: i32) -> Option<usize> {
        self.by_index.get(&segment).copied()
    }

    /// Finds or creates a section from the text of a `SECTION` directive.
    fn declare(&mut self, cx: &mut Core, text: &[u8]) -> Result<i32, Halt> {
        let (mut name, mut rest) = next_word(text);
        if name.len() > 8 && !self.is_win() {
            cx.warn(
                WARN_OTHER,
                "COFF section names limited to 8 characters:  truncating",
            )?;
            name = upto(name, 8);
        }
        let mut flags = 0;
        let mut align = 0;
        let mut selection = 0;
        let mut comdat = None;
        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            match word.to_ascii_lowercase().as_slice() {
                b"code" | b"text" => flags = self.text_flags(),
                b"data" => flags = self.data_flags(),
                b"bss" => flags = self.bss_flags(),
                b"rdata" if self.is_win() => flags = self.rdata_flags(),
                b"info" if self.is_win() => flags = INFO_FLAGS,
                b"rdata" => {
                    flags = self.data_flags();
                    cx.nonfatal("standard COFF does not support read-only data sections")?;
                }
                b"info" => {
                    flags = self.data_flags();
                    cx.nonfatal("standard COFF does not support informational sections")?;
                }
                _ if starts_with_nocase(word, "align=") => {
                    let digits = from(word, 6);
                    let value = atoi(digits).unsigned();
                    if !digits.iter().all(u8::is_ascii_digit) {
                        cx.nonfatal("argument to `align' is not numeric")?;
                    } else if value == 0 {
                        align = 0;
                    } else if !value.is_power_of_two() {
                        cx.nonfatal("argument to `align' is not a power of two")?;
                    } else if value > MAX_ALIGNMENT {
                        let msg = bfmt!("maximum alignment in COFF is ", MAX_ALIGNMENT, " bytes");
                        cx.nonfatal(msg)?;
                    } else {
                        align = align_flags(value);
                    }
                }
                _ if starts_with_nocase(word, "comdat=") => {
                    let after;
                    (selection, after) = selection_number(from(word, 7));
                    if selection == 0 {
                        cx.nonfatal("invalid argument to `comdat'")?;
                    } else if at(after, 0) != b':' || after.len() < 2 {
                        cx.nonfatal("missing name in `comdat'")?;
                    } else {
                        comdat = Some(from(after, 1));
                    }
                }
                _ => {}
            }
        }

        let is_associative = selection == SELECT_ASSOCIATIVE;
        cx.meter.step(self.sections.len() >> 2);
        let mut found = None;
        for (number, section) in self.sections.iter().enumerate() {
            let same_comdat = section.comdat.as_deref() == comdat;
            let is_same = if section.name == name {
                let same_kind = (section.selection == SELECT_ASSOCIATIVE) == is_associative;
                same_comdat && (comdat.is_none() || same_kind)
            } else {
                // A placeholder that waits for this section.
                comdat.is_some() && same_comdat && section.selection == 0 && !is_associative
            };
            if is_same {
                found = Some((number, section.name != name));
                break;
            }
        }

        let pass = cx.pass_count();
        let number = if let Some((number, is_placeholder)) = found {
            if is_placeholder {
                if flags == 0 {
                    flags = self.default_flags(name);
                }
                cx.meter.keep(name.len().saturating_mul(4));
                let (name, strpos) = self.section_name(name);
                if let Some(section) = self.sections.get_mut(number) {
                    section.name = name;
                    section.strpos = strpos.or(section.strpos);
                    section.flags = flags | LNK_COMDAT;
                    section.selection = selection;
                }
            }
            if let Some(section) = self.sections.get_mut(number) {
                let is_again = section.last_seen == pass;
                if flags != 0 && comdat.is_some() {
                    flags |= LNK_COMDAT;
                }
                if flags != 0 && (flags ^ section.flags) & !ALIGN_MASK != 0 && is_again {
                    let msg = bfmt!(
                        "section attributes changed on redeclaration of section `",
                        name,
                        "'"
                    );
                    cx.warn(WARN_OTHER, msg)?;
                }
                section.align = section.align.max(align);
                if let Some(comdat) = comdat {
                    if section.selection != selection && is_again {
                        let msg = bfmt!(
                            "comdat selection changed on redeclaration of name `",
                            comdat,
                            "'"
                        );
                        cx.warn(WARN_OTHER, msg)?;
                    }
                }
            }
            number
        } else {
            if flags == 0 {
                flags = self.default_flags(name);
            }
            let mut associated = 0;
            if let Some(comdat) = comdat {
                flags |= LNK_COMDAT;
                cx.meter.keep(comdat.len().saturating_mul(5));
                if is_associative {
                    let mut sections = self.sections.iter();
                    let main = sections.position(|other| other.comdat.as_deref() == Some(comdat));
                    // The linker wants the main section before the ones that belong to it.
                    let main = main.unwrap_or_else(|| {
                        let main = self.make_section(cx, PLACEHOLDER_NAME, self.text_flags());
                        if let Some(section) = self.sections.get_mut(main) {
                            section.comdat = Some(comdat.to_vec());
                        }
                        main
                    });
                    associated = (main as u32).wrapping_add(1);
                }
            }
            let number = self.make_section(cx, name, flags);
            if let Some(section) = self.sections.get_mut(number) {
                section.align = align;
                if let Some(comdat) = comdat {
                    section.selection = selection;
                    section.associated = associated;
                    section.comdat = Some(comdat.to_vec());
                }
            }
            number
        };
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(NO_SEG);
        };
        section.last_seen = pass;
        Ok(section.index)
    }

    /// Adds the name of a `comdat` to the symbols if it is not there yet.
    fn define_comdat(&mut self, cx: &mut Core, number: usize, next: &[u8]) -> Result<(), Halt> {
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(());
        };
        let Some(name) = &section.comdat else {
            return Ok(());
        };
        if section.has_comdat_symbol {
            return Ok(());
        }
        section.has_comdat_symbol = true;
        if section.selection != SELECT_ASSOCIATIVE && name != next {
            let (name, segment) = (name.clone(), section.index);
            self.define(cx, &name, segment, 0, SymbolKind::Global, None)?;
        }
        Ok(())
    }

    fn define(
        &mut self,
        cx: &mut Core,
        name: &[u8],
        segment: i32,
        offset: i64,
        kind: SymbolKind,
        special: Option<&[u8]>,
    ) -> Result<(), Halt> {
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            if name != b"..imagebase" && name != b"..symtab" {
                cx.nonfatal(bfmt!("unrecognized special symbol `", name, "'"))?;
            }
            return Ok(());
        }
        if kind == SymbolKind::Fixup {
            return Ok(());
        }

        let mut section = 0;
        if segment == NO_SEG {
            section = -1;
        } else if let Some(number) = self.find(segment) {
            section = (number as i32).wrapping_add(1);
            // The symbol with the name of the `comdat` has to be the first one.
            self.define_comdat(cx, number, name)?;
        }

        let strpos = (name.len() > 8).then(|| self.add_string(name));
        let value = if section == 0 && kind != SymbolKind::Common {
            0
        } else {
            offset as i32
        };
        let mut symbol = CoffSymbol {
            name: name.to_vec(),
            strpos,
            value,
            section,
            is_global: kind != SymbolKind::Local || section == 0,
            kind: 0,
        };
        let mut rest = special.unwrap_or_default().trim_ascii_start();
        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            if word.eq_ignore_ascii_case(b"function") {
                symbol.kind = TYPE_FUNCTION;
            } else {
                cx.nonfatal(bfmt!(
                    "unrecognised symbol type `",
                    word,
                    "' on `",
                    name,
                    "'"
                ))?;
            }
        }

        if section == 0 {
            let number = self.symbols.len() as u32;
            self.externals.insert(segment, (number, value));
        }
        self.symbols.push(symbol);
        Ok(())
    }

    /// Adds a relocation. Returns what to add to the value in `coff`.
    fn add_reloc(&mut self, number: usize, segment: i32, kind: u16) -> i64 {
        let mut fix = 0;
        let symbol = if segment == NO_SEG {
            RelocSymbol::Absolute
        } else if let Some(section) = self.find(segment) {
            RelocSymbol::Section((section as u32).wrapping_mul(2))
        } else {
            let (symbol, value) = self.externals.get(&segment).copied().unwrap_or((0, 0));
            if !self.is_win() {
                // The place of a common variable is its size.
                fix = i64::from(value);
            }
            RelocSymbol::Real(symbol)
        };
        if let Some(section) = self.sections.get_mut(number) {
            section.relocs.push(Reloc {
                address: section.length,
                symbol,
                kind,
            });
        }
        fix
    }

    /// Finds the symbol for an address with `WRT ..symtab`.
    fn symbol_index(&self, cx: &mut Core, segment: i32, offset: i64) -> Result<u32, Halt> {
        let section = if segment == NO_SEG {
            None
        } else if let Some(number) = self.find(segment) {
            Some(number)
        } else {
            return Ok(self
                .externals
                .get(&segment)
                .map_or(0, |&(symbol, _)| symbol));
        };
        let wanted = section.map_or(-1, |number| (number as i32).wrapping_add(1));
        cx.meter.step(self.symbols.len() >> 2);
        let mut found = None;
        for (number, symbol) in (0u32..).zip(&self.symbols) {
            if symbol.section == wanted && symbol.value == offset as i32 {
                if symbol.kind != 0 {
                    return Ok(number);
                }
                found = found.or(Some(number));
            }
        }
        if found.is_none() {
            let section = section.and_then(|number| self.sections.get(number));
            let name = section.map_or(b"ABS".as_slice(), |section| &section.name);
            let prefix = if offset == 0 { "" } else { "0x" };
            let msg = format!("{prefix}{offset:x}");
            cx.nonfatal(bfmt!(
                "wrt ..symtab: Unable to find symbol for ",
                name,
                ":",
                msg.as_bytes()
            ))?;
        }
        Ok(found.unwrap_or(u32::MAX))
    }

    /// Returns the bytes for an address, or nothing after some errors.
    fn address(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        wrt: i32,
    ) -> Result<Option<[u8; 8]>, Halt> {
        let (segment, size) = (data.segment, data.size);
        let low = |value: i64| Some(u64::from(value as u32).to_le_bytes());
        if self.is_win64() {
            let is_image = wrt == self.imagebase;
            if size == 8 {
                if is_image {
                    cx.nonfatal("operand size mismatch: 'wrt ..imagebase' is a 32-bit operand")?;
                }
                self.add_reloc(number, segment, REL_AMD64_ADDR64);
                return Ok(Some(data.address.to_le_bytes()));
            }
            let kind = if is_image {
                REL_AMD64_ADDR32NB
            } else {
                REL_AMD64_ADDR32
            };
            self.add_reloc(number, segment, kind);
            return Ok(low(data.address));
        }
        if segment == NO_SEG {
            return Ok(low(data.address));
        }
        if size != 4 {
            cx.nonfatal("COFF format does not support non-32-bit relocations")?;
            return Ok(None);
        }
        let mut fix = 0;
        if segment & 1 != 0 {
            cx.nonfatal("COFF format does not support segment base references")?;
        } else {
            fix = self.add_reloc(number, segment, REL_I386_DIR32);
        }
        Ok(low(data.address.wrapping_add(fix)))
    }

    /// Returns the bytes for a distance of 32 bits, or nothing after some errors.
    fn relative(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        distance: i64,
    ) -> Result<Option<[u8; 4]>, Halt> {
        let segment = data.segment;
        if segment == data.segto && !self.is_win64() {
            return Err(cx.panic("intra-segment OUT_REL4ADR"));
        }
        if segment == NO_SEG && self.kind == CoffKind::Win32 {
            cx.nonfatal(
                "Win32 COFF does not correctly support relative references to absolute addresses",
            )?;
            return Ok(None);
        }
        let mut value = data.address.wrapping_sub(distance);
        if self.is_win() {
            value = value.wrapping_add(4);
        } else {
            let length = self.sections.get(number).map_or(0, |s| s.length);
            value = value.wrapping_sub(i64::from(length));
        }
        if segment != NO_SEG && segment & 1 != 0 {
            cx.nonfatal("COFF format does not support segment base references")?;
        } else {
            let kind = if self.is_win64() {
                REL_AMD64_REL32
            } else {
                REL_I386_REL32
            };
            value = value.wrapping_add(self.add_reloc(number, segment, kind));
        }
        Ok(Some((value as u32).to_le_bytes()))
    }

    fn export(&mut self, cx: &mut Core, name: &[u8]) {
        if self.exports.names.is_empty() {
            let mut sections = self.sections.iter();
            let section = sections.position(|section| section.name == EXPORT_SECTION);
            self.exports.section = match section {
                Some(section) => section,
                None => self.make_section(cx, EXPORT_SECTION, INFO_FLAGS),
            };
        } else if self.exports.seen.contains(name) {
            return;
        }
        if let Some(last) = self.exports.names.last() {
            self.exports.seen.insert(last.clone());
        }
        cx.meter
            .keep(name.len().saturating_mul(7).saturating_add(200));
        self.exports.names.push(name.to_vec());
    }

    /// Adds the symbol to the table of safe exception handlers.
    fn safe_handler(&mut self, cx: &mut Core, name: &[u8]) -> Result<DirResult, Halt> {
        // This also marks the symbol as used.
        let _ = cx.lookup_label(name);
        let number = match self.safeseh {
            Some(number) => number,
            None => {
                let mut sections = self.sections.iter();
                let number = sections.position(|section| section.name == b".sxdata");
                number.unwrap_or_else(|| self.make_section(cx, b".sxdata", LNK_INFO))
            }
        };
        self.safeseh = Some(number);
        if cx.pass != Pass::Final {
            return Ok(DirResult::Ok);
        }
        cx.meter.step(self.symbols.len() >> 2);
        let position = self.symbols.iter().position(|symbol| symbol.name == name);
        let first = self.first_symbol();
        let Some(position) = position else {
            cx.nonfatal("`safeseh' directive requires valid symbol")?;
            return Ok(DirResult::Error);
        };
        if let Some(symbol) = self.symbols.get_mut(position) {
            symbol.kind = TYPE_FUNCTION;
        }
        if let Some(section) = self.sections.get_mut(number) {
            section.write(&first.wrapping_add(position as u32).to_le_bytes());
        }
        Ok(DirResult::Ok)
    }

    /// The number of the first symbol from the source. There are two entries for the file, two
    /// for every section and one for absolute addresses before it.
    fn first_symbol(&self) -> u32 {
        (self.sections.len() as u32).wrapping_mul(2).wrapping_add(3)
    }

    fn put_section_header(section: &Section, position: &mut u32, out: &mut Vec<u8>) {
        if let Some(place) = section.strpos {
            // The first digit goes on after 9 with other characters.
            let place = place % 100_000_000;
            out.push(b'/');
            out.push(b'0'.wrapping_add((place / 1_000_000) as u8));
            out.extend_from_slice(format!("{:06}", place % 1_000_000).as_bytes());
        } else {
            out.extend_from_slice(&short_name(&section.name));
        }
        let count = section.reloc_count();
        let (mut data, mut relocs) = (0, 0);
        if section.data.is_some() {
            data = *position;
            relocs = data.wrapping_add(section.length);
            *position = relocs.wrapping_add(count.wrapping_mul(10));
        }
        for number in [0, 0, section.length, data, relocs, 0] {
            out.extend_from_slice(&number.to_le_bytes());
        }
        let count = if section.flags & NRELOC_OVFL != 0 {
            MAX_RELOCS
        } else {
            count
        };
        out.extend_from_slice(&count.to_le_bytes());
        out.extend_from_slice(&section.flags.to_le_bytes());
    }

    fn put_relocs(&self, section: &Section, out: &mut Vec<u8>) {
        if section.flags & NRELOC_OVFL != 0 {
            out.extend_from_slice(&section.reloc_count().to_le_bytes());
            out.extend_from_slice(&[0; 6]);
        }
        let first = self.first_symbol();
        for reloc in &section.relocs {
            let symbol = match reloc.symbol {
                RelocSymbol::Section(number) => number.wrapping_add(2),
                RelocSymbol::Absolute => first.wrapping_sub(1),
                RelocSymbol::Real(number) => number.wrapping_add(first),
            };
            out.extend_from_slice(&reloc.address.to_le_bytes());
            out.extend_from_slice(&symbol.to_le_bytes());
            out.extend_from_slice(&reloc.kind.to_le_bytes());
        }
    }

    fn put_symbols(&self, cx: &Core, out: &mut Vec<u8>) {
        put_symbol(out, short_name(b".file"), 0, -2, 0, 0x67, 1);
        let end = out.len().wrapping_add(18);
        if !cx.cmd.reproducible {
            out.extend_from_slice(upto(cx.cmd.inname.as_deref().unwrap_or_default(), 18));
        }
        out.resize(end, 0);

        for (number, section) in (1i32..).zip(&self.sections) {
            put_symbol(out, short_name(&section.name), 0, number, 0, 3, 1);
            let end = out.len().wrapping_add(18);
            out.extend_from_slice(&section.length.to_le_bytes());
            out.extend_from_slice(&(section.reloc_count() as u16).to_le_bytes());
            if section.flags & LNK_COMDAT != 0 {
                let checksum = section.data.as_deref().map_or(0, crc32);
                out.extend_from_slice(&[0; 2]);
                out.extend_from_slice(&checksum.to_le_bytes());
                out.extend_from_slice(&(section.associated as u16).to_le_bytes());
                out.push(section.selection.unsigned());
            }
            out.resize(end, 0);
        }

        put_symbol(out, *b".absolut", 0, -1, 0, 3, 0);
        for symbol in &self.symbols {
            let name = match symbol.strpos {
                Some(position) => (u64::from(position) << 32).to_le_bytes(),
                None => short_name(&symbol.name),
            };
            let class = if symbol.is_global { 2 } else { 3 };
            put_symbol(
                out,
                name,
                symbol.value,
                symbol.section,
                symbol.kind,
                class,
                0,
            );
        }
    }

    /// Finishes the sections before their sizes are counted.
    fn finish_sections(&mut self, cx: &mut Core) -> Result<(), Halt> {
        for number in 0..self.sections.len() {
            if let Some(section) = self.sections.get(number) {
                if section.selection != SELECT_ASSOCIATIVE {
                    self.define_comdat(cx, number, b"")?;
                }
            }
            if let Some(section) = self.sections.get(number) {
                if section.selection == 0 {
                    if let Some(comdat) = &section.comdat {
                        cx.nonfatal(bfmt!(
                            "`comdat' associate with symbol `",
                            comdat,
                            "` wasn't defined"
                        ))?;
                    }
                }
            }
        }

        let first = self.first_symbol();
        let is_win = self.is_win();
        for section in &mut self.sections {
            let mut align = section.align;
            if align == 0 {
                align = section.flags & ALIGN_MASK;
            }
            section.flags = section.flags & !ALIGN_MASK | align.max(section.sectalign);
            let Some(data) = &mut section.data else {
                continue;
            };
            let count = section.relocs.len() as u32;
            if count >= MAX_RELOCS {
                if !is_win {
                    return Err(cx.fatal(bfmt!(
                        "Too many relocations (",
                        count,
                        ") for section `",
                        section.name,
                        "'"
                    )));
                }
                section.flags |= NRELOC_OVFL;
            }
            for fixup in &section.fixups {
                let number = fixup.symbol.wrapping_add(first).to_le_bytes();
                let end = fixup.offset.wrapping_add(fixup.size.min(4));
                if let Some(place) = data.get_mut(fixup.offset..end) {
                    place.copy_from_slice(upto(&number, fixup.size));
                }
            }
        }
        Ok(())
    }

    fn write(&mut self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        self.codeview_finish(cx)?;
        if let Some(section) = self.sections.get_mut(self.exports.section) {
            for name in &self.exports.names {
                section.write(&bfmt!("-export:", name, " "));
            }
        }
        if self.kind == CoffKind::Win32 {
            // This tells the linker that the file may have safe exception handlers.
            let name = b"@feat.00";
            if !self.symbols.iter().any(|symbol| symbol.name == name) {
                self.define(cx, name, NO_SEG, 1, SymbolKind::Local, None)?;
            }
        }
        self.finish_sections(cx)?;

        let count = self.sections.len() as u32;
        let mut position = count.wrapping_mul(0x28).wrapping_add(0x14);
        let mut headers = Vec::new();
        for section in &self.sections {
            Coff::put_section_header(section, &mut position, &mut headers);
        }
        let machine: u16 = if self.is_win64() { 0x8664 } else { 0x014c };
        let time = if cx.cmd.reproducible {
            0
        } else {
            cx.start_time
        };
        let symbols = (self.symbols.len() as u32).wrapping_add(self.first_symbol());
        let flags: u32 = if self.is_win() { 0 } else { 0x0104_0000 };
        let mut header = machine.to_le_bytes().to_vec();
        header.extend_from_slice(&(count as u16).to_le_bytes());
        for number in [time as u32, position, symbols, flags] {
            header.extend_from_slice(&number.to_le_bytes());
        }
        cx.append(out, &header)?;
        cx.append(out, &headers)?;

        for section in &self.sections {
            if let Some(data) = &section.data {
                cx.append(out, data)?;
                self.put_relocs(section, out);
            }
        }
        self.put_symbols(cx, out);
        let size = (self.strings.len() as u32).wrapping_add(4);
        out.extend_from_slice(&size.to_le_bytes());
        cx.append(out, &self.strings)
    }
}

impl Backend for Coff {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.default_segment = cx.seg_alloc();
        let symtab = cx.seg_alloc().wrapping_add(1);
        self.symtab = symtab;
        cx.backend_label(self, b"..symtab", symtab, 0)?;
        if self.is_win64() {
            let imagebase = cx.seg_alloc().wrapping_add(1);
            self.imagebase = imagebase;
            cx.backend_label(self, b"..imagebase", imagebase, 0)?;
        }
        Ok(())
    }

    fn debug_init(&mut self, cx: &mut Core, _dfmt: &Dfmt) -> Result<(), Halt> {
        self.codeview_init(cx);
        Ok(())
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        self.codeview_line(cx, file, line, segment)
    }

    fn debug_deflabel(&mut self, _cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        self.codeview_symbol(symbol);
        Ok(())
    }

    fn debug_typevalue(&mut self, _cx: &mut Core, kind: u32) {
        self.codeview_type(kind);
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        self.define(
            cx,
            &symbol.name,
            symbol.segment,
            symbol.offset,
            symbol.kind,
            symbol.special.as_deref(),
        )
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let mut wrt = data.wrt;
        if wrt != NO_SEG && wrt != self.symtab && !self.is_win64() {
            wrt = NO_SEG;
            cx.nonfatal("WRT not supported by COFF output formats")?;
        }
        let number = match self.find(data.segto) {
            Some(number) => number,
            None => {
                if self.declare(cx, b".text")? != data.segto {
                    return Err(cx.panic(PANIC_TEXT));
                }
                self.sections.len().wrapping_sub(1)
            }
        };
        let imagebase = self.imagebase;
        let is_win64 = self.is_win64();
        let Some(section) = self.sections.get_mut(number) else {
            return Err(cx.panic(PANIC_TEXT));
        };
        if is_win64 && wrt == NO_SEG && matches!(section.name.as_slice(), b".pdata" | b".xdata") {
            wrt = imagebase;
        }

        let size = data.size as u32;
        let Some(contents) = &mut section.data else {
            section.length = section.length.wrapping_add(data.bss_size() as u32);
            if !matches!(data.kind, LegacyKind::Reserve) {
                let msg = bfmt!(
                    "attempt to initialize memory in BSS section `",
                    section.name,
                    "': ignored"
                );
                cx.warn(WARN_OTHER, msg)?;
            }
            return Ok(());
        };
        match data.kind {
            LegacyKind::Reserve => {
                let msg = bfmt!(
                    "uninitialised space declared in non-BSS section `",
                    section.name,
                    "': zeroing"
                );
                cx.warn(WARN_ZEROING, msg)?;
                // The size has 32 bits here.
                cx.grow(contents, u64::from(size))?;
                section.length = section.length.wrapping_add(size);
            }
            LegacyKind::Raw(bytes) => {
                cx.append(contents, bytes)?;
                section.length = section.length.wrapping_add(size);
            }
            LegacyKind::Address { .. } if wrt == self.symtab => {
                let offset = contents.len();
                let symbol = self.symbol_index(cx, data.segment, data.address)?;
                let size = data.size as usize;
                if let Some(section) = self.sections.get_mut(number) {
                    section.fixups.push(IndexFixup {
                        symbol,
                        offset,
                        size,
                    });
                    section.write(upto(&[0; 8], size));
                }
                let action = match size {
                    0..4 => "truncating",
                    4 => return Ok(()),
                    _ => "zero extending",
                };
                let bits = size.wrapping_mul(8);
                let msg = bfmt!(action, " 'wrt ..symtab' (32-bit) to ", bits, "-bit");
                cx.warn(WARN_OTHER, msg)?;
            }
            LegacyKind::Address { .. } => {
                let bytes = self.address(cx, number, data, wrt)?;
                if let Some(section) = self.sections.get_mut(number) {
                    if let Some(bytes) = bytes {
                        section.write(upto(&bytes, data.size as usize));
                    }
                }
            }
            LegacyKind::Relative { distance } => match data.size {
                2 => cx.nonfatal("COFF format does not support 16-bit relocations")?,
                4 => {
                    let bytes = self.relative(cx, number, data, distance)?;
                    if let Some(section) = self.sections.get_mut(number) {
                        section.write(bytes.as_ref().map_or(&[], |bytes| bytes.as_slice()));
                    }
                }
                // The rest writes nothing and has no message.
                _ => {}
            },
        }
        Ok(())
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        if let Some(text) = name {
            return self.declare(cx, text);
        }
        *bits = cx.cmd.ofmt.maxbits;
        Ok(self.default_segment)
    }

    fn sectalign(&mut self, _cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        let number = self.find(segment);
        let section = number.and_then(|number| self.sections.get_mut(number));
        if let Some(section) = section.filter(|_| align.is_power_of_two()) {
            let flags = align_flags(align.min(MAX_ALIGNMENT));
            section.sectalign = section.sectalign.max(flags);
        }
        Ok(())
    }

    fn is_code(&self, segment: i32) -> bool {
        let section = self.find(segment);
        let section = section.and_then(|number| self.sections.get(number));
        section.is_some_and(|section| section.flags & MEM_EXECUTE != 0)
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        match directive {
            Directive::D_EXPORT => {
                let Some(value) = value.filter(|_| cx.pass == Pass::First) else {
                    return Ok(DirResult::Ok);
                };
                let (name, rest) = next_word(value);
                if name.is_empty() {
                    cx.nonfatal("`export' directive requires export name")?;
                    return Ok(DirResult::Error);
                }
                if !rest.is_empty() {
                    cx.nonfatal(bfmt!("unrecognized export qualifier `", rest, "'"))?;
                    return Ok(DirResult::Error);
                }
                self.export(cx, name);
                Ok(DirResult::Ok)
            }
            Directive::D_SAFESEH if self.kind == CoffKind::Win32 => match value {
                Some(value) => self.safe_handler(cx, value),
                None => Ok(DirResult::Ok),
            },
            _ => Ok(DirResult::Unknown),
        }
    }

    fn pragma_names(&self) -> &'static [&'static str] {
        if self.is_win() {
            &["win", "coff"]
        } else {
            &["coff"]
        }
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut out = cx.take_out();
        let result = self.write(cx, &mut out);
        cx.out = Some(out);
        result
    }
}
