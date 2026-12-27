//! The `obj` and `obj2` formats.

use std::collections::{HashMap, VecDeque};

use super::coff::next_word;
use super::{Backend, Dfmt, DirResult, Pragma, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, starts_with_nocase, upto};
use crate::error::Halt;
use crate::exprlib::{NO_SEG, SEG_ABS, is_simple, reloc_value};
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_OTHER, WARN_SECTION_ALIGNMENT_ROUNDED};
use crate::preproc::Predef;
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::srcfile::FileName;
use crate::stdscan::TokenVal;
use debug::Borland;
use record::{FIXU32, FIXUPP, LEDATA, Record, Start, Wide};

mod debug;
mod record;
mod write;

/// The place of a relocation has 16 bits of an offset.
const FIX_16_OFFSET: u32 = 0x8400;
const FIX_16_SELECTOR: u32 = 0x8800;
const FIX_32_OFFSET: u32 = 0xa400;
/// The relocation is not relative to its place.
const FIX_SEGMENT: u32 = 0x4000;

const TARGET_SEGMENT: u32 = 4;
const TARGET_GROUP: u32 = 5;
const TARGET_EXTERNAL: u32 = 6;
const FRAME_SEGMENT: u32 = 0;
const FRAME_GROUP: u32 = 0x10;
const FRAME_EXTERNAL: u32 = 0x20;
const FRAME_TARGET: u32 = 0x50;

/// A set of the alignments, which are powers of two.
const ALIGNMENTS: u32 = 1 | 2 | 4 | 16 | 256 | 4096;
/// The most segments in a group.
const MAX_GROUP: usize = 256;
/// Segment numbers of other files are kept in blocks of this size.
const EXTERNAL_ROOM: i32 = 256;

const EXPORT_ORDINAL: u8 = 0x80;
const EXPORT_RESIDENT: u8 = 0x40;
const EXPORT_NODATA: u8 = 0x20;
const EXPORT_PARAMS: u8 = 0x1f;

/// The type of a label without data after it.
const DEFAULT_LABEL_TYPE: u32 = 0x19;
/// The segment for code before the first `SEGMENT` directive.
const DEFAULT_SEGMENT: &[u8] = b"__NASMDEFSEG";
const FLAT: &[u8] = b"FLAT";
const PANIC_TEXT: &str = "strange segment conditions in OBJ driver";
const NO_SPECIAL: &str = "OBJ supports no special symbol features for this symbol type";

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum ObjKind {
    Obj,
    Obj2,
}

struct Public {
    name: Vec<u8>,
    offset: u32,
    /// Only for symbols without a segment.
    frame: u32,
}

struct Local {
    name: Vec<u8>,
    offset: u32,
    kind: u32,
}

struct Segment {
    name: Vec<u8>,
    index: i32,
    group: Option<usize>,
    position: u32,
    /// The alignment, or [`SEG_ABS`] and the address of an absolute segment.
    align: i32,
    /// The alignment from the source.
    asked_align: i64,
    last_seen: Option<i64>,
    publics: Vec<Public>,
    locals: Vec<Local>,
    class: Option<Vec<u8>>,
    overlay: Option<Vec<u8>>,
    combine: u32,
    use32: bool,
    record: Record,
}

struct Group {
    name: Vec<u8>,
    index: i32,
    /// The segments that exist.
    segments: Vec<usize>,
    /// The names of the others.
    waiting: VecDeque<Vec<u8>>,
}

/// What the offset of a symbol is relative to when the source does not say it.
#[derive(Clone)]
enum DefaultWrt {
    None,
    /// The name of something that does not exist yet.
    Name(Vec<u8>),
    Segment(usize),
    Group(usize),
}

struct External {
    name: Vec<u8>,
    /// Zero if the variable is not common.
    common_size: i32,
    /// The size of an element if the variable is far, or zero.
    common_element: i32,
    wrt: DefaultWrt,
}

struct Import {
    name: Vec<u8>,
    library: Vec<u8>,
    ordinal: u32,
    /// Without a name the ordinal counts.
    import_name: Option<Vec<u8>>,
}

struct Export {
    internal: Vec<u8>,
    external: Vec<u8>,
    ordinal: u32,
    flags: u8,
}

/// The segment or the group whose label is being defined.
#[derive(Clone, Copy)]
enum Naming {
    Segment(usize),
    Group(usize),
}

