//! The `as86` format of the bin86 and dev86 tools.

use std::collections::HashMap;

use super::{Backend, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, upto};
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::path::set_extension;
use crate::session::Core;

const SECT_TEXT: u32 = 0;
const SECT_DATA: u32 = 3;
const SECT_BSS: u32 = 4;
/// The section of symbols from other modules.
const SECT_NONE: u32 = 15;

const SYM_ENTRY: u32 = 1 << 8;
const SYM_EXPORT: u32 = 1 << 7;
const SYM_IMPORT: u32 = 1 << 6;
const SYM_ABSOLUTE: u32 = 1 << 4;

const RELATIVE: u8 = 0x20;

/// A part of a section.
enum Piece {
    /// This many bytes from the data of the section.
    Raw(u32),
    Address {
        target: Target,
        offset: i32,
        bytes: u64,
        relative: bool,
    },
}

#[derive(Clone, Copy)]
enum Target {
    /// One of the `SECT_` values.
    Section(u32),
    Symbol(u32),
}

struct As86Symbol {
    strpos: usize,
    flags: u32,
    section: u32,
    value: i32,
}

#[derive(Default)]
struct Section {
    index: i32,
    data: Vec<u8>,
    /// The data and the addresses.
    len: u32,
    pieces: Vec<Piece>,
}

impl Section {
    fn add_raw(&mut self, cx: &mut Core, bytes: u32) {
        self.len = self.len.wrapping_add(bytes);
        if let Some(Piece::Raw(last)) = self.pieces.last_mut() {
            *last = last.wrapping_add(bytes);
            return;
        }
        cx.meter.keep(size_of::<Piece>());
        self.pieces.push(Piece::Raw(bytes));
    }

    fn write(&mut self, cx: &mut Core, bytes: &[u8]) -> Result<(), Halt> {
        cx.append(&mut self.data, bytes)?;
        self.add_raw(cx, bytes.len() as u32);
        Ok(())
    }
}

/// The number of a size in the file and the size itself.
fn size_code(value: u32) -> (u8, usize) {
    match value {
        0 => (0, 0),
        1..=0xff => (1, 1),
        0x100..=0xffff => (2, 2),
        _ => (3, 4),
    }
}

/// Writes a length as two or as four bytes.
fn put_length(out: &mut Vec<u8>, long: bool, length: u32) {
    let size = if long { 4 } else { 2 };
    out.extend_from_slice(upto(&length.to_le_bytes(), size));
}

#[derive(Default)]
pub(super) struct As86 {
    text: Section,
    data: Section,
    bss: i32,
    bss_len: u32,
    symbols: Vec<As86Symbol>,
    /// The symbols behind the segments of other modules.
    externals: HashMap<i32, u32>,
    strings: Vec<u8>,
    /// The size of addresses that the file has set last.
    address_size: Option<u64>,
}

impl As86 {
    fn add_string(&mut self, cx: &mut Core, text: &[u8]) -> Result<usize, Halt> {
        let place = self.strings.len();
        cx.append(&mut self.strings, text)?;
        cx.append(&mut self.strings, &[0])?;
        Ok(place)
    }

    fn find(&self, segment: i32) -> Option<u32> {
        if segment == self.text.index {
            Some(SECT_TEXT)
        } else if segment == self.data.index {
            Some(SECT_DATA)
        } else if segment == self.bss {
            Some(SECT_BSS)
        } else {
            None
        }
    }

    fn add_address(
        &mut self,
        cx: &mut Core,
        is_data: bool,
        data: &Legacy,
        relative: Option<i64>,
    ) -> Result<(), Halt> {
        if data.segment & 1 != 0 {
            return cx.nonfatal("as86 format does not support segment base references");
        }
        let offset = match relative {
            Some(distance) => {
                let start = data.address.wrapping_sub(distance);
                start.wrapping_add(data.size.cast_signed())
            }
            None => data.address,
        };
        let target = match self.find(data.segment) {
            Some(section) => Target::Section(section),
            None => {
                let symbol = self.externals.get(&data.segment).copied();
                Target::Symbol(symbol.unwrap_or(0))
            }
        };
        let section = self.target(is_data);
        section.len = section.len.wrapping_add(data.size as u32);
        section.pieces.push(Piece::Address {
            target,
            offset: offset as i32,
            bytes: data.size,
            relative: relative.is_some(),
        });
        cx.meter.keep(size_of::<Piece>());
        Ok(())
    }

    fn target(&mut self, is_data: bool) -> &mut Section {
        if is_data {
            &mut self.data
        } else {
            &mut self.text
        }
    }

