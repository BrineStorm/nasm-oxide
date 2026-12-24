//! The `aout` and `aoutb` formats.

use std::collections::{BTreeMap, HashMap};

use super::elf::{skip_blanks, word_end};
use super::{Backend, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, upto};
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::session::Core;

const REL_ABSOLUTE: u32 = 0;
const REL_RELATIVE: u32 = 1;
/// The format has no kind of its own for this.
const REL_GOTPC: u32 = 1;
const REL_GOTOFF: u32 = 0x10;
const REL_GOT: u32 = 0x10;
const REL_PLT: u32 = 0x21;
/// The relocation refers to a symbol instead of a section.
const REL_SYMBOL: u32 = 8;

const SECT_ABS: u32 = 2;
const SECT_TEXT: u32 = 4;
const SECT_DATA: u32 = 6;
const SECT_BSS: u32 = 8;
const SECT_MASK: u32 = 0xe;

/// Alone it is an external or a common symbol.
const SYM_GLOBAL: u32 = 1;
const SYM_DATA: u32 = 0x100;
const SYM_FUNCTION: u32 = 0x200;
/// The kind of the record with the size of the symbol before it.
const SYM_SIZE: u32 = 0xd;

const MAGIC_LINUX: u32 = 0x0064_0107;
const MAGIC_BSD: u32 = 0x0701_8600;
const FLAG_PIC: u32 = 0x40;

const NO_SEGMENT_BASE: &str = "a.out format does not support segment base references";
const NO_WRT: &str = "Linux a.out format does not support any use of WRT";
const NO_SUCH_WRT: &str = "a.out format does not support this use of WRT";
const NO_GLOBAL: &str = "unable to find a suitable global symbol for this reference";

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum AoutKind {
    Linux,
    Bsd,
}

struct Reloc {
    address: u32,
    symbol: RelocSymbol,
    kind: u32,
    bytes: u64,
}

#[derive(Clone, Copy)]
enum RelocSymbol {
    /// One of the `SECT_` values.
    Section(u32),
    Number(u32),
}

struct AoutSymbol {
    strpos: u32,
    kind: u32,
    value: i32,
    /// With a size the symbol takes two records.
    size: Option<i32>,
}

#[derive(Default)]
struct Section {
    index: i32,
    data: Vec<u8>,
    /// This is the only thing that `.bss` has.
    len: u32,
    relocs: Vec<Reloc>,
    /// The numbers of the global symbols by their offset, the last one wins.
    globals: BTreeMap<i32, u32>,
    /// The offset and the number of the first local symbol.
    first_local: Option<(i32, u32)>,
}

impl Section {
    fn write(&mut self, cx: &mut Core, bytes: &[u8]) -> Result<(), Halt> {
        cx.append(&mut self.data, bytes)?;
        self.len = self.len.wrapping_add(bytes.len() as u32);
        Ok(())
    }

    fn add_reloc(&mut self, symbol: RelocSymbol, kind: u32, bytes: u64) {
        self.relocs.push(Reloc {
            address: self.len,
            symbol,
            kind,
            bytes,
        });
    }

    /// Adds the lengths of the sections before the target to the values in the data, because
    /// addresses count from the start of `.text`.
    fn fix_relocs(&mut self, data_start: u32, bss_start: u32) {
        for reloc in &self.relocs {
            let start = match reloc.symbol {
                RelocSymbol::Section(SECT_DATA) => data_start,
                RelocSymbol::Section(SECT_BSS) => bss_start,
                _ => continue,
            };
            let mut rest = 0;
            let place = self.data.iter_mut().skip(reloc.address as usize);
            for (byte, add) in place.zip(start.to_le_bytes()).take(reloc.bytes as usize) {
                let sum = u16::from(*byte).wrapping_add(add.into()).wrapping_add(rest);
                *byte = sum as u8;
                rest = sum >> 8;
            }
        }
    }
}

/// The segments behind the special symbols.
#[derive(Default)]
struct Special {
    gotpc: i32,
    gotoff: i32,
    got: i32,
    plt: i32,
    sym: i32,
}

