//! Raw bytes without a header, also as Intel hex and as Motorola S-records.

use super::{Backend, DirResult, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, is_space, skip_spaces, starts_with_nocase, upto};
use crate::error::Halt;
use crate::exprlib::{NO_SEG, is_really_simple, reloc_value};
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::stdscan::TokenVal;
use std::collections::HashMap;

const START_DEFINED: u32 = 0x001;
const ALIGN_DEFINED: u32 = 0x002;
const FOLLOWS_DEFINED: u32 = 0x004;
const VSTART_DEFINED: u32 = 0x008;
const VALIGN_DEFINED: u32 = 0x010;
const VFOLLOWS_DEFINED: u32 = 0x020;
const TYPE_DEFINED: u32 = 0x040;
const TYPE_PROGBITS: u32 = 0x080;
const TYPE_NOBITS: u32 = 0x100;

const MAP_ORIGIN: u32 = 1;
const MAP_SUMMARY: u32 = 2;
const MAP_SECTIONS: u32 = 4;
const MAP_SYMBOLS: u32 = 8;

const NOT_DEFINED: &str = "not defined";

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum BinKind {
    Bin,
    Ith,
    Srec,
}

#[derive(Default)]
struct Section {
    name: Vec<u8>,
    contents: Vec<u8>,
    /// Sections without contents have a length too.
    length: u64,
    flags: u32,
    align: u64,
    /// The alignment in memory.
    valign: u64,
    start: u64,
    /// The address in memory.
    vstart: u64,
    /// The section before this one in the file.
    follows: Vec<u8>,
    /// The section before this one in memory.
    vfollows: Vec<u8>,
    /// The segment of the start in the file.
    start_index: i32,
    /// The segment of the start in memory.
    vstart_index: i32,
    labels: Vec<Vec<u8>>,
    /// The section that was created before this one.
    prev: Option<usize>,
    next: Option<usize>,
}

impl Section {
    fn has(&self, flags: u32) -> bool {
        self.flags & flags != 0
    }

    /// Whether the section goes into the file.
    fn is_written(&self) -> bool {
        self.has(TYPE_PROGBITS) && self.length != 0
    }

    fn follows(&self, name: &[u8]) -> bool {
        self.has(FOLLOWS_DEFINED) && self.follows == name
    }
}

/// The place of a pointer in the list of sections.
#[derive(Clone, Copy)]
enum Link {
    Head,
    After(usize),
}

/// A number that depends on the addresses of sections.
struct Reloc {
    section: usize,
    position: usize,
    bytes: usize,
    /// The segment whose address is added.
    add: i32,
    /// The segment whose address is subtracted.
    subtract: i32,
}

#[derive(Clone, PartialEq, Eq)]
enum MapFile {
    Stdout,
    Stderr,
    Path(Vec<u8>),
}

enum Attribute {
    Start(u64),
    Align(u64),
    Follows,
    Vstart(u64),
    Valign(u64),
    Vfollows,
    Nobits,
    Progbits,
}

enum Read {
    Attribute(Attribute),
    /// The error is already reported.
    Bad,
    Unknown,
}

pub(super) struct Bin {
    kind: BinKind,
    sections: Vec<Section>,
    head: Option<usize>,
    by_name: HashMap<Vec<u8>, usize>,
    /// Both segments of every section.
    by_index: HashMap<i32, usize>,
    relocs: Vec<Reloc>,
    /// Labels outside of sections.
    labels: Vec<Vec<u8>>,
    labels_defined: bool,
    origin: u64,
    origin_defined: bool,
    map_control: u32,
    map_file: Option<MapFile>,
}

fn align(value: u64, align: u64) -> u64 {
    let mask = align.wrapping_sub(1);
    value.wrapping_add(mask) & !mask
}

/// Cuts the text at a space or a tab.
fn blank_end(text: &[u8]) -> usize {
    let blank = |&c: &u8| c == b' ' || c == b'\t';
    text.iter().position(blank).unwrap_or(text.len())
}

fn word_end(text: &[u8]) -> usize {
    text.iter().position(|&c| is_space(c)).unwrap_or(text.len())
}

/// The heading of a part of the map file.
fn heading(title: &[u8], dashes: usize) -> Vec<u8> {
    bfmt!(title, " ", "-".repeat(dashes), "\n\n")
}

fn section_heading(name: &[u8]) -> Vec<u8> {
    let title = bfmt!("---- Section ", name);
    heading(&title, 65usize.saturating_sub(name.len()))
}

fn sum(bytes: &[u8]) -> u8 {
    bytes.iter().fold(0, |sum, &byte| sum.wrapping_add(byte))
}

fn hex(out: &mut Vec<u8>, bytes: &[u8]) {
    for byte in bytes {
        out.extend_from_slice(format!("{byte:02X}").as_bytes());
    }
}

fn ith_record(out: &mut Vec<u8>, address: u16, kind: u8, data: &[u8]) {
    let [high, low] = address.to_be_bytes();
    let mut record = vec![data.len() as u8, high, low, kind];
    record.extend_from_slice(data);
    record.push(sum(&record).wrapping_neg());
    out.push(b':');
    hex(out, &record);
    out.push(b'\n');
}

/// Writes an S-record with an address of `size` bytes.
fn srecord(out: &mut Vec<u8>, size: usize, address: u32, kind: u8, data: &[u8]) {
    let address = address.to_be_bytes();
    let address = from(&address, address.len().saturating_sub(size));
    let length = data.len().wrapping_add(address.len()).wrapping_add(1);
    let mut record = vec![length as u8];
    record.extend_from_slice(address);
    record.extend_from_slice(data);
    record.push(!sum(&record));
    out.extend_from_slice(&[b'S', kind]);
    hex(out, &record);
    out.push(b'\n');
}