pub(super) struct Obj {
    kind: ObjKind,
    segments: Vec<Segment>,
    segment_by_index: HashMap<i32, usize>,
    segment_by_name: HashMap<Vec<u8>, usize>,
    groups: Vec<Group>,
    group_by_index: HashMap<i32, usize>,
    group_by_name: HashMap<Vec<u8>, usize>,
    externals: Vec<External>,
    /// The externals by half of their segment numbers.
    external_by_index: HashMap<i32, usize>,
    external_room: i32,
    /// The externals with a name as the default frame.
    waiting: Vec<usize>,
    /// The symbols without a segment.
    publics: Vec<Public>,
    imports: Vec<Import>,
    exports: Vec<Export>,
    first_segment: i32,
    current: Option<usize>,
    naming: Option<Naming>,
    entry: Option<(i32, u32)>,
    uppercase: bool,
    /// Whether any segment has 32 bits.
    use32: bool,
    nodepend: bool,
    borland: Option<Borland>,
}

fn default_class(segment: &[u8]) -> Option<&'static [u8]> {
    Some(match segment {
        b"CODE" | b"TEXT" | b"CODE32" | b"TEXT32" => b"CODE",
        b"CONST" | b"CONST32" => b"CONST",
        b"DATA" | b"DATA32" => b"DATA",
        b"BSS" | b"BSS32" => b"BSS",
        b"STACK" | b"STACK32" => b"STACK",
        _ => return None,
    })
}

/// The number in the file, which starts from one.
fn number_of(position: usize) -> u32 {
    (position as u32).wrapping_add(1)
}

/// The text after the dots that a name may start with.
fn without_dots(text: &[u8]) -> &[u8] {
    let dots = text.iter().take_while(|&&c| c == b'.').count();
    from(text, dots)
}

/// Skips spaces and tabs.
fn skip_blanks(text: &[u8]) -> &[u8] {
    let count = text.iter().take_while(|c| matches!(c, b' ' | b'\t'));
    from(text, count.count())
}

/// Splits a text at the first colon, which stays in the second part.
fn split_at_colon(text: &[u8]) -> (&[u8], &[u8]) {
    let end = text.iter().position(|&c| c == b':').unwrap_or(text.len());
    (upto(text, end), from(text, end))
}

/// An alignment that the format has.
fn check_alignment(cx: &mut Core, asked: i64) -> Result<i32, Halt> {
    let value = asked.unsigned();
    if value == 0 {
        return Ok(1);
    }
    if !value.is_power_of_two() || value > u64::from(ALIGNMENTS) {
        cx.nonfatal(bfmt!("invalid alignment value ", value))?;
        return Ok(1);
    }
    let mut align = value as u32;
    if align & ALIGNMENTS == 0 {
        while align & ALIGNMENTS == 0 {
            align <<= 1;
        }
        let msg = bfmt!("alignment of ", value, " not supported, using ", align);
        cx.warn(WARN_SECTION_ALIGNMENT_ROUNDED, msg)?;
    }
    Ok(align.signed())
}

impl Obj {
    pub(super) fn new(kind: ObjKind) -> Obj {
        Obj {
            kind,
            segments: Vec::new(),
            segment_by_index: HashMap::new(),
            segment_by_name: HashMap::new(),
            groups: Vec::new(),
            group_by_index: HashMap::new(),
            group_by_name: HashMap::new(),
            externals: Vec::new(),
            external_by_index: HashMap::new(),
            external_room: 0,
            waiting: Vec::new(),
            publics: Vec::new(),
            imports: Vec::new(),
            exports: Vec::new(),
            first_segment: NO_SEG,
            current: None,
            naming: None,
            entry: None,
            uppercase: false,
            use32: false,
            nodepend: false,
            borland: None,
        }
    }

    fn find_segment(&self, index: i32) -> Option<usize> {
        self.segment_by_index.get(&index).copied()
    }

    fn is_flat(&self, group: usize) -> bool {
        self.groups
            .get(group)
            .is_some_and(|group| group.name == FLAT)
    }

    /// The numbers of the group and of the segment in the file.
    fn segment_place(&self, segment: usize) -> [u32; 2] {
        let group = self.segments.get(segment).and_then(|segment| segment.group);
        [group.map_or(0, number_of), number_of(segment)]
    }

    /// Takes a name that a symbol waits for.
    fn resolve_waiting(&mut self, cx: &Core, name: &[u8], target: &DefaultWrt) {
        cx.meter.step(self.waiting.len());
        let externals = &mut self.externals;
        self.waiting.retain(|&number| {
            let Some(external) = externals.get_mut(number) else {
                return false;
            };
            let matches = matches!(&external.wrt, DefaultWrt::Name(wanted) if wanted == name);
            if matches {
                external.wrt = target.clone();
            }
            !matches
        });
    }

    fn find_wrt(&self, name: &[u8]) -> DefaultWrt {
        if let Some(&segment) = self.segment_by_name.get(name) {
            DefaultWrt::Segment(segment)
        } else if let Some(&group) = self.group_by_name.get(name) {
            DefaultWrt::Group(group)
        } else {
            DefaultWrt::Name(name.to_vec())
        }
    }