pub(super) struct Aout {
    kind: AoutKind,
    text: Section,
    data: Section,
    bss: Section,
    special: Special,
    is_pic: bool,
    symbols: Vec<AoutSymbol>,
    /// How many records the symbols take.
    records: u32,
    strings: Vec<u8>,
    /// The symbols behind the segments of other modules.
    externals: HashMap<i32, u32>,
    /// The symbols that wait for their size.
    forward: HashMap<Vec<u8>, Vec<usize>>,
}

impl Aout {
    pub(super) fn new(kind: AoutKind) -> Self {
        Self {
            kind,
            text: Section::default(),
            data: Section::default(),
            bss: Section::default(),
            special: Special::default(),
            is_pic: false,
            symbols: Vec::new(),
            records: 0,
            strings: Vec::new(),
            externals: HashMap::new(),
            forward: HashMap::new(),
        }
    }

    fn find(&mut self, segment: i32) -> Option<(u32, &mut Section)> {
        if segment == self.text.index {
            Some((SECT_TEXT, &mut self.text))
        } else if segment == self.data.index {
            Some((SECT_DATA, &mut self.data))
        } else if segment == self.bss.index {
            Some((SECT_BSS, &mut self.bss))
        } else {
            None
        }
    }

    /// The section for data. Only `.text` and `.data` have any.
    fn target(&mut self, is_data: bool) -> &mut Section {
        if is_data {
            &mut self.data
        } else {
            &mut self.text
        }
    }

    fn add_reloc(&mut self, is_data: bool, segment: i32, kind: u32, bytes: u64) {
        let (symbol, flag) = if segment == NO_SEG {
            (RelocSymbol::Section(SECT_ABS), 0)
        } else if let Some((section, _)) = self.find(segment) {
            (RelocSymbol::Section(section), 0)
        } else {
            let symbol = self.externals.get(&segment).copied();
            (RelocSymbol::Number(symbol.unwrap_or(0)), REL_SYMBOL)
        };
        self.target(is_data).add_reloc(symbol, kind | flag, bytes);
    }

    /// Adds a relocation to a global symbol instead of its section. Returns the offset from it.
    fn add_symbol_reloc(
        &mut self,
        cx: &mut Core,
        is_data: bool,
        data: &Legacy,
        kind: u32,
        exact: bool,
    ) -> Result<i32, Halt> {
        let offset = data.address as i32;
        let globals = self.find(data.segment).map(|(_, section)| &section.globals);
        let Some(globals) = globals.filter(|globals| !globals.is_empty()) else {
            if exact && offset != 0 {
                cx.nonfatal(NO_GLOBAL)?;
            } else {
                self.add_reloc(is_data, data.segment, kind, data.size);
            }
            return Ok(offset);
        };
        let found = globals.range(..=offset).next_back();
        let found = found.filter(|(start, _)| !exact || **start == offset);
        let Some((&start, &symbol)) = found else {
            cx.nonfatal(if exact {
                NO_GLOBAL
            } else {
                "unable to find a suitable nearest symbol below this reference"
            })?;
            return Ok(0);
        };
        let section = self.target(is_data);
        section.add_reloc(RelocSymbol::Number(symbol), kind | REL_SYMBOL, data.size);
        Ok(offset.wrapping_sub(start))
    }

    /// Adds a relocation to the first local symbol of a section. Returns the offset from it.
    fn add_gotoff_reloc(
        &mut self,
        cx: &mut Core,
        is_data: bool,
        data: &Legacy,
    ) -> Result<i32, Halt> {
        let local = self.find(data.segment);
        let Some((start, symbol)) = local.and_then(|(_, section)| section.first_local) else {
            cx.nonfatal("`..gotoff' relocations require a non-global symbol in the section")?;
            return Ok(0);
        };
        let section = self.target(is_data);
        section.add_reloc(RelocSymbol::Number(symbol), REL_GOTOFF, data.size);
        Ok((data.address as i32).wrapping_sub(start))
    }