/// Calls the function for parts of 32 bytes at most that do not cross a multiple of 32.
fn chunks(start: u64, contents: &[u8], mut each: impl FnMut(u64, &[u8])) {
    let mut address = start;
    let mut rest = contents;
    while !rest.is_empty() {
        let (part, tail) = rest.split_at(
            rest.len()
                .min(32usize.wrapping_sub((address & 31) as usize)),
        );
        each(address, part);
        address = address.wrapping_add(part.len() as u64);
        rest = tail;
    }
}

/// Finds the end of an expression in parentheses. Returns the place after the parenthesis.
fn closing(cx: &mut Core, text: &[u8]) -> Result<Option<usize>, Halt> {
    let mut depth = 1u32;
    let mut place = 0usize;
    loop {
        let special = |c: &u8| matches!(c, b'(' | b')' | b'\'' | b'"');
        let rest = from(text, place);
        place = place.wrapping_add(rest.iter().position(special).unwrap_or(rest.len()));
        if at(text, place) == b'(' {
            place = place.wrapping_add(1);
            depth = depth.wrapping_add(1);
        }
        if at(text, place) == b')' {
            place = place.wrapping_add(1);
            depth = depth.wrapping_sub(1);
            if depth == 0 {
                return Ok(Some(place));
            }
        }
        let quote = at(text, place);
        if quote == b'"' || quote == b'\'' {
            let rest = from(text, place.wrapping_add(1));
            let Some(length) = rest.iter().position(|&c| c == quote) else {
                cx.nonfatal("invalid syntax in `section' directive")?;
                return Ok(None);
            };
            place = place.wrapping_add(length).wrapping_add(2);
        }
        if place >= text.len() {
            cx.nonfatal("expecting `)'")?;
            return Ok(None);
        }
    }
}

impl Bin {
    pub(super) fn new(kind: BinKind) -> Bin {
        Bin {
            kind,
            sections: Vec::new(),
            head: None,
            by_name: HashMap::new(),
            by_index: HashMap::new(),
            relocs: Vec::new(),
            labels: Vec::new(),
            labels_defined: false,
            origin: 0,
            origin_defined: false,
            map_control: 0,
            map_file: None,
        }
    }

    /// The numbers of the sections in the order of the list.
    fn order(&self) -> Vec<usize> {
        let next = |&number: &usize| self.sections.get(number)?.next;
        std::iter::successors(self.head, next)
            .take(self.sections.len())
            .collect()
    }

    fn in_order(&self) -> impl Iterator<Item = &Section> {
        self.order()
            .into_iter()
            .filter_map(|number| self.sections.get(number))
    }

    fn next(&self, number: usize) -> Option<usize> {
        self.sections.get(number)?.next
    }

    fn get(&self, link: Link) -> Option<usize> {
        match link {
            Link::Head => self.head,
            Link::After(number) => self.next(number),
        }
    }

    fn set(&mut self, link: Link, target: Option<usize>) {
        match link {
            Link::Head => self.head = target,
            Link::After(number) => {
                if let Some(section) = self.sections.get_mut(number) {
                    section.next = target;
                }
            }
        }
    }

    fn add_section(&mut self, name: &[u8], start_index: i32, vstart_index: i32) -> usize {
        let number = self.sections.len();
        let prev = number.checked_sub(1);
        self.sections.push(Section {
            name: name.to_vec(),
            start_index,
            vstart_index,
            prev,
            ..Section::default()
        });
        self.by_name.insert(name.to_vec(), number);
        self.by_index.insert(start_index, number);
        self.by_index.insert(vstart_index, number);
        self.set(prev.map_or(Link::Head, Link::After), Some(number));
        number
    }

    fn by_index(&self, index: i32) -> Option<&Section> {
        self.sections.get(*self.by_index.get(&index)?)
    }

    /// The address of a segment, or zero for a segment of something else.
    fn address(&self, index: i32) -> u64 {
        self.by_index(index).map_or(0, |section| {
            if index == section.start_index {
                section.start
            } else {
                section.vstart
            }
        })
    }

    fn read_attribute(&mut self, cx: &mut Core, line: &mut &[u8]) -> Result<Read, Halt> {
        let text = skip_spaces(line);
        *line = text;
        for (name, attribute) in [
            ("follows=", Attribute::Follows),
            ("vfollows=", Attribute::Vfollows),
            ("nobits", Attribute::Nobits),
            ("progbits", Attribute::Progbits),
        ] {
            let end = at(text, name.len());
            let ends = name.ends_with('=') || end == 0 || is_space(end);
            if starts_with_nocase(text, name) && ends {
                *line = from(text, name.len());
                return Ok(Read::Attribute(attribute));
            }
        }
        let names = ["align=", "start=", "vstart=", "valign="];
        let Some(name) = names
            .into_iter()
            .find(|name| starts_with_nocase(text, name))
        else {
            return Ok(Read::Unknown);
        };

        let text = from(text, name.len());
        let expression;
        if at(text, 0) == b'(' {
            let text = from(text, 1);
            let Some(end) = closing(cx, text)? else {
                *line = &[];
                return Ok(Read::Bad);
            };
            expression = upto(text, end.wrapping_sub(1));
            *line = from(text, end);
        } else {
            let end = word_end(text);
            expression = upto(text, end);
            *line = from(text, end.wrapping_add(1));
        }
        if expression.is_empty() {
            cx.warn(
                WARN_OTHER,
                "No value given to attribute in `section' directive",
            )?;
            return Ok(Read::Bad);
        }
        cx.scan.reset(expression);
        let mut tv = TokenVal::invalid();
        let Some(value) = cx.evaluate(self, &mut tv, &mut 0, true, None)? else {
            cx.nonfatal("Invalid attribute value specified in `section' directive.")?;
            return Ok(Read::Bad);
        };
        if !is_really_simple(&value) {
            cx.nonfatal("section attribute value must be a critical expression")?;
            return Ok(Read::Bad);
        }
        let value = reloc_value(&value).unsigned();
        Ok(Read::Attribute(match name {
            "align=" => Attribute::Align(value),
            "start=" => Attribute::Start(value),
            "vstart=" => Attribute::Vstart(value),
            _ => Attribute::Valign(value),
        }))
    }