    fn set_address_size(
        &mut self,
        cx: &mut Core,
        out: &mut Vec<u8>,
        size: u64,
    ) -> Result<(), Halt> {
        if self.address_size == Some(size) {
            return Ok(());
        }
        self.address_size = Some(size);
        out.push(match size {
            1 => 1,
            2 => 2,
            4 => 3,
            _ => return Err(cx.panic(format!("bizarre relocation size {size}"))),
        });
        Ok(())
    }

    fn write_section(
        &mut self,
        cx: &mut Core,
        out: &mut Vec<u8>,
        section: &Section,
        number: u32,
    ) -> Result<(), Halt> {
        out.push(0x20 | number as u8);
        let mut data = section.data.as_slice();
        for piece in &section.pieces {
            let (target, offset, bytes, relative) = match piece {
                Piece::Raw(length) => {
                    let (piece, rest) = data
                        .split_at_checked(*length as usize)
                        .unwrap_or((data, &[]));
                    data = rest;
                    if piece.is_empty() {
                        out.push(0x40);
                    }
                    for chunk in piece.chunks(64) {
                        cx.append(out, &[0x40 | (chunk.len() as u8 & 0x3f)])?;
                        cx.append(out, chunk)?;
                    }
                    continue;
                }
                Piece::Address {
                    target,
                    offset,
                    bytes,
                    relative,
                } => (*target, *offset, *bytes, *relative),
            };
            self.set_address_size(cx, out, bytes)?;
            let flag = if relative { RELATIVE } else { 0 };
            match target {
                Target::Section(section) => {
                    // The contents of `.bss` follow the data.
                    let (section, offset) = if section == SECT_BSS {
                        let start = self.data.len.cast_signed();
                        (SECT_DATA, offset.wrapping_add(start))
                    } else {
                        (section, offset)
                    };
                    let size = if bytes == 2 { 2 } else { 4 };
                    cx.append(out, &[0x80 | flag | section as u8])?;
                    cx.append(out, upto(&offset.to_le_bytes(), size))?;
                }
                Target::Symbol(symbol) => {
                    let (code, size) = size_code(offset.cast_unsigned());
                    let (long, width) = if symbol > 255 { (4, 2) } else { (0, 1) };
                    cx.append(out, &[0xc0 | flag | long | code])?;
                    cx.append(out, upto(&symbol.to_le_bytes(), width))?;
                    cx.append(out, upto(&offset.to_le_bytes(), size))?;
                }
            }
        }
        Ok(())
    }

    fn write(&mut self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        let data_len = self.data.len;
        let mut symbols = Vec::new();
        for symbol in &self.symbols {
            let (section, value) = if symbol.section == SECT_BSS {
                let start = data_len.cast_signed();
                (SECT_DATA, symbol.value.wrapping_add(start))
            } else {
                (symbol.section, symbol.value)
            };
            let (code, size) = size_code(value.cast_unsigned());
            let flags = symbol.flags | section | u32::from(code) << 14;
            cx.append(&mut symbols, &(symbol.strpos as u16).to_le_bytes())?;
            cx.append(&mut symbols, &(flags as u16).to_le_bytes())?;
            cx.append(&mut symbols, upto(&value.to_le_bytes(), size))?;
        }

        let long_text = self.text.len > 0xffff;
        // The size of the data is without `.bss` here.
        let long_data = data_len > 0xffff;
        let sizes = if long_text { 0x0300_0000 } else { 0x0200_0000 }
            | if long_data {
                0xc000_0000
            } else {
                0x8000_0000u32
            };
        let all_data = data_len.wrapping_add(self.bss_len);
        let mut lengths = Vec::new();
        put_length(&mut lengths, long_text, self.text.len);
        put_length(&mut lengths, long_data, all_data);
        let header = [symbols.len(), lengths.len(), self.strings.len()];
        let header = header.into_iter().fold(27, usize::wrapping_add);

        cx.append(out, &0x0001_86a3u32.to_le_bytes())?;
        out.push(0x2a);
        cx.append(out, &(header as u32).to_le_bytes())?;
        cx.append(out, &self.text.len.wrapping_add(all_data).to_le_bytes())?;
        cx.append(out, &(self.strings.len() as u16).to_le_bytes())?;
        cx.append(out, &[0; 2])?;
        cx.append(out, &0x5555_5555u32.to_le_bytes())?;
        cx.append(out, &sizes.to_le_bytes())?;
        cx.append(out, &lengths)?;
        cx.append(out, &(self.symbols.len() as u16).to_le_bytes())?;
        cx.append(out, &symbols)?;
        cx.append(out, &self.strings)?;

        let text = std::mem::take(&mut self.text);
        self.write_section(cx, out, &text, SECT_TEXT)?;
        let data = Section {
            pieces: std::mem::take(&mut self.data.pieces),
            data: std::mem::take(&mut self.data.data),
            ..Section::default()
        };
        self.write_section(cx, out, &data, SECT_DATA)?;
        let (code, size) = size_code(self.bss_len);
        if code != 0 {
            out.push(0x10 | code);
            cx.append(out, upto(&self.bss_len.to_le_bytes(), size))?;
        }
        cx.append(out, &[0])
    }
}