    /// Adds the relocation for an address. Returns the value to write.
    fn address(&mut self, cx: &mut Core, is_data: bool, data: &Legacy) -> Result<i32, Halt> {
        let (segment, wrt, size) = (data.segment, data.wrt, data.size);
        let value = data.address as i32;
        if segment == NO_SEG {
            return Ok(value);
        }
        if segment & 1 != 0 {
            cx.nonfatal(NO_SEGMENT_BASE)?;
        } else if wrt == NO_SEG {
            self.add_reloc(is_data, segment, REL_ABSOLUTE, size);
        } else if self.kind == AoutKind::Linux {
            cx.nonfatal(NO_WRT)?;
        } else if wrt == self.special.gotpc {
            self.is_pic = true;
            self.add_reloc(is_data, segment, REL_GOTPC, size);
        } else if wrt == self.special.gotoff {
            self.is_pic = true;
            return self.add_gotoff_reloc(cx, is_data, data);
        } else if wrt == self.special.got {
            self.is_pic = true;
            return self.add_symbol_reloc(cx, is_data, data, REL_GOT, true);
        } else if wrt == self.special.sym {
            return self.add_symbol_reloc(cx, is_data, data, REL_ABSOLUTE, false);
        } else if wrt == self.special.plt {
            self.is_pic = true;
            cx.nonfatal("a.out format cannot produce non-PC-relative PLT references")?;
        } else {
            cx.nonfatal(NO_SUCH_WRT)?;
        }
        Ok(value)
    }

    /// Adds the relocation for a distance.
    fn relative(&mut self, cx: &mut Core, is_data: bool, data: &Legacy) -> Result<(), Halt> {
        let (segment, wrt, size) = (data.segment, data.wrt, data.size);
        let special = &self.special;
        if segment != NO_SEG && segment & 1 != 0 {
            cx.nonfatal(NO_SEGMENT_BASE)
        } else if wrt == NO_SEG {
            self.add_reloc(is_data, segment, REL_RELATIVE, size);
            Ok(())
        } else if self.kind == AoutKind::Linux {
            cx.nonfatal(NO_WRT)
        } else if wrt == special.plt {
            self.is_pic = true;
            self.add_reloc(is_data, segment, REL_PLT, size);
            Ok(())
        } else if [special.gotpc, special.gotoff, special.got].contains(&wrt) {
            cx.nonfatal("a.out format cannot produce PC-relative GOT references")
        } else {
            cx.nonfatal(NO_SUCH_WRT)
        }
    }

    /// Reads the kind and the size of a global symbol. The flag tells that the size depends on
    /// later labels.
    fn exported(&mut self, cx: &mut Core, text: &[u8]) -> Result<(u32, Option<i32>, bool), Halt> {
        let end = text.iter().position(|&c| c == b' ').unwrap_or(text.len());
        let word = upto(text, end);
        // The start of a word counts as the whole word.
        let is = |name: &[u8]| {
            let start = name.get(..word.len());
            start.is_some_and(|start| start.eq_ignore_ascii_case(word))
        };
        let mut kind = 0;
        if is(b"function") {
            kind = SYM_FUNCTION;
        } else if is(b"data") || is(b"object") {
            kind = SYM_DATA;
        } else {
            cx.nonfatal(bfmt!("unrecognised symbol type `", word, "'"))?;
        }
        if end == text.len() {
            return Ok((kind, None, false));
        }
        if self.kind == AoutKind::Linux {
            cx.nonfatal("Linux a.out does not support symbol size information")?;
            return Ok((kind, None, false));
        }
        let scan = std::mem::take(&mut cx.scan);
        let result = cx.symbol_size(self, skip_blanks(from(text, end)), false);
        cx.scan = scan;
        let (size, later) = result?;
        Ok((kind, Some(size.unwrap_or(0)), later))
    }

