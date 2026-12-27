//! The `ieee` format, which is IEEE-695 for the linker of LADsoft.

use std::collections::HashMap;

use super::coff::next_word;
use super::{Backend, Dfmt, DirResult, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, starts_with_nocase, upto};
use crate::error::Halt;
use crate::exprlib::{NO_SEG, SEG_ABS};
use crate::generated::directives::Directive;
use crate::generated::warnings::WARN_OTHER;
use crate::session::{Core, date_and_time};
use crate::sign::Sign;
use crate::srcfile::FileName;
use debug::Ladsoft;

mod debug;
mod write;

/// The original keeps the data in blocks of this size.
const BLOCK: usize = 1024;
/// The original keeps the numbers of externals in blocks of this size.
const EXTERNAL_BLOCK: i32 = 512;

/// The segment for code before the first `SEGMENT` directive.
const DEFAULT_SEGMENT: &[u8] = b"__NASMDEFSEG";
const NO_BLOCK: &str = "relocation at the start of a block of data in IEEE driver";
const NO_SOURCE: &str = "unrecognised segment value in ieee_write_fixup";

#[derive(Clone, Copy)]
enum Combine {
    Private,
    Public,
    Common,
}

struct Public {
    name: Vec<u8>,
    offset: u32,
    /// The paragraph of a symbol without a segment.
    frame: u32,
    /// For debug information.
    kind: u32,
}

#[derive(Clone, Copy)]
enum FixupKind {
    /// The number of a segment.
    Segment(i32),
    Offset(i32),
    Relative(i32),
    /// The segment and what it is relative to.
    Wrt(i32, Frame),
    External(i32),
    ExternalRelative(i32),
    ExternalSegment(i32),
    ExternalWrt(i32, i32),
}

#[derive(Clone, Copy)]
enum Frame {
    Segment(i32),
    Absolute(i32),
}

struct Fixup {
    kind: FixupKind,
    offset: i32,
    addend: i32,
    size: i16,
}

struct Segment {
    name: Vec<u8>,
    index: i32,
    position: i32,
    /// The alignment, or [`SEG_ABS`] and the address of an absolute segment.
    align: i32,
    use32: bool,
    combine: Combine,
    last_seen: Option<i64>,
    /// Whole blocks. A relocation takes room without data, so the blocks may end earlier than
    /// the segment.
    data: Vec<u8>,
    /// Whether some data went before the last block, so the file cannot have it.
    has_lost_data: bool,
    fixups: Vec<Fixup>,
    publics: Vec<Public>,
    locals: Vec<Public>,
}

/// The label that gets the next type.
#[derive(Clone, Copy)]
enum LastLabel {
    Public(usize, usize),
    Local(usize, usize),
}

pub(super) struct Ieee {
    segments: Vec<Segment>,
    segment_by_index: HashMap<i32, usize>,
    segment_by_name: HashMap<Vec<u8>, usize>,
    /// The segment for line numbers does not count.
    any_segments: bool,
    /// The segment whose label is being defined.
    naming: Option<usize>,
    /// The symbols without a segment.
    publics: Vec<Public>,
    externals: Vec<Vec<u8>>,
    /// The numbers of the externals by half of their segment numbers.
    external_by_index: HashMap<i32, i32>,
    external_blocks: i32,
    entry: (i32, u32),
    uppercase: bool,
    last_label: Option<LastLabel>,
    ladsoft: Option<Ladsoft>,
}

/// The number in the file, which starts from one.
fn number_of(position: usize) -> i32 {
    (position as i32).wrapping_add(1)
}

/// The block with the number of an external.
fn external_block(index: i32) -> i32 {
    index.wrapping_sub(1).max(0) / EXTERNAL_BLOCK
}

impl Segment {
    /// Adds data. Only the first byte of a block creates the block.
    fn write(&mut self, cx: &mut Core, mut bytes: &[u8]) -> Result<(), Halt> {
        while !bytes.is_empty() {
            let before = self.room_before(bytes.len());
            if before != 0 {
                self.has_lost_data |= upto(bytes, before).iter().any(|&byte| byte != 0);
                self.position = self.position.wrapping_add(before as i32);
                bytes = from(bytes, before);
                continue;
            }
            let (place, room) = self.next_place(cx)?;
            let count = room.min(bytes.len());
            if let Some(target) = self.data.get_mut(place..place.wrapping_add(count)) {
                target.copy_from_slice(upto(bytes, count));
            }
            self.position = self.position.wrapping_add(count as i32);
            bytes = from(bytes, count);
        }
        Ok(())
    }