    fn assign_attributes(&mut self, cx: &mut Core, number: usize, text: &[u8]) -> Result<(), Halt> {
        let tail = std::mem::take(&mut cx.directive_tail);
        let mut tail = tail.as_slice();
        let mut line = text;
        loop {
            let attribute = match self.read_attribute(cx, &mut line)? {
                Read::Attribute(attribute) => attribute,
                Read::Bad => continue,
                Read::Unknown if line.is_empty() => return Ok(()),
                Read::Unknown => {
                    let end = word_end(line);
                    let name = upto(line, end);
                    line = from(line, end.wrapping_add(1));
                    let msg = bfmt!("ignoring unknown section attribute: \"", name, "\"");
                    cx.warn(WARN_OTHER, msg)?;
                    continue;
                }
            };
            if let Some(section) = self.sections.get_mut(number) {
                assign(cx, section, &attribute, &mut line, &mut tail)?;
            }
        }
    }

    fn define_section_labels(&mut self, cx: &mut Core) -> Result<(), Halt> {
        if self.labels_defined {
            return Ok(());
        }
        let names = self.sections.iter();
        let names: Vec<_> = names
            .map(|section| {
                (
                    section.name.clone(),
                    section.start_index,
                    section.vstart_index,
                )
            })
            .collect();
        for (name, start, vstart) in names {
            cx.define_label(self, &bfmt!("section.", name, ".start"), start, 0, false)?;
            cx.define_label(self, &bfmt!("section.", name, ".vstart"), vstart, 0, false)?;
        }
        self.labels_defined = true;
        Ok(())
    }

    fn org(&mut self, cx: &mut Core, value: &[u8]) -> Result<DirResult, Halt> {
        cx.scan.reset(value);
        let mut tv = TokenVal::invalid();
        let Some(value) = cx.evaluate(self, &mut tv, &mut 0, true, None)? else {
            cx.nonfatal("No or invalid offset specified in ORG directive.")?;
            return Ok(DirResult::Error);
        };
        if !is_really_simple(&value) {
            cx.nonfatal("ORG value must be a critical expression")?;
            return Ok(DirResult::Error);
        }
        let value = reloc_value(&value).unsigned();
        if self.origin_defined && value != self.origin {
            cx.nonfatal("program origin redefined")?;
            return Ok(DirResult::Error);
        }
        self.origin = value;
        self.origin_defined = true;
        Ok(DirResult::Ok)
    }

    fn map(&mut self, cx: &mut Core, value: &[u8]) -> Result<(), Halt> {
        const SECTIONS: u32 = MAP_ORIGIN | MAP_SUMMARY | MAP_SECTIONS;
        let blank = |&c: &u8| c == b' ' || c == b'\t';
        let start = value.iter().position(|c| !blank(c)).unwrap_or(value.len());
        let mut rest = from(value, start);
        while !rest.is_empty() {
            let end = blank_end(rest);
            let word = upto(rest, end);
            rest = from(rest, end.wrapping_add(1));
            match word.to_ascii_lowercase().as_slice() {
                b"all" => self.map_control |= SECTIONS | MAP_SYMBOLS,
                b"brief" => self.map_control |= MAP_ORIGIN | MAP_SUMMARY,
                b"sections" | b"segments" => self.map_control |= SECTIONS,
                b"symbols" => self.map_control |= MAP_SYMBOLS,
                _ if self.map_file.is_some() => {
                    cx.warn(WARN_OTHER, "map file already specified")?;
                }
                b"stdout" => self.map_file = Some(MapFile::Stdout),
                b"stderr" => self.map_file = Some(MapFile::Stderr),
                _ => {
                    if cx.host.open(word).is_err() {
                        cx.nonfatal(bfmt!("unable to open map file `", word, "'"))?;
                        self.map_control = 0;
                        return Ok(());
                    }
                    self.map_file = Some(MapFile::Path(word.to_vec()));
                }
            }
        }
        if self.map_control == 0 {
            self.map_control = MAP_ORIGIN | MAP_SUMMARY;
        }
        self.map_file.get_or_insert(MapFile::Stdout);
        Ok(())
    }

    /// Takes sections without contents out of the list and returns them.
    fn split_nobits(&mut self, cx: &mut Core) -> Result<Vec<usize>, Halt> {
        let mut nobits = Vec::new();
        let mut last = self.head;
        for number in self.order().into_iter().skip(1) {
            let Some(section) = self.sections.get_mut(number) else {
                continue;
            };
            if section.has(TYPE_PROGBITS) {
                last = Some(number);
                continue;
            }
            if section.has(START_DEFINED | ALIGN_DEFINED | FOLLOWS_DEFINED) {
                if section.has(VSTART_DEFINED | VALIGN_DEFINED | VFOLLOWS_DEFINED) {
                    return Err(cx.fatal(bfmt!(
                        "cannot mix real and virtual attributes in nobits section (",
                        section.name,
                        ")"
                    )));
                }
                if section.has(START_DEFINED) {
                    section.vstart = section.start;
                    section.flags |= VSTART_DEFINED;
                }
                if section.has(ALIGN_DEFINED) {
                    section.valign = section.align;
                    section.flags |= VALIGN_DEFINED;
                }
                if section.has(FOLLOWS_DEFINED) {
                    section.vfollows = section.follows.clone();
                    section.flags |= VFOLLOWS_DEFINED;
                    section.flags &= !FOLLOWS_DEFINED;
                }
            }
            if section.has(VSTART_DEFINED) {
                section.start = section.vstart;
                section.flags |= START_DEFINED;
            }
            let next = section.next.take();
            nobits.push(number);
            self.set(last.map_or(Link::Head, Link::After), next);
        }
        Ok(nobits)
    }