impl Backend for As86 {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.text.index = cx.seg_alloc();
        self.data.index = cx.seg_alloc();
        self.bss = cx.seg_alloc();
        let source = cx.cmd.inname.clone().unwrap_or_default();
        let name = set_extension(&source, "", cx.host.windows_paths());
        self.add_string(cx, &name)?;
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        if symbol.special.is_some() {
            cx.nonfatal("as86 format does not support any special symbol types")?;
        }
        let name = symbol.name.as_slice();
        let mut flags = 0;
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            if name != b"..start" {
                return cx.nonfatal(bfmt!("unrecognised special symbol `", name, "'"));
            }
            flags = SYM_ENTRY;
        }

        let strpos = self.add_string(cx, name)?;
        let number = self.symbols.len() as u32;
        let mut section = if symbol.segment == NO_SEG {
            flags |= SYM_ABSOLUTE;
            SECT_TEXT
        } else if let Some(section) = self.find(symbol.segment) {
            section
        } else {
            flags |= SYM_IMPORT;
            self.externals.insert(symbol.segment, number);
            SECT_NONE
        };
        if symbol.kind == SymbolKind::Common {
            section = SECT_DATA;
        }
        if symbol.kind != SymbolKind::Local && flags & SYM_IMPORT == 0 {
            flags |= SYM_EXPORT;
        }
        cx.meter
            .keep(size_of::<As86Symbol>().wrapping_add(size_of::<(i32, u32)>()));
        self.symbols.push(As86Symbol {
            strpos,
            flags,
            section,
            value: symbol.offset as i32,
        });
        Ok(())
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        if data.wrt != NO_SEG {
            cx.nonfatal("WRT not supported by as86 output format")?;
        }
        if data.segto == self.bss {
            if !matches!(data.kind, LegacyKind::Reserve) {
                cx.warn(
                    WARN_OTHER,
                    "attempt to initialize memory in the BSS section: ignored",
                )?;
            }
            self.bss_len = self.bss_len.wrapping_add(data.bss_size() as u32);
            return Ok(());
        }
        let is_data = data.segto == self.data.index;
        if !is_data && data.segto != self.text.index {
            cx.warn(
                WARN_OTHER,
                "attempt to assemble code in unknown section: defaulting to `.text'",
            )?;
        }

        match data.kind {
            LegacyKind::Reserve => {
                // An unknown section counts as data.
                let name = if data.segto == self.text.index {
                    "code"
                } else {
                    "data"
                };
                let msg = bfmt!(
                    "uninitialized space declared in ",
                    name,
                    " section: zeroing"
                );
                cx.warn(WARN_ZEROING, msg)?;
                let section = self.target(is_data);
                // The size has 32 bits here.
                let size = data.size as u32;
                cx.grow(&mut section.data, u64::from(size))?;
                section.add_raw(cx, size);
                Ok(())
            }
            LegacyKind::Raw(bytes) => self.target(is_data).write(cx, bytes),
            LegacyKind::Address { .. } if data.segment == NO_SEG => {
                let value = data.address.to_le_bytes();
                let bytes = upto(&value, data.size as usize);
                self.target(is_data).write(cx, bytes)
            }
            LegacyKind::Address { .. } => self.add_address(cx, is_data, data, None),
            LegacyKind::Relative { distance }
                if matches!(data.size, 2 | 4) && data.segment != NO_SEG =>
            {
                self.add_address(cx, is_data, data, Some(distance))
            }
            // The rest writes nothing and has no message.
            LegacyKind::Relative { .. } => Ok(()),
        }
    }

    fn section(&mut self, _cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        Ok(match name {
            None => {
                *bits = 16;
                self.text.index
            }
            Some(b".text") => self.text.index,
            Some(b".data") => self.data.index,
            Some(b".bss") => self.bss,
            Some(_) => NO_SEG,
        })
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut out = cx.take_out();
        let result = self.write(cx, &mut out);
        cx.out = Some(out);
        result
    }
}