    fn write_zeros(&mut self, cx: &mut Core, mut size: u64) -> Result<(), Halt> {
        while size != 0 {
            let before = self.room_before(usize::try_from(size).unwrap_or(usize::MAX));
            if before != 0 {
                self.position = self.position.wrapping_add(before as i32);
                size = size.wrapping_sub(before as u64);
                continue;
            }
            let (place, room) = self.next_place(cx)?;
            let count = usize::try_from(size).map_or(room, |size| size.min(room));
            if let Some(target) = self.data.get_mut(place..place.wrapping_add(count)) {
                target.fill(0);
            }
            self.position = self.position.wrapping_add(count as i32);
            size = size.wrapping_sub(count as u64);
        }
        Ok(())
    }

    /// How many of the next bytes go before the last block. A relocation can move the position
    /// there. A new block starts at position zero, and the file never needs the bytes before it.
    fn room_before(&self, len: usize) -> usize {
        if self.data.is_empty() || self.position >= 0 {
            return 0;
        }
        len.min(self.position.unsigned_abs() as usize)
    }

    /// Where the next byte goes, and how many bytes fit there.
    fn next_place(&mut self, cx: &mut Core) -> Result<(usize, usize), Halt> {
        let Ok(position) = usize::try_from(self.position) else {
            return Err(cx.panic(NO_BLOCK));
        };
        let offset = position % BLOCK;
        if offset == 0 {
            cx.grow(&mut self.data, BLOCK as u64)?;
            self.has_lost_data = false;
        }
        let Some(block) = self.data.len().checked_sub(BLOCK) else {
            return Err(cx.panic(NO_BLOCK));
        };
        Ok((block.wrapping_add(offset), BLOCK.wrapping_sub(offset)))
    }

    /// The place of a relocation is counted here and again when its data comes.
    fn add_fixup(&mut self, cx: &mut Core, kind: FixupKind, size: i16, addend: i32) {
        cx.meter.keep(size_of::<Fixup>());
        self.fixups.push(Fixup {
            kind,
            offset: self.position,
            addend,
            size,
        });
        self.position = self.position.wrapping_add(size.into());
    }
}

impl Ieee {
    pub(super) fn new() -> Ieee {
        Ieee {
            segments: Vec::new(),
            segment_by_index: HashMap::new(),
            segment_by_name: HashMap::new(),
            any_segments: false,
            naming: None,
            publics: Vec::new(),
            externals: Vec::new(),
            external_by_index: HashMap::new(),
            external_blocks: 0,
            entry: (NO_SEG, 0),
            uppercase: false,
            last_label: None,
            ladsoft: None,
        }
    }

    /// The number of a segment in the file.
    fn segment_number(&self, index: i32) -> Option<i32> {
        self.segment_by_index.get(&index).copied().map(number_of)
    }

    fn add_external(&mut self, name: &[u8], segment: i32) {
        self.externals.push(name.to_vec());
        let index = segment / 2;
        let blocks = external_block(index).wrapping_add(1);
        self.external_blocks = self.external_blocks.max(blocks);
        let number = self.externals.len() as i32;
        self.external_by_index.insert(index, number);
    }

    /// The number of an external. It is zero for a segment that is close to an external one.
    fn external_number(&self, segment: i32) -> Option<i32> {
        let index = segment / 2;
        let number = self.external_by_index.get(&index).copied();
        (external_block(index) < self.external_blocks).then(|| number.unwrap_or(0))
    }