    /// Whether the section after this one belongs somewhere else.
    fn next_is_misplaced(&self, number: usize) -> bool {
        let section = self.sections.get(number);
        let next = self.next(number).and_then(|next| self.sections.get(next));
        section.zip(next).is_some_and(|(section, next)| {
            next.has(FOLLOWS_DEFINED) && next.follows != section.name
        })
    }

    /// Moves groups of sections after the sections that they follow.
    fn sort_follows(&mut self, cx: &mut Core) -> Result<(), Halt> {
        // The number of moves has a limit.
        let count = self.sections.len();
        let mut moves = count.saturating_mul(count).saturating_add(16);
        // A move looks at the names of all sections.
        let names = self.sections.iter();
        let names = names.map(|section| section.name.len().saturating_add(section.follows.len()));
        let work = count.saturating_add(names.fold(0, usize::saturating_add) >> 6);
        let mut group_link = Link::Head;
        let mut scan = self.head;
        while let Some(mut group) = scan {
            cx.meter.step(work);
            cx.check_budget()?;
            if !self
                .sections
                .get(group)
                .is_some_and(|section| section.has(FOLLOWS_DEFINED))
            {
                while self.next(group).is_some() && !self.next_is_misplaced(group) {
                    group = self.next(group).unwrap_or(group);
                }
                let Some(next) = self.next(group) else {
                    break;
                };
                group_link = Link::After(group);
                group = next;
            }
            let Some(leader) = self.sections.get(group) else {
                break;
            };
            let target = self.order().into_iter().find(|&number| {
                let section = self.sections.get(number);
                section.is_some_and(|section| section.name == leader.follows)
            });
            let found = target.and_then(|number| Some((number, self.sections.get(number)?)));
            let Some((target, section)) = found else {
                return Err(cx.fatal(bfmt!(
                    "section ",
                    leader.name,
                    " follows an invalid or unknown section (",
                    leader.follows,
                    ")"
                )));
            };
            if target == group {
                return Err(cx.fatal(bfmt!("section ", section.name, " is self following")));
            }
            let next = section.next.and_then(|next| self.sections.get(next));
            if let Some(next) = next.filter(|next| next.follows(&section.name)) {
                return Err(cx.fatal(bfmt!(
                    "sections ",
                    leader.name,
                    " and ",
                    next.name,
                    " can't both follow section ",
                    section.name
                )));
            }
            moves = moves.saturating_sub(1);
            if moves == 0 {
                return Err(cx.fatal("circular follows path detected"));
            }

            let mut last = group;
            let mut end = self.next(group);
            while let Some(number) = end.filter(|&number| number != target) {
                if self
                    .sections
                    .get(number)
                    .is_some_and(|section| section.has(START_DEFINED))
                {
                    break;
                }
                let misplaced = self.next_is_misplaced(number);
                last = number;
                end = self.next(number);
                if misplaced {
                    break;
                }
            }
            self.set(Link::After(last), self.next(target));
            self.set(Link::After(target), Some(group));
            self.set(group_link, end);
            scan = end;
        }
        Ok(())
    }

    /// Sorts groups of sections by the addresses that the source gives them.
    fn sort_starts(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let start = |bin: &Bin, number: usize| {
            let section = bin.sections.get(number)?;
            section.has(START_DEFINED).then_some(section.start)
        };
        let mut scan = self.head.take();
        while let Some(group) = scan {
            let address = self.sections.get(group).map_or(0, |section| section.start);
            let mut link = Link::Head;
            let mut steps = 1usize;
            while let Some(number) = self.get(link) {
                steps = steps.wrapping_add(1);
                if start(self, number).is_some_and(|start| address < start) {
                    break;
                }
                link = Link::After(number);
            }
            let target = self.get(link);
            let mut last = group;
            while let Some(number) = self.next(last) {
                if start(self, number).is_some() {
                    break;
                }
                last = number;
            }
            scan = self.next(last);
            self.set(link, Some(group));
            self.set(Link::After(last), target);
            cx.meter.step(steps);
            cx.check_budget()?;
        }
        Ok(())
    }

    /// Gives a start to the first section.
    fn place_first(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let (origin, defined) = (self.origin, self.origin_defined);
        let Some(first) = self.head.and_then(|head| self.sections.get_mut(head)) else {
            return Ok(());
        };
        let fixed = first.has(START_DEFINED);
        if !defined {
            if !fixed {
                first.start = 0;
            }
            self.origin = first.start;
        } else if !fixed {
            let aligned = first.has(ALIGN_DEFINED);
            first.start = if aligned {
                align(origin, first.align)
            } else {
                origin
            };
        } else if first.start < origin {
            let msg = bfmt!("section ", first.name, " begins before program origin");
            return Err(cx.fatal(msg));
        }
        first.flags |= START_DEFINED;
        Ok(())
    }