    /// Puts a segment into a group unless it is already in another one. `FLAT` does not count,
    /// because it is a group of all segments.
    fn join_group(&mut self, cx: &mut Core, segment: usize, group: usize) -> Result<(), Halt> {
        let old = self.segments.get(segment).and_then(|segment| segment.group);
        let is_grouped = old.is_some_and(|old| !self.is_flat(old));
        let Some(segment) = self.segments.get_mut(segment) else {
            return Ok(());
        };
        if is_grouped {
            let msg = bfmt!(
                "segment `",
                segment.name,
                "' is already part of a group: first one takes precedence"
            );
            return cx.warn(WARN_OTHER, msg);
        }
        segment.group = Some(group);
        Ok(())
    }

    fn flat_group(&mut self, cx: &mut Core) -> Result<usize, Halt> {
        if !self.group_by_name.contains_key(FLAT) {
            self.declare_group(cx, FLAT)?;
        }
        match self.group_by_name.get(FLAT) {
            Some(&group) => Ok(group),
            None => Err(cx.panic("failure to define FLAT?!")),
        }
    }

    /// The `GROUP` directive.
    fn declare_group(&mut self, cx: &mut Core, text: &[u8]) -> Result<(), Halt> {
        if cx.pass != Pass::First {
            return Ok(());
        }
        let (name, mut rest) = next_word(without_dots(text));
        let number = if let Some(&number) = self.group_by_name.get(name) {
            number
        } else {
            let number = self.groups.len();
            let index = cx.seg_alloc();
            self.groups.push(Group {
                name: name.to_vec(),
                index,
                segments: Vec::new(),
                waiting: VecDeque::new(),
            });
            self.group_by_index.insert(index, number);
            self.naming = Some(Naming::Group(number));
            let result = cx.backend_label(self, name, index.wrapping_add(1), 0);
            self.naming = None;
            result?;
            if let Some(group) = self.groups.get(number) {
                self.group_by_name
                    .entry(group.name.clone())
                    .or_insert(number);
            }
            number
        };

        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            let Some(group) = self.groups.get_mut(number) else {
                break;
            };
            let count = group.segments.len().wrapping_add(group.waiting.len());
            cx.meter.step(count);
            let segments = &self.segments;
            let is_word = |&segment: &usize| {
                let segment: Option<&Segment> = segments.get(segment);
                segment.is_some_and(|segment| segment.name == word)
            };
            if group.segments.iter().any(is_word) || group.waiting.iter().any(|name| name == word) {
                continue;
            }
            if count >= MAX_GROUP {
                let msg = bfmt!(
                    "group `",
                    group.name,
                    "' has more than ",
                    MAX_GROUP,
                    " segments"
                );
                cx.nonfatal(msg)?;
                break;
            }
            if let Some(&segment) = self.segment_by_name.get(word) {
                group.segments.push(segment);
                // The first name moves to the end to make room.
                if let Some(first) = group.waiting.pop_front() {
                    group.waiting.push_back(first);
                }
                self.join_group(cx, segment, number)?;
            } else {
                cx.meter.keep(word.len().wrapping_add(24));
                group.waiting.push_back(word.to_vec());
            }
        }