    /// Finds or creates a segment from the text of a `SEGMENT` directive.
    fn declare_segment(&mut self, cx: &mut Core, text: &[u8], bits: &mut u8) -> Result<i32, Halt> {
        let dots = text.iter().take_while(|&&c| c == b'.').count();
        let (name, mut rest) = next_word(from(text, dots));
        let pass = Some(cx.pass_count());
        if let Some(&number) = self.segment_by_name.get(name) {
            if let Some(segment) = self.segments.get_mut(number) {
                if !rest.is_empty() && segment.last_seen == pass {
                    cx.warn(
                        WARN_OTHER,
                        "segment attributes specified on redeclaration of segment: ignoring",
                    )?;
                }
                segment.last_seen = pass;
                *bits = if segment.use32 { 32 } else { 16 };
                return Ok(segment.index);
            }
        }

        let mut align = 1;
        let mut use32 = *bits == 32;
        let mut combine = Combine::Public;
        let number = self.segments.len();
        let index = cx.seg_alloc();
        cx.meter.keep(text.len().saturating_mul(2));
        self.any_segments = true;
        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            match word.to_ascii_lowercase().as_slice() {
                b"private" => combine = Combine::Private,
                b"public" => combine = Combine::Public,
                b"common" => combine = Combine::Common,
                b"use16" => use32 = false,
                b"use32" => use32 = true,
                _ if starts_with_nocase(word, "align=") => {
                    align = if let Some(value) = cx.readnum(from(word, 6))? {
                        value as i32
                    } else {
                        cx.nonfatal("segment alignment should be numeric")?;
                        1
                    };
                    if align == 0 {
                        align = 1;
                    }
                    if !matches!(align, 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256) {
                        cx.nonfatal(bfmt!("invalid alignment value ", align))?;
                        align = 1;
                    }
                }
                _ if starts_with_nocase(word, "absolute=") => {
                    let value = cx.readnum(from(word, 9))?;
                    align = SEG_ABS.wrapping_add(value.unwrap_or(0) as i32);
                    if value.is_none() {
                        cx.nonfatal("argument to `absolute' segment attribute should be numeric")?;
                    }
                }
                _ => {}
            }
        }

        cx.meter.keep(text.len().wrapping_mul(2));
        self.segment_by_index.insert(index, number);
        self.segments.push(Segment {
            name: name.to_vec(),
            index,
            position: 0,
            align,
            use32,
            combine,
            last_seen: None,
            data: Vec::new(),
            has_lost_data: false,
            fixups: Vec::new(),
            publics: Vec::new(),
            locals: Vec::new(),
        });
        let (base, offset) = if align >= SEG_ABS {
            (NO_SEG, align.wrapping_sub(SEG_ABS))
        } else {
            (index.wrapping_add(1), 0)
        };
        self.naming = Some(number);
        let result = cx.define_label(self, name, base, offset.into(), false);
        self.naming = None;
        result?;
        if let Some(segment) = self.segments.get(number) {
            self.segment_by_name
                .entry(segment.name.clone())
                .or_insert(number);
        }
        *bits = if use32 { 32 } else { 16 };
        cx.check_budget()?;
        Ok(index)
    }

    /// Creates the default segment if there is none, and finds the position of a segment.
    fn target(&mut self, cx: &mut Core, segment: i32, missing: &str) -> Result<usize, Halt> {
        if !self.any_segments && self.declare_segment(cx, DEFAULT_SEGMENT, &mut 0)? != segment {
            return Err(cx.panic("strange segment conditions in IEEE driver"));
        }
        match self.segment_by_index.get(&segment) {
            Some(&number) => Ok(number),
            None => Err(cx.panic(missing)),
        }
    }

    /// The relocation of a value with `WRT`.
    fn wrt_fixup(
        &self,
        cx: &mut Core,
        segment: i32,
        wrt: i32,
        is_relative: bool,
    ) -> Result<Option<FixupKind>, Halt> {
        if wrt >= SEG_ABS {
            // An absolute frame has no segment, so its number is zero.
            let frame = Frame::Absolute(wrt.wrapping_sub(SEG_ABS));
            return Ok(Some(FixupKind::Wrt(0, frame)));
        }
        if wrt & 1 == 0 || is_relative {
            cx.nonfatal("target of WRT must be a section")?;
            return Ok(None);
        }
        let Some(frame) = self.segment_number(wrt.wrapping_sub(1)) else {
            return Err(cx.panic("unrecognised WRT value in ieee_write_fixup"));
        };
        if let Some(number) = self.segment_number(segment) {
            return Ok(Some(FixupKind::Wrt(number, Frame::Segment(frame))));
        }
        if let Some(number) = self.external_number(segment) {
            return Ok(Some(FixupKind::ExternalWrt(number, frame)));
        }
        cx.nonfatal("source of WRT must be an offset")?;
        Ok(None)
    }

    fn plain_fixup(
        &self,
        cx: &mut Core,
        segment: i32,
        is_relative: bool,
    ) -> Result<FixupKind, Halt> {
        if segment >= SEG_ABS {
            // The number comes from the inverted bits.
            let number = !segment.wrapping_sub(SEG_ABS) & i32::MAX;
            return Ok(FixupKind::Segment(number));
        }
        let is_base = segment & 1 != 0;
        let own = if is_base {
            segment.wrapping_sub(1)
        } else {
            segment
        };
        if let Some(number) = self.segment_number(own) {
            return Ok(match (is_base, is_relative) {
                (true, _) => FixupKind::Segment(number),
                (false, true) => FixupKind::Relative(number),
                (false, false) => FixupKind::Offset(number),
            });
        }
        let Some(number) = self.external_number(segment) else {
            return Err(cx.panic(NO_SOURCE));
        };
        match (is_base, is_relative) {
            (true, true) => Err(cx.panic("Segment of a rel not supported in ieee_write_fixup")),
            (true, false) => Ok(FixupKind::ExternalSegment(number)),
            (false, true) => Ok(FixupKind::ExternalRelative(number)),
            (false, false) => Ok(FixupKind::External(number)),
        }
    }

    fn add_label(&mut self, number: usize, symbol: &Symbol, is_public: bool) {
        let Some(segment) = self.segments.get_mut(number) else {
            return;
        };
        let label = Public {
            name: symbol.name.clone(),
            offset: symbol.offset as u32,
            frame: 0,
            kind: 0,
        };
        self.last_label = Some(if is_public {
            segment.publics.push(label);
            LastLabel::Public(number, segment.publics.len().wrapping_sub(1))
        } else {
            segment.locals.push(label);
            LastLabel::Local(number, segment.locals.len().wrapping_sub(1))
        });
    }
}