    fn compute_starts(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.place_first(cx)?;
        let origin = self.origin;
        let order = self.order();
        let mut end = self
            .head
            .and_then(|head| self.sections.get(head))
            .map_or(0, |s| s.start);
        // The next section with an address of its own, by its place in the order.
        let mut fixed = Some(0);
        let mut last = None;
        for (place, &number) in order.iter().enumerate() {
            if fixed == Some(place) {
                let mut later = order.iter().enumerate().skip(place.wrapping_add(1));
                fixed = later
                    .find(|&(_, &number)| {
                        let section = self.sections.get(number);
                        section.is_some_and(|s| s.length != 0 && s.has(START_DEFINED))
                    })
                    .map(|(place, _)| place);
            }
            let next = fixed.and_then(|place| order.get(place).copied());
            let next = next.and_then(|next| Some((next, self.sections.get(next)?.start)));
            let Some(section) = self.sections.get_mut(number) else {
                continue;
            };
            if !section.has(START_DEFINED) {
                if !section.has(ALIGN_DEFINED) {
                    section.align = 4;
                }
                section.start = align(end, section.align);
                section.flags |= ALIGN_DEFINED | START_DEFINED;
            }
            if !section.has(VSTART_DEFINED | VFOLLOWS_DEFINED) {
                section.vstart = if section.has(VALIGN_DEFINED) {
                    align(end, section.valign)
                } else {
                    section.start
                };
                section.flags |= VSTART_DEFINED;
            }
            if section.start < end {
                continue;
            }
            end = section.start.wrapping_add(section.length);
            let begin = section.start;
            let own = self.sections.get(number).map_or(&[][..], |s| &s.name);
            if let Some((next, start)) = next {
                let name = self.sections.get(next).map_or(&[][..], |s| &s.name);
                if start < origin {
                    let msg = bfmt!("section ", name, " beings before program origin");
                    return Err(cx.fatal(msg));
                }
                if begin > start {
                    let last = last.and_then(|last| self.sections.get(last));
                    let last_name = last.map_or(&[][..], |s: &Section| &s.name);
                    return Err(cx.fatal(bfmt!(
                        "sections ",
                        last_name,
                        " ~ ",
                        own,
                        " and ",
                        name,
                        " overlap!"
                    )));
                }
                if end > start {
                    let msg = bfmt!("sections ", own, " and ", name, " overlap!");
                    return Err(cx.fatal(msg));
                }
            }
            last = Some(number);
        }
        Ok(())
    }

    fn compute_vstarts(&mut self, cx: &mut Core, nobits: &[usize]) -> Result<(), Halt> {
        let mut last = self.order().last().copied();
        let last_progbits = last;
        for &number in nobits {
            self.set(last.map_or(Link::Head, Link::After), Some(number));
            last = Some(number);
        }
        let mut waiting = self.order();
        loop {
            let before = waiting.len();
            let mut left = Vec::new();
            for number in waiting {
                let Some(section) = self.sections.get(number) else {
                    continue;
                };
                cx.meter.compare(1, section.vfollows.len());
                if section.has(VSTART_DEFINED) {
                    continue;
                }
                let target = if section.has(VFOLLOWS_DEFINED) {
                    let target = self.by_name.get(&section.vfollows);
                    if target.is_none() {
                        return Err(cx.fatal(bfmt!(
                            "section ",
                            section.name,
                            " vfollows unknown section (",
                            section.vfollows,
                            ")"
                        )));
                    }
                    target.copied()
                } else {
                    section.prev.or(last_progbits)
                };
                let target = target.and_then(|target| self.sections.get(target));
                let end = target
                    .filter(|target| target.has(VSTART_DEFINED))
                    .map(|target| target.vstart.wrapping_add(target.length));
                let Some((end, section)) = end.zip(self.sections.get_mut(number)) else {
                    left.push(number);
                    continue;
                };
                if !section.has(VALIGN_DEFINED) {
                    section.valign = 4;
                }
                section.vstart = align(end, section.valign);
                section.flags |= VALIGN_DEFINED | VSTART_DEFINED;
                if section.has(TYPE_NOBITS) {
                    section.start = section.vstart;
                }
            }
            if left.is_empty() {
                return Ok(());
            }
            if left.len() == before {
                for number in left {
                    if let Some(section) = self.sections.get(number) {
                        let name = &section.name;
                        cx.nonfatal(bfmt!("cannot compute vstart for section ", name))?;
                    }
                }
                return Err(cx.fatal("circular vfollows path detected"));
            }
            cx.check_budget()?;
            waiting = left;
        }
    }

    fn apply_relocs(&mut self) {
        for reloc in std::mem::take(&mut self.relocs) {
            let add = self.address(reloc.add);
            let delta = add.wrapping_sub(self.address(reloc.subtract));
            let section = self.sections.get_mut(reloc.section);
            let bytes = section
                .and_then(|section| section.contents.get_mut(reloc.position..))
                .and_then(|bytes| bytes.get_mut(..reloc.bytes));
            if let Some(bytes) = bytes {
                let mut value = [0; 8];
                value
                    .iter_mut()
                    .zip(&*bytes)
                    .for_each(|(to, from)| *to = *from);
                let value = u64::from_le_bytes(value).wrapping_add(delta).to_le_bytes();
                bytes
                    .iter_mut()
                    .zip(value)
                    .for_each(|(to, from)| *to = from);
            }
        }
    }

    /// The sections that go into the file.
    fn written(&self) -> impl Iterator<Item = &Section> {
        self.in_order().filter(|section| section.is_written())
    }

    fn write_bin(&mut self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        let mut address = self.origin;
        for number in self.order() {
            let section = self.sections.get_mut(number);
            let Some(section) = section.filter(|section| section.is_written()) else {
                continue;
            };
            let Some(gap) = section.start.checked_sub(address) else {
                let msg =
                    "assertion addr <= s->start failed in do_output_bin at output/outbin.c:1378";
                return Err(cx.panic(msg));
            };
            // The number of zeros has a sign, and a negative one writes none.
            if i64::try_from(gap).is_ok() {
                cx.grow(out, gap)?;
            }
            if out.is_empty() {
                // The contents can be large, so they move without a copy.
                cx.meter.add(section.contents.len() as u64);
                cx.check_budget()?;
                *out = std::mem::take(&mut section.contents);
            } else {
                cx.append(out, &section.contents)?;
            }
            address = section.start.wrapping_add(section.length);
        }
        Ok(())
    }

    /// The records are text with more than two characters for a byte.
    fn count_records(&self, cx: &mut Core) -> Result<(), Halt> {
        for section in self.written() {
            cx.meter
                .add((section.contents.len() as u64).saturating_mul(3));
        }
        cx.check_budget()
    }

    fn write_ith(&self, out: &mut Vec<u8>) {
        let mut current = 0;
        for section in self.written() {
            chunks(section.start, &section.contents, |address, data| {
                let high = address >> 16;
                if high != current {
                    ith_record(out, 0, 4, &(high as u16).to_be_bytes());
                    current = high;
                }
                ith_record(out, address as u16, 0, data);
            });
        }
        ith_record(out, 0, 1, &[]);
    }