        let name = self.groups.get(number).map(|group| group.name.clone());
        let name = name.unwrap_or_default();
        self.resolve_waiting(cx, &name, &DefaultWrt::Group(number));
        cx.check_budget()
    }

    /// Finds or creates a segment from the text of a `SEGMENT` directive.
    fn declare_segment(&mut self, cx: &mut Core, text: &[u8]) -> Result<(i32, u8), Halt> {
        let (name, mut rest) = next_word(without_dots(text));
        let pass = Some(cx.pass_count());
        if let Some(&number) = self.segment_by_name.get(name) {
            if let Some(segment) = self.segments.get_mut(number) {
                if segment.last_seen == pass {
                    if !rest.is_empty() {
                        cx.warn(
                            WARN_OTHER,
                            "segment attributes specified on redeclaration of segment: ignoring",
                        )?;
                    }
                } else if segment.align < SEG_ABS {
                    // The warning comes again in every pass.
                    check_alignment(cx, segment.asked_align)?;
                }
                segment.last_seen = pass;
                self.current = Some(number);
                return Ok((segment.index, if segment.use32 { 32 } else { 16 }));
            }
        }

        let is_obj2 = self.kind == ObjKind::Obj2;
        let number = self.segments.len();
        let index = if number == 0 {
            self.first_segment
        } else {
            cx.seg_alloc()
        };
        cx.meter.keep(text.len().wrapping_mul(2));
        let default_align = if is_obj2 { 16 } else { 1 };
        self.segment_by_index.entry(index).or_insert(number);
        self.segments.push(Segment {
            name: name.to_vec(),
            index,
            group: None,
            position: 0,
            align: default_align,
            asked_align: default_align.into(),
            last_seen: None,
            publics: Vec::new(),
            locals: Vec::new(),
            class: None,
            overlay: None,
            combine: 2,
            use32: is_obj2,
            record: Record::new(LEDATA, Start::Data, [0, number_of(number), 0]),
        });

        let mut align = default_align;
        let mut asked_align = i64::from(default_align);
        let mut combine = 2;
        let mut use32 = is_obj2;
        let mut group = None;
        let mut class = None;
        let mut overlay = None;
        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            match word.to_ascii_lowercase().as_slice() {
                b"private" => combine = 0,
                b"public" => combine = 2,
                b"stack" => combine = 5,
                b"common" => combine = 6,
                b"use16" => use32 = false,
                b"use32" => use32 = true,
                b"flat" => group = Some(self.flat_group(cx)?),
                _ if starts_with_nocase(word, "class=") => class = Some(from(word, 6).to_vec()),
                _ if starts_with_nocase(word, "overlay=") => {
                    overlay = Some(from(word, 8).to_vec());
                }
                _ if starts_with_nocase(word, "align=") => {
                    asked_align = if let Some(value) = cx.readnum(from(word, 6))? {
                        value
                    } else {
                        cx.nonfatal("segment alignment should be numeric")?;
                        1
                    };
                    align = check_alignment(cx, asked_align)?;
                }
                _ if starts_with_nocase(word, "absolute=") => {
                    let address = match cx.readnum(from(word, 9))? {
                        Some(value) => match i32::try_from(value) {
                            Ok(value) if (0..SEG_ABS).contains(&value) => value,
                            _ => {
                                cx.nonfatal(format!(
                                    "unsupported `absolute' segment number {value:#x}"
                                ))?;
                                0
                            }
                        },
                        None => {
                            cx.nonfatal(
                                "argument to `absolute' segment attribute should be numeric",
                            )?;
                            0
                        }
                    };
                    align = SEG_ABS.wrapping_add(address);
                }
                _ => {}
            }
        }

        if !use32 && group.is_some_and(|group| self.is_flat(group)) {
            return Err(cx.panic("wrong combination of USE16(16-bit segment) and FLAT"));
        }
        if is_obj2 {
            if use32 && group.is_none() {
                group = Some(self.flat_group(cx)?);
            }
            if class.is_none() {
                class = default_class(name).map(<[u8]>::to_vec);
            }
        }
        self.use32 |= use32;
        if let Some(segment) = self.segments.get_mut(number) {
            segment.align = align;
            segment.asked_align = asked_align;
            segment.combine = combine;
            segment.use32 = use32;
            segment.group = group;
            segment.class = class;
            segment.overlay = overlay;
        }

        // The last pass cannot define labels.
        if cx.pass != Pass::Final {
            let (base, offset) = if align >= SEG_ABS {
                (NO_SEG, align.wrapping_sub(SEG_ABS))
            } else {
                (index.wrapping_add(1), 0)
            };
            self.naming = Some(Naming::Segment(number));
            let result = cx.define_label(self, name, base, offset.into(), false);
            self.naming = None;
            result?;
        }
        let name = self
            .segments
            .get(number)
            .map(|segment| segment.name.clone());
        let name = name.unwrap_or_default();
        self.segment_by_name.entry(name.clone()).or_insert(number);

        for position in 0..self.groups.len() {
            let Some(group) = self.groups.get_mut(position) else {
                break;
            };
            cx.meter.step(group.waiting.len().wrapping_add(1));
            // The same name can wait only once.
            if let Some(place) = group.waiting.iter().position(|waiting| *waiting == name) {
                group.waiting.swap(place, 0);
                group.waiting.pop_front();
                group.segments.push(number);
                self.join_group(cx, number, position)?;
            }
        }
        self.resolve_waiting(cx, &name, &DefaultWrt::Segment(number));
        self.current = Some(number);
        cx.check_budget()?;
        Ok((index, if use32 { 32 } else { 16 }))
    }

    /// Creates the default segment if there is none.
    fn need_segment(&mut self, cx: &mut Core, segment: i32) -> Result<(), Halt> {
        if self.segments.is_empty() && self.declare_segment(cx, DEFAULT_SEGMENT)?.0 != segment {
            return Err(cx.panic(PANIC_TEXT));
        }
        Ok(())
    }

    /// Reads what follows the name in an `EXTERN` or `COMMON` directive.
    fn read_special(
        &mut self,
        cx: &mut Core,
        external: &mut External,
        special: &[u8],
    ) -> Result<(), Halt> {
        let mut rest = special.to_vec();
        while !rest.is_empty() {
            // Every part copies the rest of the text.
            cx.meter.compare(1, rest.len());
            cx.check_budget()?;
            let mut text = rest.as_slice();
            if starts_with_nocase(text, "wrt") {
                let name;
                (name, text) = split_at_colon(skip_blanks(from(text, 3)));
                external.wrt = self.find_wrt(name);
                text = from(text, 1);
            }
            let is_far = starts_with_nocase(text, "far");
            if is_far || starts_with_nocase(text, "near") {
                if external.common_size != 0 {
                    external.common_element = i32::from(is_far);
                } else {
                    let msg = bfmt!(
                        "`",
                        external.name,
                        "': `far' keyword may only be applied to common variables\n"
                    );
                    cx.nonfatal(msg)?;
                }
                text = skip_blanks(from(text, if is_far { 3 } else { 4 }));
            }
            if at(text, 0) == b':' {
                text = from(text, 1);
            } else if !text.is_empty() {
                if external.common_size != 0 {
                    let mut tv = TokenVal::invalid();
                    cx.scan.reset(text);
                    if let Some(value) = cx.evaluate(self, &mut tv, &mut 0, true, None)? {
                        if is_simple(&value) {
                            external.common_element = reloc_value(&value) as i32;
                        } else {
                            cx.nonfatal(
                                "cannot use relocatable expression as common-variable element size",
                            )?;
                        }
                    }
                    cx.keep_scanned(text);
                    // At least one character is skipped.
                    let after = cx.scan.text(cx.scan.tell().max(1)).to_vec();
                    rest = after;
                    continue;
                }
                let msg = bfmt!(
                    "`",
                    external.name,
                    "': element-size specifications only apply to common variables"
                );
                cx.nonfatal(msg)?;
                text = from(split_at_colon(text).1, 1);
            }
            rest = text.to_vec();
        }
        Ok(())
    }

    /// Adds a symbol of another file.
    fn add_external(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let current = self.current.and_then(|current| {
            let segment = self.segments.get(current)?;
            segment.use32.then_some((current, segment.group))
        });
        let is_common = symbol.kind == SymbolKind::Common;
        let mut external = External {
            name: symbol.name.clone(),
            common_size: if is_common { symbol.offset as i32 } else { 0 },
            common_element: 1,
            wrt: match current {
                Some((_, Some(group))) => DefaultWrt::Group(group),
                Some((segment, None)) => DefaultWrt::Segment(segment),
                None => DefaultWrt::None,
            },
        };
        if let Some(special) = &symbol.special {
            self.read_special(cx, &mut external, special)?;
            if special.is_empty() {
                cx.nonfatal(NO_SPECIAL)?;
            }
        }

        let number = self.externals.len();
        if matches!(external.wrt, DefaultWrt::Name(_)) {
            self.waiting.push(number);
        }
        self.externals.push(external);
        let index = symbol.segment / 2;
        self.external_by_index.insert(index, number);
        let room = (index / EXTERNAL_ROOM)
            .saturating_add(1)
            .saturating_mul(EXTERNAL_ROOM);
        self.external_room = self.external_room.max(room);
        Ok(())
    }

    /// The target or the frame of a relocation, as the segment, the group or the external.
    fn find_target(&self, index: i32) -> Option<(u32, usize)> {
        if let Some(segment) = self.find_segment(index) {
            return Some((TARGET_SEGMENT, segment));
        }
        if let Some(&group) = self.group_by_index.get(&index) {
            return Some((TARGET_GROUP, group));
        }
        let external = self.external_by_index.get(&(index / 2));
        external.map(|&external| (TARGET_EXTERNAL, external))
    }

    fn write_fixup(
        &mut self,
        cx: &mut Core,
        number: usize,
        bytes: u64,
        data: &Legacy,
    ) -> Result<(), Halt> {
        if bytes != 2 && bytes != 4 {
            let msg = bfmt!(
                "`obj' output driver does not support ",
                bytes.wrapping_mul(8),
                "-bit relocations"
            );
            return cx.nonfatal(msg);
        }
        let is_base = data.segment % 2 != 0;
        let target = data.segment.wrapping_sub(i32::from(is_base));
        let is_relative = matches!(data.kind, LegacyKind::Relative { .. });

        let Some((method, target)) = self.find_target(target) else {
            return Err(cx.panic("unrecognised segment value in obj_write_fixup"));
        };
        let (frame_method, frame) = if data.wrt != NO_SEG {
            match self.find_target(data.wrt.wrapping_sub(1)) {
                Some((TARGET_SEGMENT, segment)) => (FRAME_SEGMENT, Some(segment)),
                Some((TARGET_GROUP, group)) => (FRAME_GROUP, Some(group)),
                Some((_, external)) => (FRAME_EXTERNAL, Some(external)),
                None => return Err(cx.panic("unrecognised WRT value in obj_write_fixup")),
            }
        } else if is_base || method == TARGET_GROUP {
            (FRAME_TARGET, None)
        } else if method == TARGET_SEGMENT {
            match self.segments.get(target).and_then(|segment| segment.group) {
                Some(group) => (FRAME_GROUP, Some(group)),
                None => (FRAME_TARGET, None),
            }
        } else {
            match self.externals.get(target) {
                Some(External {
                    wrt: DefaultWrt::Segment(segment),
                    ..
                }) => (FRAME_SEGMENT, Some(*segment)),
                Some(External {
                    wrt: DefaultWrt::Group(group),
                    ..
                }) => (FRAME_GROUP, Some(*group)),
                Some(External {
                    wrt: DefaultWrt::Name(_),
                    name,
                    ..
                }) => {
                    let msg = bfmt!(
                        "default WRT specification for external `",
                        name,
                        "' unresolved"
                    );
                    cx.nonfatal(msg)?;
                    (FRAME_TARGET, None)
                }
                _ => (FRAME_TARGET, None),
            }
        };

        let Some(segment) = self.segments.get_mut(number) else {
            return Ok(());
        };
        let kind = if segment.use32 { FIXU32 } else { FIXUPP };
        let [offset, _, start] = segment.record.params;
        let place = offset.wrapping_sub(start);
        let record = segment.record.fixups(kind);
        let mut location = if is_base {
            FIX_16_SELECTOR
        } else if bytes == 2 {
            FIX_16_OFFSET
        } else {
            FIX_32_OFFSET
        };
        if !is_relative {
            location |= FIX_SEGMENT;
        } else if !is_base {
            // TLINK needs the size of the numbers to match the size of the place.
            record.force(if bytes == 2 { Wide::Short } else { Wide::Long });
        }
        record.word_be(location | place);
        record.byte(method | frame_method);
        if let Some(frame) = frame {
            record.index(number_of(frame));
        }
        record.index(number_of(target));
        record.commit();
        Ok(())
    }

    /// The `IMPORT` directive.
    fn add_import(&mut self, cx: &mut Core, text: &[u8]) -> Result<(), Halt> {
        let (name, rest) = next_word(text);
        let (library, import_name) = next_word(rest);
        if name.is_empty() || library.is_empty() {
            return cx.nonfatal("`import' directive requires symbol name and library name");
        }
        let ordinal = cx.readnum(import_name)?;
        let ordinal = ordinal.filter(|_| !import_name.is_empty());
        cx.meter.keep(text.len().wrapping_add(100));
        self.imports.push(Import {
            name: name.to_vec(),
            library: library.to_vec(),
            ordinal: ordinal.unwrap_or(0) as u32,
            import_name: ordinal.is_none().then(|| import_name.to_vec()),
        });
        cx.check_budget()
    }

    /// The `EXPORT` directive. Returns false after an error in the qualifiers.
    fn add_export(&mut self, cx: &mut Core, text: &[u8]) -> Result<bool, Halt> {
        let (mut internal, rest) = next_word(text);
        let (mut external, mut rest) = next_word(rest);
        if internal.is_empty() {
            cx.nonfatal("`export' directive requires export name")?;
            return Ok(true);
        }
        if external.is_empty() {
            external = internal;
            internal = b"";
        }
        let mut flags = 0;
        let mut ordinal = 0;
        while !rest.is_empty() {
            let word;
            (word, rest) = next_word(rest);
            if word.eq_ignore_ascii_case(b"resident") {
                flags |= EXPORT_RESIDENT;
            } else if word.eq_ignore_ascii_case(b"nodata") {
                flags |= EXPORT_NODATA;
            } else if starts_with_nocase(word, "parm=") {
                let digits = from(word, 5);
                let Some(count) = cx.readnum(digits)? else {
                    cx.nonfatal(bfmt!("value `", digits, "' for `parm' is non-numeric"))?;
                    return Ok(false);
                };
                flags |= count as u8 & EXPORT_PARAMS;
            } else {
                let Some(value) = cx.readnum(word)? else {
                    cx.nonfatal(bfmt!("unrecognised export qualifier `", word, "'"))?;
                    return Ok(false);
                };
                ordinal = value as u32;
                flags |= EXPORT_ORDINAL;
            }
        }
        cx.meter.keep(text.len().wrapping_add(100));
        self.exports.push(Export {
            internal: internal.to_vec(),
            external: external.to_vec(),
            ordinal,
            flags,
        });
        cx.check_budget()?;
        Ok(true)
    }
}