impl Backend for Ieee {
    fn init(&mut self, _cx: &mut Core) -> Result<(), Halt> {
        Ok(())
    }

    fn debug_init(&mut self, cx: &mut Core, dfmt: &Dfmt) -> Result<(), Halt> {
        if !dfmt.is_null() {
            self.ladsoft = Some(Ladsoft::default());
            self.declare_segment(cx, debug::LINES, &mut 0)?;
            self.any_segments = false;
        }
        Ok(())
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        if self.ladsoft.is_none() || segment == NO_SEG {
            return Ok(());
        }
        let number = self.target(cx, segment, "lineno directed to nonexistent segment?")?;
        let Some(ladsoft) = &mut self.ladsoft else {
            return Ok(());
        };
        let file = ladsoft.file(cx.src.name(file));
        let [low, high, ..] = line.to_le_bytes();
        if let Some(lines) = self.segments.first_mut() {
            lines.write(cx, &[file, low, high])?;
        }
        let position = self.segments.get(number).map(|segment| segment.position);
        if let Some(lines) = self.segments.first_mut() {
            let kind = FixupKind::Offset(number_of(number));
            lines.add_fixup(cx, kind, 4, position.unwrap_or(0));
        }
        cx.check_budget()
    }

    fn debug_deflabel(&mut self, _cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        if self.ladsoft.is_some() && symbol.kind == SymbolKind::Local && self.naming.is_none() {
            if let Some(&number) = self.segment_by_index.get(&symbol.segment) {
                self.add_label(number, symbol, false);
            }
        }
        Ok(())
    }