    fn write_srec(&self, out: &mut Vec<u8>) {
        let last = |section: &Section| section.start.wrapping_add(section.length).wrapping_sub(1);
        let (size, data_kind, end_kind) = match self.written().map(last).max().unwrap_or(0) {
            0..=0xffff => (2, b'1', b'9'),
            0x1_0000..=0xff_ffff => (3, b'2', b'8'),
            _ => (4, b'3', b'7'),
        };
        srecord(out, 2, 0, b'0', &[]);
        for section in self.written() {
            chunks(section.start, &section.contents, |address, data| {
                srecord(out, size, address as u32, data_kind, data);
            });
        }
        srecord(out, size, 0, end_kind, &[]);
    }

    /// Adds the map to `text`. A failed assertion leaves the part before it there.
    fn map_text(&self, cx: &mut Core, text: &mut Vec<u8>) -> Result<(), Vec<u8>> {
        let source = cx.cmd.inname.clone().unwrap_or_default();
        let output = cx.cmd.outname.clone().unwrap_or_default();
        text.extend(bfmt!("\n", heading(b"- NASM Map file", 63)));
        text.extend(bfmt!(
            "Source file:  ",
            source,
            "\nOutput file:  ",
            output,
            "\n\n"
        ));
        if self.map_control & MAP_ORIGIN != 0 {
            text.extend(heading(b"-- Program origin", 61));
            text.extend(format!("{:08X}\n\n", self.origin).bytes());
        }
        if self.map_control & MAP_SUMMARY != 0 {
            text.extend(heading(b"-- Sections (summary)", 57));
            text.extend(b"Vstart            Start             Stop              ");
            text.extend(b"Length    Class     Name\n");
            for section in self.in_order() {
                let (start, length) = (section.start, section.length);
                let end = start.wrapping_add(length);
                let vstart = section.vstart;
                let numbers = format!("{vstart:16X}  {start:16X}  {end:16X}  {length:08X}  ");
                let progbits = section.has(TYPE_PROGBITS);
                let class = if progbits { "progbits  " } else { "nobits    " };
                text.extend(bfmt!(numbers, class, section.name, "\n"));
            }
            text.push(b'\n');
        }
        if self.map_control & MAP_SECTIONS != 0 {
            text.extend(heading(b"-- Sections (detailed)", 56));
            for section in self.in_order() {
                section.details(text);
            }
        }
        if self.map_control & MAP_SYMBOLS != 0 {
            self.map_symbols(cx, text)?;
        }
        Ok(())
    }

    fn map_symbols(&self, cx: &mut Core, text: &mut Vec<u8>) -> Result<(), Vec<u8>> {
        // The table has the labels with their prefixes, and the lists have them without.
        let mut offset = |label: &[u8], line: u32| match cx.lookup_label(label) {
            Some((_, _, offset)) => Ok(offset.unsigned()),
            None => Err(bfmt!(
                "assertion found_label != LBL_none failed in bin_cleanup at output/outbin.c:",
                line
            )),
        };
        text.extend(heading(b"-- Symbols", 68));
        if !self.labels.is_empty() {
            text.extend(heading(b"---- No Section", 63));
            text.extend(b"Value     Name\n");
            for label in &self.labels {
                let value = format!("{:08X}  ", offset(label, 630)?);
                text.extend(bfmt!(value, label, "\n"));
            }
            text.extend(b"\n\n");
        }
        for section in self.in_order().filter(|section| !section.labels.is_empty()) {
            text.extend(section_heading(&section.name));
            text.extend(b"Real              Virtual           Name\n");
            for label in &section.labels {
                let offset = offset(label, 643)?;
                let start = section.start.wrapping_add(offset);
                let vstart = section.vstart.wrapping_add(offset);
                text.extend(bfmt!(format!("{start:16X}  {vstart:16X}  "), label, "\n"));
            }
            text.push(b'\n');
        }
        Ok(())
    }

    fn check_segment(&self, cx: &mut Core, segment: i32) -> Result<i32, Halt> {
        if segment == NO_SEG || self.by_index.contains_key(&segment) {
            return Ok(segment);
        }
        let kind = if segment & 1 != 0 {
            "segment base"
        } else {
            "external"
        };
        cx.nonfatal(bfmt!(
            "binary output format does not support ",
            kind,
            " references"
        ))?;
        Ok(NO_SEG)
    }
}

impl Section {
    fn details(&self, text: &mut Vec<u8>) {
        let number = |flag, value: u64| {
            if self.has(flag) {
                format!("{value:16X}").into_bytes()
            } else {
                NOT_DEFINED.into()
            }
        };
        let name = |flag, value: &Vec<u8>| {
            if self.has(flag) {
                value.clone()
            } else {
                NOT_DEFINED.into()
            }
        };
        text.extend(section_heading(&self.name));
        text.extend(bfmt!(
            "class:     ",
            if self.has(TYPE_PROGBITS) {
                "progbits"
            } else {
                "nobits"
            },
            format!(
                "\nlength:    {:16X}\nstart:     {:16X}",
                self.length, self.start
            ),
            "\nalign:     ",
            number(ALIGN_DEFINED, self.align),
            "\nfollows:   ",
            name(FOLLOWS_DEFINED, &self.follows),
            format!("\nvstart:    {:16X}", self.vstart),
            "\nvalign:    ",
            number(VALIGN_DEFINED, self.valign),
            "\nvfollows:  ",
            name(VFOLLOWS_DEFINED, &self.vfollows),
            "\n\n"
        ));
    }
}

/// Takes the name of a section after `follows=`.
fn section_name<'a>(line: &mut &'a [u8], tail: &mut &'a [u8]) -> Vec<u8> {
    let end = blank_end(line);
    let name = upto(line, end).to_vec();
    *line = if end == line.len() {
        // The rest is what follows the bracket.
        std::mem::take(tail)
    } else {
        from(line, end.wrapping_add(1))
    };
    name
}