impl Backend for Obj {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.first_segment = cx.seg_alloc();
        if self.kind == ObjKind::Obj2 {
            // The names of sections on Unix.
            for name in [
                ".text=TEXT32",
                ".rodata=CONST32",
                ".data=DATA32",
                ".bss=BSS32",
            ] {
                cx.pp.predef.push(Predef::Define(name.into()));
            }
        }
        Ok(())
    }

    fn debug_init(&mut self, _cx: &mut Core, dfmt: &Dfmt) -> Result<(), Halt> {
        self.borland = (!dfmt.is_null()).then(Borland::default);
        Ok(())
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        if self.borland.is_none() || segment == NO_SEG {
            return Ok(());
        }
        self.need_segment(cx, segment)?;
        let Some(number) = self.find_segment(segment) else {
            return Err(cx.panic("lineno directed to nonexistent segment?"));
        };
        let position = self.segments.get(number).map(|segment| segment.position);
        if let Some(borland) = &mut self.borland {
            borland.add_line(cx.src.name(file), number, position.unwrap_or(0), line);
        }
        Ok(())
    }

    fn debug_deflabel(&mut self, _cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let Some(borland) = &mut self.borland else {
            return Ok(());
        };
        if symbol.kind == SymbolKind::Fixup || self.naming.is_some() {
            return Ok(());
        }
        // Bases of segments are odd, and none of the segments is.
        if let Some(&number) = self.segment_by_index.get(&symbol.segment) {
            if let Some(segment) = self.segments.get_mut(number) {
                borland.last_label = Some((number, segment.locals.len()));
                segment.locals.push(Local {
                    name: symbol.name.clone(),
                    offset: symbol.offset as u32,
                    kind: DEFAULT_LABEL_TYPE,
                });
            }
        }
        Ok(())
    }

    fn debug_typevalue(&mut self, _cx: &mut Core, kind: u32) {
        let Some(borland) = &mut self.borland else {
            return;
        };
        if let Some((segment, label)) = borland.last_label.take() {
            if let Some(segment) = self.segments.get_mut(segment) {
                if let Some(label) = segment.locals.get_mut(label) {
                    label.kind = borland.data_type(kind);
                }
            }
        }
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let Symbol {
            name,
            segment,
            offset,
            kind,
            special,
        } = symbol;
        if *kind == SymbolKind::Fixup {
            return Ok(());
        }
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            if name == b"..start" {
                self.entry = (*segment != NO_SEG).then_some((*segment, *offset as u32));
                return Ok(());
            }
            cx.nonfatal(bfmt!("unrecognised special symbol `", name, "'"))?;
        }

        match self.naming {
            Some(Naming::Segment(number)) => {
                if let Some(segment) = self.segments.get_mut(number) {
                    segment.name.clone_from(name);
                }
                return Ok(());
            }
            Some(Naming::Group(number)) => {
                if let Some(group) = self.groups.get_mut(number) {
                    group.name.clone_from(name);
                }
                return Ok(());
            }
            None => {}
        }

        let has_segment = *segment < SEG_ABS && *segment != NO_SEG;
        if has_segment && segment % 2 != 0 {
            return Ok(());
        }
        let is_global = *kind != SymbolKind::Local;
        let public = |frame| Public {
            name: name.clone(),
            offset: *offset as u32,
            frame,
        };
        if !has_segment {
            if is_global {
                let frame = if *segment == NO_SEG {
                    0
                } else {
                    segment & !SEG_ABS
                };
                self.publics.push(public(frame.unsigned()));
            }
            if special.is_some() {
                cx.nonfatal(NO_SPECIAL)?;
            }
            return Ok(());
        }

        if *segment == self.first_segment {
            self.need_segment(cx, *segment)?;
        }
        if !is_global {
            return Ok(());
        }
        if let Some(&number) = self.segment_by_index.get(segment) {
            if let Some(segment) = self.segments.get_mut(number) {
                segment.publics.push(public(0));
                if special.is_some() {
                    cx.nonfatal(NO_SPECIAL)?;
                }
                return Ok(());
            }
        }
        self.add_external(cx, symbol)
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        self.need_segment(cx, data.segto)?;
        let Some(number) = self.find_segment(data.segto) else {
            return Err(cx.panic("code directed to nonexistent segment?"));
        };
        let Some(segment) = self.segments.get_mut(number) else {
            return Ok(());
        };
        let record = &mut segment.record;
        if let Some(offset) = record.params.first_mut() {
            *offset = segment.position;
        }

        let base = match data.kind {
            LegacyKind::Raw(bytes) => {
                cx.meter.add(bytes.len() as u64);
                cx.check_budget()?;
                let mut rest = bytes;
                while !rest.is_empty() {
                    let count = record.fill(rest);
                    rest = from(rest, count);
                    segment.position = segment.position.wrapping_add(count as u32);
                    if let Some(offset) = record.params.first_mut() {
                        *offset = segment.position;
                    }
                }
                return Ok(());
            }
            LegacyKind::Reserve => {
                record.skip();
                record.commit();
                segment.position = segment.position.wrapping_add(data.size as u32);
                return Ok(());
            }
            LegacyKind::Address { .. } => 0,
            LegacyKind::Relative { distance } => {
                if data.segment == NO_SEG {
                    cx.nonfatal("relative call to absolute address not supported by OBJ format")?;
                }
                // The linker counts from the end of the place, and the processor from the end of
                // the instruction.
                (data.size as i64).wrapping_sub(distance)
            }
        };
        if data.segment >= SEG_ABS {
            cx.nonfatal("far-absolute relocations not supported by OBJ format")?;
        }
        let value = data.address.wrapping_add(base) as u32;
        let mut target = data.segment;
        match data.size {
            2 => record.word(value),
            4 => record.dword(value),
            _ => {
                cx.nonfatal("OBJ format can only handle 16- or 32-byte relocations")?;
                target = NO_SEG;
            }
        }
        cx.meter.add(16);
        cx.check_budget()?;

        let mut bytes = data.size;
        if target < SEG_ABS && target != NO_SEG && target % 2 != 0 && bytes == 4 {
            // The format has no such relocation, but the upper half of the value is enough if the
            // lower one is only the segment.
            bytes = 2;
            if value & 0xffff != 0 {
                cx.nonfatal("OBJ format cannot handle complex dword-size segment base references")?;
            }
        }
        if target != NO_SEG {
            self.write_fixup(cx, number, bytes, data)?;
        }
        if let Some(segment) = self.segments.get_mut(number) {
            segment.position = segment.position.wrapping_add(data.size as u32);
            segment.record.commit();
        }
        Ok(())
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        let Some(name) = name else {
            *bits = 16;
            self.current = None;
            return Ok(self.first_segment);
        };
        let index;
        (index, *bits) = self.declare_segment(cx, name)?;
        Ok(index)
    }

    fn sectalign(&mut self, _cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        let Some(&number) = self.segment_by_index.get(&segment) else {
            return Ok(());
        };
        let Some(segment) = self.segments.get_mut(number) else {
            return Ok(());
        };
        if align.is_power_of_two() && align <= 4096 && segment.align < SEG_ABS {
            let align = match align {
                8 => 16,
                32..=128 => 256,
                512..=2048 => 4096,
                _ => align.signed(),
            };
            segment.align = segment.align.max(align);
        }
        Ok(())
    }

    fn segbase(&mut self, cx: &mut Core, segment: i32) -> Result<i32, Halt> {
        let base = |index: i32| index.wrapping_add(1);
        let group_base = |group: usize| self.groups.get(group).map_or(NO_SEG, |g| base(g.index));
        let number = self.find_segment(segment.wrapping_sub(1));
        if let Some(own) = number.and_then(|number| self.segments.get(number)) {
            return Ok(if own.align >= SEG_ABS {
                own.align
            } else {
                own.group.map_or(segment, group_base)
            });
        }
        let index = segment / 2;
        if index >= self.external_room {
            return Ok(segment);
        }
        let external = self.external_by_index.get(&index);
        Ok(
            match external.and_then(|&external| self.externals.get(external)) {
                None if cx.pass == Pass::Final => {
                    let msg =
                        "assertion !pass_final() failed in obj_segbase at output/outobj.c:1992";
                    return Err(cx.panic(msg));
                }
                // It may come later in the source.
                None => NO_SEG,
                Some(external) => match external.wrt {
                    DefaultWrt::None => segment,
                    DefaultWrt::Name(_) => NO_SEG,
                    DefaultWrt::Segment(number) => {
                        let segment = self.segments.get(number);
                        segment.map_or(NO_SEG, |segment| base(segment.index))
                    }
                    DefaultWrt::Group(group) => group_base(group),
                },
            },
        )
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        let is_first = cx.pass == Pass::First;
        match (directive, value) {
            (Directive::D_GROUP, Some(value)) => self.declare_group(cx, value)?,
            (Directive::D_UPPERCASE, Some(value)) => {
                if let Some(value) = cx.get_boolean_option(self, value)? {
                    self.uppercase = value;
                }
            }
            (Directive::D_IMPORT, Some(value)) if is_first => self.add_import(cx, value)?,
            (Directive::D_EXPORT, Some(value)) if is_first => {
                if !self.add_export(cx, value)? {
                    return Ok(DirResult::Error);
                }
            }
            (
                Directive::D_GROUP
                | Directive::D_UPPERCASE
                | Directive::D_IMPORT
                | Directive::D_EXPORT,
                _,
            ) => {}
            _ => return Ok(DirResult::Unknown),
        }
        Ok(DirResult::Ok)
    }

    fn pragma(
        &mut self,
        _cx: &mut Core,
        _name: Option<&'static str>,
        pragma: &Pragma,
    ) -> Result<DirResult, Halt> {
        if pragma.opcode == Directive::D_NODEPEND {
            self.nodepend = true;
        }
        Ok(DirResult::Ok)
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut record = Record::default();
        record.out = cx.take_out();
        let borland = self.borland.take();
        let result = self.write(cx, borland.as_ref(), &mut record);
        cx.out = Some(record.out);
        result
    }
}