    fn debug_typevalue(&mut self, _cx: &mut Core, kind: u32) {
        let Some(ladsoft) = &mut self.ladsoft else {
            return;
        };
        let label = match self.last_label.take() {
            Some(LastLabel::Public(segment, label)) => self
                .segments
                .get_mut(segment)
                .and_then(|segment| segment.publics.get_mut(label)),
            Some(LastLabel::Local(segment, label)) => self
                .segments
                .get_mut(segment)
                .and_then(|segment| segment.locals.get_mut(label)),
            None => None,
        };
        if let Some(label) = label {
            label.kind = ladsoft.data_type(kind);
        }
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let name = symbol.name.as_slice();
        let segment = symbol.segment;
        if let Some(special) = &symbol.special {
            cx.nonfatal(bfmt!("unrecognised symbol type `", special, "'"))?;
        }
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            if name == b"..start" {
                self.entry = (segment, symbol.offset as u32);
            }
            return Ok(());
        }
        if let Some(number) = self.naming {
            if let Some(segment) = self.segments.get_mut(number) {
                segment.name = name.to_vec();
            }
            return Ok(());
        }
        let is_base = segment < SEG_ABS && segment != NO_SEG && segment & 1 != 0;
        if is_base || symbol.kind == SymbolKind::Local {
            return Ok(());
        }
        cx.meter.keep(name.len().wrapping_add(size_of::<Public>()));
        if segment >= SEG_ABS {
            self.publics.push(Public {
                name: name.to_vec(),
                offset: symbol.offset as u32,
                frame: segment.wrapping_sub(SEG_ABS) as u32,
                kind: 0,
            });
        } else if let Some(&number) = self.segment_by_index.get(&segment) {
            self.add_label(number, symbol, true);
        } else {
            self.add_external(name, segment);
        }
        Ok(())
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let missing = "code directed to nonexistent segment?";
        let number = self.target(cx, data.segto, missing)?;
        // The size of a relative address counts up to the end of the instruction here.
        let (size, value) = match data.kind {
            LegacyKind::Raw(bytes) => {
                return match self.segments.get_mut(number) {
                    Some(segment) => segment.write(cx, bytes),
                    None => Ok(()),
                };
            }
            LegacyKind::Reserve => {
                return match self.segments.get_mut(number) {
                    Some(segment) => segment.write_zeros(cx, data.size),
                    None => Ok(()),
                };
            }
            LegacyKind::Address { .. } => (data.size.signed(), data.address),
            LegacyKind::Relative { distance } if matches!(data.size, 2 | 4) => {
                if data.segment == NO_SEG {
                    cx.nonfatal("relative call to absolute address not supported by IEEE format")?;
                }
                let more = distance.wrapping_sub(data.size.signed());
                (distance, data.address.wrapping_add(more))
            }
            // The rest writes nothing and has no message.
            LegacyKind::Relative { .. } => return Ok(()),
        };
        let is_relative = matches!(data.kind, LegacyKind::Relative { .. });

        let kind = if data.wrt != NO_SEG {
            self.wrt_fixup(cx, data.segment, data.wrt, is_relative)?
        } else if data.segment != NO_SEG {
            let kind = self.plain_fixup(cx, data.segment, is_relative)?;
            if matches!(kind, FixupKind::Segment(_)) && size as i32 != 2 {
                cx.nonfatal("IEEE format can only handle 2-byte segment base references")?;
            }
            Some(kind)
        } else {
            None
        };
        let Some(segment) = self.segments.get_mut(number) else {
            return Ok(());
        };
        if let Some(kind) = kind {
            segment.add_fixup(cx, kind, size as i16, value as i32);
        }
        let len = if size == 2 { 2 } else { 4 };
        segment.write(cx, upto(&value.to_le_bytes(), len))
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        if let Some(name) = name {
            return self.declare_segment(cx, name, bits);
        }
        *bits = 16;
        Ok(match self.segments.first() {
            Some(first) if self.any_segments => first.index,
            _ => 0,
        })
    }

    fn sectalign(&mut self, _cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        if let Some(&number) = self.segment_by_index.get(&segment) {
            if let Some(segment) = self.segments.get_mut(number) {
                if align.is_power_of_two() && align <= 256 && segment.align.unsigned() < align {
                    segment.align = align.signed();
                }
            }
        }
        Ok(())
    }

    fn segbase(&mut self, _cx: &mut Core, segment: i32) -> Result<i32, Halt> {
        let number = self.segment_by_index.get(&segment.wrapping_sub(1));
        match number.and_then(|&number| self.segments.get(number)) {
            Some(own) if own.align >= SEG_ABS => Ok(own.align),
            _ => Ok(segment),
        }
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        if directive != Directive::D_UPPERCASE {
            return Ok(DirResult::Unknown);
        }
        if let Some(value) = value {
            if let Some(value) = cx.get_boolean_option(self, value)? {
                self.uppercase = value;
            }
        }
        Ok(DirResult::Ok)
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut out = cx.take_out();
        let result = self.write_file(cx, &mut out);
        cx.out = Some(out);
        result
    }
}

/// The time in the header.
fn header_time(cx: &Core) -> String {
    let ([year, month, day], [hour, minute, second]) = date_and_time(cx.local_time);
    format!("DT{year:04}{month:02}{day:02}{hour:02}{minute:02}{second:02}.\n")
}