/// Counts the memory of a name that takes the place of another one.
fn keep_longer(cx: &mut Core, old: &[u8], new: &[u8]) {
    let added = new.len().saturating_sub(old.len());
    cx.meter.keep(added.saturating_mul(2));
}

/// Gives an attribute to a section.
fn assign<'a>(
    cx: &mut Core,
    section: &mut Section,
    attribute: &Attribute,
    line: &mut &'a [u8],
    tail: &mut &'a [u8],
) -> Result<(), Halt> {
    match *attribute {
        Attribute::Nobits => {
            if section.has(TYPE_PROGBITS) {
                return cx.nonfatal("attempt to change section type from progbits to nobits");
            }
            section.flags |= TYPE_DEFINED | TYPE_NOBITS;
        }
        Attribute::Progbits => {
            if section.has(TYPE_NOBITS) {
                return cx.nonfatal("attempt to change section type from nobits to progbits");
            }
            section.flags |= TYPE_DEFINED | TYPE_PROGBITS;
        }
        Attribute::Align(value) => {
            if !value.is_power_of_two() {
                return cx.nonfatal("argument to `align' is not a power of two");
            }
            let old = if section.has(ALIGN_DEFINED) {
                section.align
            } else {
                0
            };
            let value = value.max(old);
            if section.has(START_DEFINED) && section.start & value.wrapping_sub(1) != 0 {
                return cx.nonfatal("`align' value conflicts with section start address");
            }
            section.align = value;
            section.flags |= ALIGN_DEFINED;
        }
        Attribute::Valign(value) => {
            if !value.is_power_of_two() {
                return cx.nonfatal("argument to `valign' is not a power of two");
            }
            let old = if section.has(VALIGN_DEFINED) {
                section.valign
            } else {
                0
            };
            let value = value.max(old);
            if section.has(VSTART_DEFINED) && section.vstart & value.wrapping_sub(1) != 0 {
                return cx.nonfatal("`valign' value conflicts with `vstart' address");
            }
            section.valign = value;
            section.flags |= VALIGN_DEFINED;
        }
        Attribute::Start(value) => {
            if section.has(FOLLOWS_DEFINED) {
                return cx.nonfatal("cannot combine `start' and `follows' section attributes");
            }
            if section.has(START_DEFINED) && value != section.start {
                return cx.nonfatal("section start address redefined");
            }
            section.start = value;
            section.flags |= START_DEFINED;
            if section.has(ALIGN_DEFINED) {
                section.flags &= !ALIGN_DEFINED;
                if value & section.align.wrapping_sub(1) != 0 {
                    cx.nonfatal("`start' address conflicts with section alignment")?;
                }
            }
        }
        Attribute::Vstart(value) => {
            if section.has(VFOLLOWS_DEFINED) {
                return cx.nonfatal("cannot combine `vstart' and `vfollows' section attributes");
            }
            if section.has(VSTART_DEFINED) && value != section.vstart {
                return cx.nonfatal("section virtual start address (vstart) redefined");
            }
            section.vstart = value;
            section.flags |= VSTART_DEFINED;
            if section.has(VALIGN_DEFINED) {
                section.flags &= !VALIGN_DEFINED;
                if value & section.valign.wrapping_sub(1) != 0 {
                    cx.nonfatal("`vstart' address conflicts with `valign' value")?;
                }
            }
        }
        Attribute::Follows => {
            if blank_end(line) == 0 {
                return cx.nonfatal("expecting section name for `follows' attribute");
            }
            let name = section_name(line, tail);
            keep_longer(cx, &section.follows, &name);
            section.follows = name;
            if section.has(START_DEFINED) {
                cx.nonfatal("cannot combine `start' and `follows' section attributes")?;
            }
            section.flags |= FOLLOWS_DEFINED;
        }
        Attribute::Vfollows => {
            if section.has(VSTART_DEFINED) {
                return cx.nonfatal("cannot combine `vstart' and `vfollows' section attributes");
            }
            if blank_end(line) == 0 {
                return cx.nonfatal("expecting section name for `vfollows' attribute");
            }
            let name = section_name(line, tail);
            keep_longer(cx, &section.vfollows, &name);
            section.vfollows = name;
            section.flags |= VFOLLOWS_DEFINED;
        }
    }
    Ok(())
}

impl Backend for Bin {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let start = cx.seg_alloc();
        let vstart = cx.seg_alloc();
        let number = self.add_section(b".text", start, vstart);
        if let Some(section) = self.sections.get_mut(number) {
            section.flags = TYPE_DEFINED | TYPE_PROGBITS;
        }
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let name = &symbol.name;
        if symbol.special.is_some() {
            cx.nonfatal("binary format does not support any special symbol types")
        } else if name.starts_with(b"..") && name.get(2) != Some(&b'@') {
            cx.nonfatal(bfmt!("unrecognised special symbol `", name, "'"))
        } else if symbol.kind == SymbolKind::Common {
            cx.nonfatal("binary output format does not support common variables")
        } else {
            let number = self.by_index.get(&symbol.segment);
            let section = number.and_then(|&number| self.sections.get_mut(number));
            let labels = section.map_or(&mut self.labels, |section| &mut section.labels);
            labels.push(name.clone());
            Ok(())
        }
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        if data.wrt != NO_SEG {
            cx.nonfatal("WRT not supported by binary output format")?;
        }
        let reserve = matches!(data.kind, LegacyKind::Reserve);
        let number = self.by_index.get(&data.segto).copied();
        let section = number.and_then(|number| Some((number, self.sections.get_mut(number)?)));
        let Some((number, section)) = section else {
            return Err(cx.panic("code directed to nonexistent segment?"));
        };
        if !section.has(TYPE_DEFINED) {
            section.flags |= TYPE_DEFINED;
            section.flags |= if reserve { TYPE_NOBITS } else { TYPE_PROGBITS };
        }
        let progbits = section.has(TYPE_PROGBITS);
        let length = section.length;
        if section.has(TYPE_NOBITS) && !reserve {
            let msg = "attempt to initialize memory in a nobits section: ignored";
            cx.warn(WARN_OTHER, msg)?;
        }