    /// Sets the size that was not known before.
    fn fix_size(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let Some(number) = self.forward.get_mut(&symbol.name).and_then(Vec::pop) else {
            return Ok(());
        };
        let special = symbol.special.as_deref().unwrap_or_default();
        let text = skip_blanks(from(special, word_end(special)));
        let (size, _) = cx.symbol_size(self, text, true)?;
        if let Some(symbol) = self.symbols.get_mut(number)
            && size.is_some()
        {
            symbol.size = size;
        }
        Ok(())
    }

    fn write(&self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        let data_start = self.text.len;
        let bss_start = data_start.wrapping_add(self.data.len);
        let relocs = |section: &Section| (section.relocs.len() as u32).wrapping_mul(8);
        let header = [
            match self.kind {
                AoutKind::Linux => MAGIC_LINUX,
                AoutKind::Bsd if self.is_pic => MAGIC_BSD | FLAG_PIC,
                AoutKind::Bsd => MAGIC_BSD,
            },
            self.text.len,
            self.data.len,
            self.bss.len,
            self.records.wrapping_mul(12),
            0,
            relocs(&self.text),
            relocs(&self.data),
        ];
        cx.append(out, header.map(u32::to_le_bytes).as_flattened())?;
        cx.append(out, &self.text.data)?;
        cx.append(out, &self.data.data)?;

        for reloc in self.text.relocs.iter().chain(&self.data.relocs) {
            let size = match reloc.bytes {
                1 => 0,
                2 => 0x0200_0000,
                _ => 0x0400_0000,
            };
            let (RelocSymbol::Section(symbol) | RelocSymbol::Number(symbol)) = reloc.symbol;
            let word = symbol | reloc.kind.wrapping_shl(24) | size;
            let record = [reloc.address, word].map(u32::to_le_bytes);
            cx.append(out, record.as_flattened())?;
        }

        for symbol in &self.symbols {
            let start = match symbol.kind & SECT_MASK {
                SECT_DATA => data_start,
                SECT_BSS => bss_start,
                _ => 0,
            };
            let value = symbol.value.cast_unsigned().wrapping_add(start);
            let record = [symbol.strpos, symbol.kind, value].map(u32::to_le_bytes);
            cx.append(out, record.as_flattened())?;
            if let Some(size) = symbol.size {
                let record = [symbol.strpos, SYM_SIZE, size.cast_unsigned()].map(u32::to_le_bytes);
                cx.append(out, record.as_flattened())?;
            }
        }

        let length = (self.strings.len() as u32).wrapping_add(4);
        cx.append(out, &length.to_le_bytes())?;
        cx.append(out, &self.strings)
    }
}