        let size = usize::try_from(data.size).unwrap_or(usize::MAX);
        let (value, add, subtract) = match data.kind {
            LegacyKind::Raw(bytes) => {
                if progbits {
                    if let Some(section) = self.sections.get_mut(number) {
                        cx.append(&mut section.contents, bytes)?;
                    }
                }
                (None, NO_SEG, NO_SEG)
            }
            LegacyKind::Reserve => {
                if progbits {
                    if let Some(section) = self.sections.get_mut(number) {
                        let name = &section.name;
                        let msg = bfmt!(
                            "uninitialized space declared in ",
                            name,
                            " section: zeroing"
                        );
                        cx.warn(WARN_ZEROING, msg)?;
                        cx.grow(&mut section.contents, data.size)?;
                    }
                }
                (None, NO_SEG, NO_SEG)
            }
            LegacyKind::Address { .. } => {
                let segment = self.check_segment(cx, data.segment)?;
                (Some(data.address), segment, NO_SEG)
            }
            LegacyKind::Relative { distance } => {
                let segment = self.check_segment(cx, data.segment)?;
                let value = data.address.wrapping_sub(distance);
                let value = value.wrapping_sub(length.signed());
                (Some(value), segment, data.segto)
            }
        };
        if let Some(section) = self.sections.get_mut(number) {
            if progbits {
                if let Some(value) = value {
                    if add != NO_SEG || subtract != NO_SEG {
                        self.relocs.push(Reloc {
                            section: number,
                            position: section.contents.len(),
                            bytes: size,
                            add,
                            subtract,
                        });
                    }
                    let value = value.to_le_bytes();
                    section.contents.extend_from_slice(upto(&value, size));
                }
            }
            section.length = length.wrapping_add(data.size);
        }
        Ok(())
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        let first = cx.pass == Pass::First;
        let Some(text) = name else {
            self.origin_defined = false;
            for section in &mut self.sections {
                section.flags &= !(START_DEFINED | VSTART_DEFINED | ALIGN_DEFINED | VALIGN_DEFINED);
            }
            if !first {
                self.define_section_labels(cx)?;
            }
            *bits = 16;
            return Ok(self
                .sections
                .first()
                .map_or(NO_SEG, |text| text.vstart_index));
        };
        let end = word_end(text);
        let name = upto(text, end);
        let number = if let Some(&number) = self.by_name.get(name) {
            number
        } else {
            let vstart = cx.seg_alloc();
            let start = cx.seg_alloc();
            cx.meter.keep(name.len().saturating_mul(2));
            let number = self.add_section(name, start, vstart);
            if let Some(section) = self.sections.get_mut(number) {
                if name == b".data" {
                    section.flags |= TYPE_DEFINED | TYPE_PROGBITS;
                } else if name == b".bss" {
                    section.flags |= TYPE_DEFINED | TYPE_NOBITS;
                    section.prev = None;
                }
            }
            number
        };
        if !first {
            self.assign_attributes(cx, number, from(text, end.wrapping_add(1)))?;
        }
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(NO_SEG);
        };
        if !first && !section.has(TYPE_DEFINED) {
            section.flags |= TYPE_DEFINED | TYPE_PROGBITS;
        }
        Ok(section.vstart_index)
    }

    fn sectalign(&mut self, _cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        let number = self.by_index.get(&segment);
        let section = number.and_then(|&number| self.sections.get_mut(number));
        if let Some(section) = section.filter(|_| align.is_power_of_two()) {
            section.align = section.align.max(u64::from(align));
            section.flags |= ALIGN_DEFINED;
        }
        Ok(())
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        match (directive, value) {
            (Directive::D_ORG, Some(value)) => return self.org(cx, value),
            (Directive::D_MAP, Some(value)) if cx.pass == Pass::First => self.map(cx, value)?,
            (Directive::D_ORG | Directive::D_MAP, _) => {}
            _ => return Ok(DirResult::Unknown),
        }
        Ok(DirResult::Ok)
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let nobits = self.split_nobits(cx)?;
        self.sort_follows(cx)?;
        self.sort_starts(cx)?;
        self.compute_starts(cx)?;
        self.compute_vstarts(cx, &nobits)?;
        self.apply_relocs();

        let mut out = cx.take_out();
        let result = match self.kind {
            BinKind::Bin => self.write_bin(cx, &mut out),
            BinKind::Ith => {
                let result = self.count_records(cx);
                if result.is_ok() {
                    self.write_ith(&mut out);
                }
                result
            }
            BinKind::Srec => {
                let result = self.count_records(cx);
                if result.is_ok() {
                    self.write_srec(&mut out);
                }
                result
            }
        };
        cx.out = Some(out);
        result?;

        if self.map_control != 0 {
            let mut text = Vec::new();
            let result = self.map_text(cx, &mut text);
            match &self.map_file {
                Some(MapFile::Stderr) => cx.host.stderr(&text),
                Some(MapFile::Path(path)) => {
                    // A map file that cannot be written gives no message.
                    let _ = cx.host.write(path, &text);
                }
                _ => cx.host.stdout(&text),
            }
            result.map_err(|msg| cx.panic(msg))?;
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn records() {
        let mut out = Vec::new();
        ith_record(&mut out, 0x100, 0, &[0x21, 0x46]);
        ith_record(&mut out, 0, 1, &[]);
        srecord(&mut out, 2, 0, b'0', &[]);
        srecord(&mut out, 3, 0x1_0000, b'2', &[0xff]);
        let expected = ":02010000214696\n:00000001FF\nS0030000FC\nS205010000FFFA\n";
        assert_eq!(String::from_utf8(out).unwrap(), expected);
    }
}