impl Backend for Aout {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.text.index = cx.seg_alloc();
        self.data.index = cx.seg_alloc();
        self.bss.index = cx.seg_alloc();
        if self.kind == AoutKind::Linux {
            return Ok(());
        }
        let mut label = |name: &str| {
            let segment = cx.seg_alloc().wrapping_add(1);
            cx.backend_label(self, name.as_bytes(), segment, 0)?;
            Ok(segment)
        };
        let special = Special {
            gotpc: label("..gotpc")?,
            gotoff: label("..gotoff")?,
            got: label("..got")?,
            plt: label("..plt")?,
            sym: label("..sym")?,
        };
        self.special = special;
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let name = symbol.name.as_slice();
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            return match name {
                b"..gotpc" | b"..gotoff" | b"..got" | b"..plt" | b"..sym" => Ok(()),
                _ => cx.nonfatal(bfmt!("unrecognised special symbol `", name, "'")),
            };
        }
        if symbol.kind == SymbolKind::Fixup {
            return self.fix_size(cx, symbol);
        }

        let strpos = (self.strings.len() as u32).wrapping_add(4);
        cx.append(&mut self.strings, name)?;
        self.strings.push(0);

        let is_global = symbol.kind != SymbolKind::Local;
        let number = self.records;
        let offset = symbol.offset as i32;
        let mut kind = if is_global { SYM_GLOBAL } else { 0 };
        let mut value = offset;
        if symbol.segment == NO_SEG {
            kind |= SECT_ABS;
        } else if let Some((section, found)) = self.find(symbol.segment) {
            kind |= section;
            if is_global {
                found.globals.insert(offset, number);
            } else if found.first_local.is_none() {
                found.first_local = Some((offset, number));
            }
        } else {
            kind = SYM_GLOBAL;
            self.externals.insert(symbol.segment, number);
            if symbol.kind != SymbolKind::Common {
                value = 0;
            }
        }

        let mut size = None;
        if let Some(special) = symbol.special.as_deref() {
            if is_global && kind != SYM_GLOBAL {
                let (flags, known, later) = self.exported(cx, special)?;
                kind |= flags;
                size = known;
                if later {
                    let number = self.symbols.len();
                    self.forward.entry(name.to_vec()).or_default().push(number);
                }
            } else {
                cx.nonfatal("no special symbol features supported here")?;
            }
        }
        self.records = number.wrapping_add(if size.is_some() { 2 } else { 1 });
        self.symbols.push(AoutSymbol {
            strpos,
            kind,
            value,
            size,
        });
        Ok(())
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let is_data = data.segto == self.data.index;
        if data.segto == self.bss.index {
            let mut size = data.size as u32;
            if !matches!(data.kind, LegacyKind::Reserve) {
                cx.warn(
                    WARN_OTHER,
                    "attempt to initialize memory in the BSS section: ignored",
                )?;
                // Signed addresses have a negative size here, so they make the
                // section shorter.
                if matches!(data.kind, LegacyKind::Address { signed: true }) {
                    size = size.wrapping_neg();
                }
            }
            self.bss.len = self.bss.len.wrapping_add(size);
            return Ok(());
        }
        if !is_data && data.segto != self.text.index {
            cx.warn(
                WARN_OTHER,
                "attempt to assemble code in unknown section: defaulting to `.text'",
            )?;
        }

        match data.kind {
            LegacyKind::Reserve => {
                let name = if is_data { "data" } else { "code" };
                let msg = bfmt!(
                    "uninitialized space declared in ",
                    name,
                    " section: zeroing"
                );
                cx.warn(WARN_ZEROING, msg)?;
                let section = self.target(is_data);
                cx.grow(&mut section.data, data.size)?;
                section.len = section.len.wrapping_add(data.size as u32);
                Ok(())
            }
            LegacyKind::Raw(bytes) => self.target(is_data).write(cx, bytes),
            LegacyKind::Address { .. } => {
                let value = self.address(cx, is_data, data)?.to_le_bytes();
                let bytes = upto(&value, data.size as usize);
                self.target(is_data).write(cx, bytes)
            }
            LegacyKind::Relative { distance } if matches!(data.size, 2 | 4) => {
                self.relative(cx, is_data, data)?;
                let section = self.target(is_data);
                let value = data.address.wrapping_sub(distance) as u32;
                let value = value.wrapping_sub(section.len).to_le_bytes();
                section.write(cx, upto(&value, data.size as usize))
            }
            // The rest writes nothing and has no message.
            LegacyKind::Relative { .. } => Ok(()),
        }
    }

    fn section(&mut self, _cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        Ok(match name {
            None => {
                *bits = 32;
                self.text.index
            }
            Some(b".text") => self.text.index,
            Some(b".data") => self.data.index,
            Some(b".bss") => self.bss.index,
            Some(_) => NO_SEG,
        })
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        for section in [&mut self.text, &mut self.data] {
            let pad = section.len.wrapping_neg() & 3;
            section.write(cx, upto(&[0x90; 4], pad as usize))?;
        }
        self.bss.len = self.bss.len.wrapping_add(3) & !3;
        let data_start = self.text.len;
        let bss_start = data_start.wrapping_add(self.data.len);
        self.text.fix_relocs(data_start, bss_start);
        self.data.fix_relocs(data_start, bss_start);

        let mut out = cx.take_out();
        let result = self.write(cx, &mut out);
        cx.out = Some(out);
        result
    }
}
