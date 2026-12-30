//! The `macho32` and `macho64` formats.

use std::collections::HashMap;

use super::rbtree::RbTree;
use super::{Backend, Dfmt, DirResult, Pragma, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, is_c_space, is_space, skip_spaces, starts_with_nocase, upto};
use crate::cmdline::{OPTIM_NO_JCC_RELAX, OPTIM_NO_JMP_RELAX};
use crate::ctype::{is_idchar, is_idstart};
use crate::error::Halt;
use crate::exprlib::{NO_SEG, SEG_ABS};
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::labels::LabelType;
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::srcfile::FileName;
use debug::Dwarf;

mod debug;

const SUBSECTIONS_VIA_SYMBOLS: u32 = 0x2000;
const SYMCMD_SIZE: u32 = 24;
const BUILD_VERSION_SIZE: u32 = 24;
const RELINFO_SIZE: u32 = 8;
const MAX_SECTIONS: usize = 255;

const N_EXT: u8 = 1;
const N_ABS: u8 = 2;
const N_SECT: u8 = 0xe;
const N_TYPE: u8 = 0xe;
const N_PEXT: u8 = 0x10;

const SECTION_TYPE: u32 = 0xff;
const ZEROFILL: u32 = 1;
const LOC_RELOC: u32 = 0x100;
const EXT_RELOC: u32 = 0x200;
const SOME_INSTRUCTIONS: u32 = 0x400;
const CODE: u32 = 0x8000_0000 | SOME_INSTRUCTIONS;
const DEBUG: u32 = 0x0200_0000;
const NO_DEAD_STRIP: u32 = 0x1000_0000;
/// These bits are the type of a section. All of them together mean no type.
const TYPE_MASK: u32 = 0x8000_04ff;

const RELOC_BRANCH: u32 = 2;
const RELOC_GOT_LOAD: u32 = 3;
const RELOC_GOT: u32 = 4;

const BAD_BASE: &str = "Mach-O format does not support section base references";
const BAD_WRT: &str = "Mach-O format does not support this use of WRT";

/// The usual name of a section, its names in the file and the flags.
const KNOWN_SECTIONS: [(&str, &str, &str, u32); 8] = [
    (".text", "__TEXT", "__text", CODE),
    (".data", "__DATA", "__data", 0),
    (".rodata", "__DATA", "__const", 0),
    (".bss", "__DATA", "__bss", ZEROFILL),
    (".debug_abbrev", "__DWARF", "__debug_abbrev", DEBUG),
    (".debug_info", "__DWARF", "__debug_info", DEBUG),
    (".debug_line", "__DWARF", "__debug_line", DEBUG),
    (".debug_str", "__DWARF", "__debug_str", DEBUG),
];

const ATTRIBUTES: [(&str, u32); 9] = [
    ("data", 0),
    ("code", CODE),
    ("mixed", SOME_INSTRUCTIONS),
    ("bss", ZEROFILL),
    ("zerofill", ZEROFILL),
    ("no_dead_strip", TYPE_MASK | NO_DEAD_STRIP),
    ("live_support", TYPE_MASK | 0x0800_0000),
    ("strip_static_syms", TYPE_MASK | 0x2000_0000),
    ("debug", TYPE_MASK | DEBUG),
];

/// The number of a platform is its place here.
const PLATFORMS: [&str; 13] = [
    "unknown",
    "macos",
    "ios",
    "tvos",
    "watchos",
    "bridgeos",
    "macCatalyst",
    "iossimulator",
    "tvossimulator",
    "watchossimulator",
    "driverkit",
    "xros",
    "xrsimulator",
];

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum MachoKind {
    Macho32,
    Macho64,
}

/// What differs between the two formats.
struct Format {
    pointer: u32,
    magic: u32,
    cpu: u32,
    segment_command: u32,
    header: u32,
    segment: u32,
    section: u32,
    symbol: u32,
    reloc_relative: u32,
    reloc_thread: u32,
}

static MACHO32: Format = Format {
    pointer: 4,
    magic: 0xfeed_face,
    cpu: 7,
    segment_command: 1,
    header: 28,
    segment: 56,
    section: 68,
    symbol: 12,
    reloc_relative: 0,
    reloc_thread: 5,
};

static MACHO64: Format = Format {
    pointer: 8,
    magic: 0xfeed_facf,
    cpu: 0x0100_0007,
    segment_command: 0x19,
    header: 32,
    segment: 72,
    section: 80,
    symbol: 16,
    reloc_relative: 1,
    reloc_thread: 9,
};

#[derive(Clone, Copy, PartialEq, Eq)]
enum RelocKind {
    Absolute,
    Relative,
    Branch,
    Got,
    GotLoad,
    Thread,
}

struct Reloc {
    address: u32,
    /// The number of a symbol for external ones, or else of a section.
    number: u32,
    is_relative: bool,
    /// The power of two.
    length: u32,
    is_external: bool,
    kind: u32,
}

struct Section {
    data: Vec<u8>,
    subsection: i32,
    relocs: Vec<Reloc>,
    symbols: RbTree,
    /// The power of two, negative without a value.
    align: i32,
    /// Whether the source has the full name.
    by_name: bool,
    name: [u8; 16],
    segment: [u8; 16],
    address: u64,
    size: u64,
    pad: u32,
    flags: u32,
    has_external: bool,
}

impl Section {
    fn is_zerofill(&self) -> bool {
        self.flags & SECTION_TYPE == ZEROFILL
    }

    fn write(&mut self, data: &[u8]) {
        self.data.extend_from_slice(data);
        self.size = self.size.wrapping_add(data.len() as u64);
    }

    /// The names for a message. After a section name of 16 characters
    /// comes the segment.
    fn message_names(&self) -> (Vec<u8>, Vec<u8>) {
        let mut name = until_zero(&self.name).to_vec();
        let segment = until_zero(&self.segment);
        if name.len() == self.name.len() {
            name.extend_from_slice(segment);
        }
        (segment.to_vec(), name)
    }
}

struct MachoSymbol {
    name: Vec<u8>,
    /// The number in the file.
    number: u32,
    string: u32,
    kind: u8,
    section: u8,
    value: u64,
}

#[derive(Default)]
struct BuildVersion {
    platform: u32,
    minos: u32,
    sdk: u32,
}

pub(super) struct Macho {
    format: &'static Format,
    sections: Vec<Section>,
    by_name: HashMap<Vec<u8>, usize>,
    /// Sections by the numbers of segments. A section with subsections has many of them.
    by_segment: HashMap<i32, usize>,
    symbols: Vec<MachoSymbol>,
    absolute: RbTree,
    /// The symbols of external segments.
    externals: HashMap<i32, u32>,
    thread_segment: i32,
    got_segment: i32,
    flags: u32,
    build: BuildVersion,
    dwarf: Option<Dwarf>,
}

fn until_zero(name: &[u8]) -> &[u8] {
    let end = name.iter().position(|byte| *byte == 0);
    upto(name, end.unwrap_or(name.len()))
}

fn padded(name: &[u8]) -> [u8; 16] {
    let mut out = [0; 16];
    for (place, byte) in out.iter_mut().zip(name) {
        *place = *byte;
    }
    out
}

/// Sections are compared by this text.
fn section_key(segment: &[u8], name: &[u8]) -> Vec<u8> {
    let mut key = segment.to_vec();
    key.resize(segment.len().max(16), b' ');
    key.push(b',');
    let end = key.len().wrapping_add(name.len().max(16));
    key.extend_from_slice(name);
    key.resize(end, b' ');
    key.truncate(33);
    key
}

fn is_blank(byte: &u8) -> bool {
    matches!(byte, b' ' | b'\t')
}

/// The number at the start in the notation of C and the count of bytes read, as `strtoul` with
/// any base does it.
fn c_number(text: &[u8]) -> (u64, usize) {
    let mut start = text.iter().take_while(|byte| is_c_space(**byte)).count();
    let negative = at(text, start) == b'-';
    if negative || at(text, start) == b'+' {
        start = start.wrapping_add(1);
    }
    let digit = |offset: usize, base: u32| {
        let byte = text.get(offset).copied()?;
        char::from(byte).to_digit(base)
    };
    let mut base = 10;
    if at(text, start) == b'0' {
        let after = start.wrapping_add(2);
        base = match at(text, start.wrapping_add(1)) {
            b'x' | b'X' if digit(after, 16).is_some() => 16,
            b'b' | b'B' if digit(after, 2).is_some() => 2,
            _ => 8,
        };
        if base != 8 {
            start = after;
        }
    }
    let mut end = start;
    let mut value = Some(0u64);
    while let Some(digit) = digit(end, base) {
        value = value
            .and_then(|value| value.checked_mul(u64::from(base)))
            .and_then(|value| value.checked_add(u64::from(digit)));
        end = end.wrapping_add(1);
    }
    if end == start {
        return (0, 0);
    }
    let value = match value {
        Some(value) if negative => value.wrapping_neg(),
        Some(value) => value,
        None => u64::MAX,
    };
    (value, end)
}

/// The first word of the special text of a symbol, and whether it makes the symbol private. Any
/// start of the word counts.
fn private_extern(special: &[u8]) -> (&[u8], bool) {
    let word = special.split(is_blank).next().unwrap_or_default();
    let start = upto(b"private_extern", word.len());
    (word, word.eq_ignore_ascii_case(start))
}

/// Skips a whole word.
fn match_word<'a>(text: &'a [u8], word: &str) -> Option<&'a [u8]> {
    let rest = text.strip_prefix(word.as_bytes())?;
    (!is_idchar(at(rest, 0))).then_some(rest)
}

fn scan_number<'a>(
    cx: &mut Core,
    text: &'a [u8],
    max: i64,
) -> Result<Option<(u32, &'a [u8])>, Halt> {
    let digits = text.iter().take_while(|byte| byte.is_ascii_digit()).count();
    if digits == 0 {
        return Ok(None);
    }
    let value = cx.readnum(text)?;
    let value = value.filter(|value| (0..=max).contains(value));
    Ok(value.map(|value| (value as u32, skip_spaces(from(text, digits)))))
}

/// Reads two or three numbers with commas between them.
fn scan_version<'a>(cx: &mut Core, text: &'a [u8]) -> Result<Option<(u32, &'a [u8])>, Halt> {
    let Some((major, rest)) = scan_number(cx, text, 0xffff)? else {
        return Ok(None);
    };
    let Some(rest) = rest.strip_prefix(b",") else {
        return Ok(None);
    };
    let Some((minor, rest)) = scan_number(cx, skip_spaces(rest), 0xff)? else {
        return Ok(None);
    };
    let version = major << 16 | minor << 8;
    let Some(rest) = rest.strip_prefix(b",") else {
        return Ok(Some((version, rest)));
    };
    let last = scan_number(cx, skip_spaces(rest), 0xff)?;
    Ok(last.map(|(last, rest)| (version | last, rest)))
}

fn align_up(value: u64, align: u64) -> u64 {
    let mask = align.wrapping_sub(1);
    value.wrapping_add(mask) & !mask
}

fn put32(out: &mut Vec<u8>, numbers: &[u32]) {
    for number in numbers {
        out.extend_from_slice(&number.to_le_bytes());
    }
}

impl Macho {
    pub(super) fn new(kind: MachoKind) -> Macho {
        Macho {
            format: match kind {
                MachoKind::Macho32 => &MACHO32,
                MachoKind::Macho64 => &MACHO64,
            },
            sections: Vec::new(),
            by_name: HashMap::new(),
            by_segment: HashMap::new(),
            symbols: Vec::new(),
            absolute: RbTree::new(),
            externals: HashMap::new(),
            thread_segment: NO_SEG,
            got_segment: NO_SEG,
            flags: 0,
            build: BuildVersion::default(),
            dwarf: None,
        }
    }

    fn is_64(&self) -> bool {
        self.format.pointer == 8
    }

    fn put_pointer(&self, out: &mut Vec<u8>, value: u64) {
        out.extend_from_slice(upto(&value.to_le_bytes(), self.format.pointer as usize));
    }

    fn find(&self, segment: i32) -> Option<usize> {
        if !(0..SEG_ABS).contains(&segment) || segment & 1 != 0 {
            return None;
        }
        self.by_segment.get(&segment).copied()
    }

    /// The section with these names, which may be new.
    fn find_or_add(
        &mut self,
        cx: &mut Core,
        segment: &[u8],
        name: &[u8],
        flags: u32,
    ) -> (usize, bool) {
        let key = section_key(segment, name);
        if let Some(number) = self.by_name.get(&key) {
            return (*number, false);
        }
        let number = self.sections.len();
        let index = cx.seg_alloc();
        self.by_name.insert(key, number);
        self.by_segment.insert(index, number);
        self.sections.push(Section {
            data: Vec::new(),
            subsection: index,
            relocs: Vec::new(),
            symbols: RbTree::new(),
            align: -1,
            by_name: false,
            name: padded(name),
            segment: padded(segment),
            address: 0,
            size: 0,
            pad: 0,
            flags,
            has_external: false,
        });
        (number, true)
    }

    fn declare(&mut self, cx: &mut Core, text: &[u8]) -> Result<i32, Halt> {
        let mut words = text.split(is_blank);
        let full = words.next().unwrap_or_default();
        let comma = full.iter().position(|byte| *byte == b',');
        let (number, is_new) = if let Some(comma) = comma {
            let segment = upto(full, comma);
            let name = from(full, comma.wrapping_add(1));
            for (what, part) in [("segment", segment), ("section", name)] {
                if part.is_empty() {
                    cx.nonfatal(bfmt!("empty ", what, " name\n"))?;
                } else if part.len() > 16 {
                    cx.nonfatal(bfmt!(what, " name ", part, " too long\n"))?;
                }
            }
            let mut known = KNOWN_SECTIONS.iter();
            let known = known.find(|(_, _, known, _)| known.as_bytes() == name);
            let flags = known.map_or(0, |(_, _, _, flags)| *flags);
            self.find_or_add(cx, segment, name, flags)
        } else {
            let mut known = KNOWN_SECTIONS.iter();
            let known = known.find(|(known, ..)| known.as_bytes() == full);
            let Some((_, segment, name, flags)) = known else {
                cx.nonfatal(bfmt!("unknown section name ", full, "\n"))?;
                return Ok(NO_SEG);
            };
            self.find_or_add(cx, segment.as_bytes(), name.as_bytes(), *flags)
        };
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(NO_SEG);
        };
        section.by_name |= comma.is_some();

        let mut flags = TYPE_MASK;
        for word in words.filter(|word| !word.is_empty()) {
            if starts_with_nocase(word, "align=") {
                let text = from(word, 6);
                let (value, used) = c_number(text);
                let value = value as u32;
                let align = match value {
                    0 => 0,
                    _ if value.is_power_of_two() => value.trailing_zeros().signed(),
                    _ => -1,
                };
                if used < text.len() {
                    cx.nonfatal(bfmt!(
                        "unknown or missing alignment value \"",
                        text,
                        "\" specified for section \"",
                        full,
                        "\""
                    ))?;
                } else if align < 0 {
                    cx.nonfatal(bfmt!(
                        "alignment of ",
                        value.signed(),
                        " (for section \"",
                        full,
                        "\") is not a power of two"
                    ))?;
                }
                section.align = section.align.max(align);
                continue;
            }
            let mut known = ATTRIBUTES.iter();
            let known = known.find(|(name, _)| name.as_bytes().eq_ignore_ascii_case(word));
            if let Some((_, own)) = known {
                if own & TYPE_MASK != TYPE_MASK {
                    flags = flags & !TYPE_MASK | own & TYPE_MASK;
                }
                flags |= own & !TYPE_MASK;
            } else {
                cx.nonfatal(bfmt!(
                    "unknown section attribute ",
                    word,
                    " for section ",
                    full
                ))?;
            }
        }

        if flags & TYPE_MASK == TYPE_MASK {
            section.flags |= flags & !TYPE_MASK;
        } else if !is_new && (section.flags ^ flags) & TYPE_MASK != 0 {
            cx.nonfatal(bfmt!(
                "inconsistent section attributes for section ",
                full,
                "\n"
            ))?;
        } else {
            section.flags = section.flags & !TYPE_MASK | flags;
        }
        Ok(section.subsection)
    }

    /// Finds a symbol for a relocation and returns its offset and number.
    fn find_symbol(
        &self,
        cx: &mut Core,
        section: Option<usize>,
        offset: i64,
        exact: bool,
    ) -> Result<Option<(u64, u32)>, Halt> {
        let section = section.and_then(|number| self.sections.get(number));
        let tree = section.map_or(&self.absolute, |section| &section.symbols);
        let offset = offset.unsigned();
        let found = tree.search(offset, &cx.meter);
        let found = found.filter(|(key, _)| !exact || *key == offset);
        if found.is_none() {
            let place = if section.is_none() { " absolute " } else { "" };
            cx.nonfatal(bfmt!(
                "unable to find a suitable",
                place,
                " symbol for this reference"
            ))?;
        }
        Ok(found)
    }

    /// Adds a relocation at the end of a section. Returns what to add to the value there.
    fn add_reloc(
        &mut self,
        cx: &mut Core,
        number: usize,
        segment: i32,
        offset: i64,
        kind: RelocKind,
        bytes: u32,
    ) -> Result<i64, Halt> {
        let is_64 = self.is_64();
        let target = self.find(segment);
        let size = self.sections.get(number).map_or(0, |section| section.size);
        let external = self.externals.get(&segment).copied().unwrap_or(0);
        let mut adjust = 0i64;
        let mut reloc = Reloc {
            address: size as u32 & 0x7fff_ffff,
            number: 0,
            is_relative: false,
            length: bytes.trailing_zeros(),
            is_external: true,
            kind: 0,
        };
        match kind {
            RelocKind::Absolute | RelocKind::Relative | RelocKind::Branch => {
                if kind != RelocKind::Absolute {
                    reloc.kind = self.format.reloc_relative;
                    reloc.is_relative = true;
                }
                if segment == NO_SEG {
                    reloc.is_external = false;
                } else {
                    if let Some(target) = target {
                        reloc.is_external = false;
                        reloc.number = (target as u32).wrapping_add(1);
                    } else {
                        reloc.number = external;
                    }
                    if kind == RelocKind::Branch {
                        reloc.kind = RELOC_BRANCH;
                    }
                }
            }
            RelocKind::Got | RelocKind::GotLoad | RelocKind::Thread => {
                reloc.kind = match kind {
                    RelocKind::Got => RELOC_GOT,
                    RelocKind::GotLoad => RELOC_GOT_LOAD,
                    _ => self.format.reloc_thread,
                };
                reloc.is_relative = is_64;
                if segment == NO_SEG {
                    cx.nonfatal("Unsupported use of use of WRT")?;
                    return Ok(0);
                }
                reloc.number = external;
                if target.is_some() {
                    let Some((key, symbol)) = self.find_symbol(cx, target, offset, true)? else {
                        cx.nonfatal("Symbol for WRT not found")?;
                        return Ok(0);
                    };
                    adjust = adjust.wrapping_sub(key.signed());
                    reloc.number = symbol;
                }
            }
        }

        // The 64-bit format needs a symbol wherever there is one.
        if !reloc.is_external && is_64 {
            if let Some((key, symbol)) = self.find_symbol(cx, target, offset, false)? {
                adjust = adjust.wrapping_sub(key.signed());
                reloc.number = symbol;
                reloc.is_external = true;
            }
        }
        if reloc.is_relative {
            adjust = if reloc.is_external && is_64 {
                adjust.wrapping_add(i64::from(bytes))
            } else {
                adjust.wrapping_sub(size.signed())
            };
        }
        if let Some(section) = self.sections.get_mut(number) {
            section.has_external |= reloc.is_external;
            section.relocs.push(reloc);
        }
        Ok(adjust)
    }

    fn address(&mut self, cx: &mut Core, number: usize, data: &Legacy) -> Result<i64, Halt> {
        let segment = data.segment;
        let size = data.size as u32;
        let is_64 = self.is_64();
        let kind = if segment == NO_SEG {
            return Ok(data.address);
        } else if segment & 1 != 0 {
            cx.nonfatal(BAD_BASE)?;
            return Ok(data.address);
        } else if data.wrt == NO_SEG {
            if is_64 && size != 8 {
                cx.nonfatal("Mach-O 64-bit format does not support 32-bit absolute addresses")?;
                return Ok(data.address);
            }
            RelocKind::Absolute
        } else if data.wrt == self.thread_segment && !is_64 && size == 4 {
            RelocKind::Thread
        } else {
            cx.nonfatal(BAD_WRT)?;
            return Ok(data.address);
        };
        let adjust = self.add_reloc(cx, number, segment, data.address, kind, size)?;
        Ok(data.address.wrapping_add(adjust))
    }

    fn short_relative(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        distance: i64,
    ) -> Result<i64, Halt> {
        let address = data.address.wrapping_sub(distance);
        if data.segment != NO_SEG && data.segment & 1 != 0 {
            cx.nonfatal(BAD_BASE)?;
        } else if self.is_64() {
            cx.nonfatal("Unsupported non-32-bit Macho-O relocation [2]")?;
        } else if data.wrt != NO_SEG {
            cx.nonfatal(BAD_WRT)?;
        } else {
            let (kind, size) = (RelocKind::Relative, data.size as u32);
            let adjust = self.add_reloc(cx, number, data.segment, data.address, kind, size)?;
            return Ok(address.wrapping_add(adjust));
        }
        Ok(address)
    }

    fn relative(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        distance: i64,
    ) -> Result<i64, Halt> {
        let is_64 = self.is_64();
        let section = self.sections.get(number);
        let is_code = section.is_some_and(|section| section.flags & SOME_INSTRUCTIONS != 0);
        let written = section.map_or(&[][..], |section| &section.data);
        let mut kind = RelocKind::Relative;
        if data.segment != NO_SEG && data.segment & 1 != 0 {
            cx.nonfatal(BAD_BASE)?;
        } else if data.wrt == NO_SEG {
            // The last bytes tell which instruction this is.
            let mut last = written.iter().rev().copied();
            let opcode = last.next().unwrap_or(0);
            let is_long = last.next().unwrap_or(0) == 0x0f;
            let is_branch = if is_long {
                opcode & 0xf0 == 0x80
            } else {
                opcode & 0xfe == 0xe8
            };
            if is_64 && is_code && is_branch {
                kind = RelocKind::Branch;
            }
        } else if data.wrt == self.got_segment {
            kind = match written {
                [.., rex, 0x8b, modrm]
                    if is_code && rex & 0xf8 == 0x48 && modrm & 0o307 == 0o005 =>
                {
                    RelocKind::GotLoad
                }
                _ => RelocKind::Got,
            };
        } else if data.wrt == self.thread_segment && is_64 {
            kind = RelocKind::Thread;
        } else {
            cx.nonfatal(BAD_WRT)?;
        }
        let size = data.size as u32;
        let adjust = self.add_reloc(cx, number, data.segment, data.address, kind, size)?;
        Ok(data.address.wrapping_sub(distance).wrapping_add(adjust))
    }

    fn no_dead_strip(&mut self, cx: &mut Core, labels: &[u8]) -> Result<DirResult, Halt> {
        let mut text = labels;
        while let Some(&first) = text.first() {
            if !is_idstart(first) {
                cx.nonfatal("invalid symbol in NO_DEAD_STRIP")?;
                return Ok(DirResult::Error);
            }
            // The character after the name is skipped too.
            let rest = from(text, 1);
            let end = rest.iter().take_while(|byte| is_idchar(**byte)).count();
            let end = end.wrapping_add(2);
            let next = at(text, end);
            if !matches!(next, 0 | b',') && !is_space(next) {
                cx.nonfatal("cannot parse contents after symbol")?;
                return Ok(DirResult::Error);
            }
            if cx.pass != Pass::First {
                let name = upto(text, end);
                if let Some((_, segment, _)) = cx.lookup_label(name) {
                    let number = self.find(segment);
                    match number.and_then(|number| self.sections.get_mut(number)) {
                        Some(section) => section.flags |= NO_DEAD_STRIP,
                        None => {
                            cx.nonfatal(bfmt!("symbol `", name, "' is external or absolute"))?;
                        }
                    }
                } else {
                    cx.nonfatal(bfmt!("unknown symbol `", name, "' in no_dead_strip"))?;
                }
            }
            text = skip_spaces(from(text, end));
            if let Some(rest) = text.strip_prefix(b",") {
                text = skip_spaces(rest);
            }
        }
        Ok(DirResult::Ok)
    }

    fn build_version(&mut self, cx: &mut Core, text: &[u8]) -> Result<DirResult, Halt> {
        let text = skip_spaces(text);
        let mut platforms = (0u32..).zip(PLATFORMS);
        let found = platforms.find_map(|(number, name)| Some((number, match_word(text, name)?)));
        let Some((platform, rest)) = found.filter(|(number, _)| *number != 0) else {
            cx.nonfatal("unknown platform name")?;
            return Ok(DirResult::Error);
        };
        let Some(rest) = skip_spaces(rest).strip_prefix(b",") else {
            cx.nonfatal("version number required, comma expected")?;
            return Ok(DirResult::Error);
        };
        let Some((minos, rest)) = scan_version(cx, skip_spaces(rest))? else {
            cx.nonfatal("malformed version number")?;
            return Ok(DirResult::Error);
        };
        let mut sdk = 0;
        if let Some(rest) = match_word(rest, "sdk_version") {
            let Some((version, _)) = scan_version(cx, skip_spaces(rest))? else {
                cx.nonfatal("malformed sdk_version")?;
                return Ok(DirResult::Error);
            };
            sdk = version;
        } else if !rest.is_empty() {
            cx.nonfatal("extra characters in build_version")?;
        }
        self.build = BuildVersion {
            platform,
            minos,
            sdk,
        };
        Ok(DirResult::Ok)
    }

    /// Puts the symbols in the order of the file, which has local ones first. Returns the
    /// strings and the order.
    fn layout_symbols(&mut self) -> (Vec<u8>, Vec<usize>) {
        let mut strings = vec![0];
        for wants_external in [true, false] {
            for symbol in &mut self.symbols {
                if (symbol.kind & N_EXT != 0) == wants_external {
                    symbol.string = strings.len() as u32;
                    strings.extend_from_slice(&symbol.name);
                    strings.push(0);
                }
            }
        }
        let mut order: Vec<(u8, &[u8], usize)> = Vec::with_capacity(self.symbols.len());
        for (number, symbol) in self.symbols.iter().enumerate() {
            order.push(if symbol.kind & N_EXT == 0 {
                (0, &[], number)
            } else if symbol.kind & N_TYPE != 0 {
                (1, &symbol.name, number)
            } else {
                (2, &symbol.name, number)
            });
        }
        order.sort_unstable();
        let order: Vec<usize> = order.into_iter().map(|(_, _, number)| number).collect();
        for (place, number) in (0u32..).zip(&order) {
            if let Some(symbol) = self.symbols.get_mut(*number) {
                symbol.number = place;
            }
        }
        (strings, order)
    }

    /// Places the sections and returns the size in memory and in the file.
    fn place_sections(&mut self) -> (u64, u64) {
        let (mut memory, mut file) = (0u64, 0u64);
        for section in &mut self.sections {
            section.align = section.align.max(0);
            let align = 1u64.wrapping_shl(section.align.unsigned());
            section.address = align_up(memory, align);
            memory = section.address.wrapping_add(section.size);
            if !section.is_zerofill() {
                let pad = align_up(file, 4).wrapping_sub(file);
                section.pad = pad as u32;
                file = file.wrapping_add(section.size).wrapping_add(pad);
                memory = memory.wrapping_add(pad);
            }
        }
        (memory, file)
    }

    /// Finishes the flags and names of the sections.
    fn finish_sections(&mut self) {
        let has_const = self
            .by_name
            .contains_key(&section_key(b"__TEXT", b"__const"));
        for section in &mut self.sections {
            if !section.relocs.is_empty() {
                section.flags |= LOC_RELOC;
                if section.has_external {
                    section.flags |= EXT_RELOC;
                }
            } else if section.segment == padded(b"__DATA")
                && section.name == padded(b"__const")
                && !section.by_name
                && !has_const
            {
                section.segment = padded(b"__TEXT");
            }
        }
    }

    /// Puts the addresses of sections into the data and the final numbers of symbols into the
    /// relocations.
    fn fix_relocs(&mut self) {
        let addresses: Vec<u64> = self
            .sections
            .iter()
            .map(|section| section.address)
            .collect();
        for section in &mut self.sections {
            for reloc in &mut section.relocs {
                let mut change = 0u64;
                if !reloc.is_external {
                    let target = (reloc.number as usize).checked_sub(1);
                    let target = target.and_then(|target| addresses.get(target));
                    change = target.copied().unwrap_or(0);
                    if reloc.is_relative {
                        change = change.wrapping_sub(section.address);
                    }
                } else {
                    if reloc.is_relative && reloc.kind == 0 {
                        change = change.wrapping_sub(section.address);
                    }
                    if let Some(symbol) = self.symbols.get(reloc.number as usize) {
                        reloc.number = symbol.number;
                    }
                }
                let start = reloc.address as usize;
                let end = start.wrapping_add(1usize.wrapping_shl(reloc.length));
                if let Some(place) = section.data.get_mut(start..end) {
                    let mut value = [0; 8];
                    for (byte, old) in value.iter_mut().zip(&*place) {
                        *byte = *old;
                    }
                    let value = u64::from_le_bytes(value).wrapping_add(change);
                    for (old, byte) in place.iter_mut().zip(value.to_le_bytes()) {
                        *old = byte;
                    }
                }
            }
        }
    }

    /// Writes the segment with the headers of sections. Returns the place after the relocations.
    fn put_segment(&self, out: &mut Vec<u8>, start: u64, memory: u64, file: u64) -> u32 {
        let format = self.format;
        let count = self.sections.len() as u32;
        let size = count
            .wrapping_mul(format.section)
            .wrapping_add(format.segment);
        put32(out, &[format.segment_command, size, 0, 0, 0, 0]);
        for number in [0, memory, start, file] {
            self.put_pointer(out, number);
        }
        put32(out, &[7, 7, count, 0]);

        let mut offset = start as u32;
        let mut relocs = align_up(start.wrapping_add(file), u64::from(format.pointer)) as u32;
        for section in &self.sections {
            out.extend_from_slice(&section.name);
            out.extend_from_slice(&section.segment);
            self.put_pointer(out, section.address);
            self.put_pointer(out, section.size);
            let align = section.align.unsigned();
            if section.is_zerofill() {
                put32(out, &[0, align, 0, 0]);
            } else {
                offset = offset.wrapping_add(section.pad);
                let count = section.relocs.len() as u32;
                let place = if count == 0 { 0 } else { relocs };
                put32(out, &[offset, align, place, count]);
                offset = offset.wrapping_add(section.size as u32);
                relocs = relocs.wrapping_add(count.wrapping_mul(RELINFO_SIZE));
            }
            put32(out, &[section.flags, 0]);
            self.put_pointer(out, 0);
        }
        relocs
    }

    fn put_relocs(section: &Section, out: &mut Vec<u8>) {
        // The last one is the first in the file.
        for reloc in section.relocs.iter().rev() {
            let word = reloc.number & 0x00ff_ffff
                | u32::from(reloc.is_relative) << 24
                | reloc.length << 25
                | u32::from(reloc.is_external) << 27
                | reloc.kind << 28;
            put32(out, &[reloc.address, word]);
        }
    }

    fn put_symbol(&self, symbol: &MachoSymbol, out: &mut Vec<u8>) {
        put32(out, &[symbol.string]);
        out.extend_from_slice(&[symbol.kind, symbol.section, 0, 0]);
        let mut value = symbol.value;
        if symbol.kind & N_TYPE == N_SECT {
            if let Some(number) = usize::from(symbol.section).checked_sub(1) {
                if let Some(section) = self.sections.get(number) {
                    value = value.wrapping_add(section.address);
                }
            }
        }
        self.put_pointer(out, value);
    }

    fn write(&mut self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        self.debug_finish(cx)?;
        let format = self.format;
        let (strings, order) = self.layout_symbols();
        let (memory, file) = self.place_sections();
        let sections = self.sections.len();
        let symbols = self.symbols.len() as u32;
        let (mut commands, mut size) = (0u32, 0u32);
        if self.build.platform != 0 {
            commands = commands.wrapping_add(1);
            size = size.wrapping_add(BUILD_VERSION_SIZE);
        }
        if sections > 0 {
            commands = commands.wrapping_add(1);
            size = size
                .wrapping_add(format.segment)
                .wrapping_add((sections as u32).wrapping_mul(format.section));
        }
        if symbols > 0 {
            commands = commands.wrapping_add(1);
            size = size.wrapping_add(SYMCMD_SIZE);
        }
        if sections > MAX_SECTIONS {
            let msg = bfmt!("MachO output is limited to ", MAX_SECTIONS, " sections\n");
            return Err(cx.fatal(msg));
        }
        self.finish_sections();
        self.fix_relocs();

        let mut header = Vec::new();
        // The processor subtype 3 fits all, and 1 is an object file.
        put32(
            &mut header,
            &[format.magic, format.cpu, 3, 1, commands, size, self.flags],
        );
        header.resize(format.header as usize, 0);
        if self.build.platform != 0 {
            let build = &self.build;
            let command = 0x32;
            put32(
                &mut header,
                &[
                    command,
                    BUILD_VERSION_SIZE,
                    build.platform,
                    build.minos,
                    build.sdk,
                    0,
                ],
            );
        }
        let start = u64::from(format.header.wrapping_add(size));
        let mut offset = start as u32;
        if sections > 0 {
            offset = self.put_segment(&mut header, start, memory, file);
        } else {
            cx.warn(WARN_OTHER, "no sections?")?;
        }
        if symbols > 0 {
            let place = offset.wrapping_add(symbols.wrapping_mul(format.symbol));
            let length = strings.len() as u32;
            put32(
                &mut header,
                &[2, SYMCMD_SIZE, offset, symbols, place, length],
            );
        }
        cx.append(out, &header)?;

        if sections > 0 {
            for section in self
                .sections
                .iter()
                .filter(|section| !section.is_zerofill())
            {
                cx.grow(out, u64::from(section.pad))?;
                cx.append(out, &section.data)?;
            }
            let end = start.wrapping_add(file);
            let pad = align_up(end, u64::from(format.pointer)).wrapping_sub(end);
            cx.grow(out, pad)?;
            for section in &self.sections {
                Macho::put_relocs(section, out);
            }
        }
        for number in order {
            if let Some(symbol) = self.symbols.get(number) {
                self.put_symbol(symbol, out);
            }
        }
        cx.append(out, &strings)
    }
}

impl Backend for Macho {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let segment = cx.seg_alloc().wrapping_add(1);
        self.thread_segment = segment;
        cx.backend_label(self, b"..tlvp", segment, 0)?;
        if self.is_64() {
            let segment = cx.seg_alloc().wrapping_add(1);
            self.got_segment = segment;
            cx.backend_label(self, b"..gotpcrel", segment, 0)?;
        }
        Ok(())
    }

    fn debug_init(&mut self, _cx: &mut Core, _dfmt: &Dfmt) -> Result<(), Halt> {
        self.dwarf = Some(Dwarf::new(if self.is_64() { 8 } else { 4 }));
        Ok(())
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        _segment: i32,
    ) -> Result<(), Halt> {
        if let Some(dwarf) = &mut self.dwarf {
            dwarf.linenum(cx, file, line);
        }
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let name = &symbol.name;
        let special = symbol.special.as_deref();
        if symbol.kind == SymbolKind::Fixup {
            if special.is_some_and(|special| private_extern(special).1) {
                cx.meter.step(self.symbols.len() >> 2);
                let first = self.symbols.iter().find(|symbol| symbol.name == *name);
                if first.is_some_and(|first| first.kind & N_PEXT != 0) {
                    return Ok(());
                }
            }
            return cx
                .nonfatal("The Mach-O format does not (yet) support forward reference fixups.");
        }
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            if name != b"..gotpcrel" && name != b"..tlvp" {
                cx.nonfatal(bfmt!("unrecognized special symbol `", name, "'"))?;
            }
            return Ok(());
        }

        let is_global = symbol.kind == SymbolKind::Global;
        let mut kind = if symbol.kind == SymbolKind::Local {
            0
        } else {
            N_EXT
        };
        if let Some(special) = special.filter(|_| is_global) {
            let (word, is_private) = private_extern(special);
            if is_private {
                kind |= N_PEXT;
            } else {
                cx.nonfatal(bfmt!("unrecognised symbol type `", word, "'"))?;
            }
        }
        let number = self.symbols.len() as u32;
        let value = symbol.offset.unsigned();
        let mut in_file = 0;
        if symbol.segment == NO_SEG {
            kind |= N_ABS;
            self.absolute.insert(value, number, &cx.meter);
        } else if let Some(place) = self.find(symbol.segment) {
            kind |= N_SECT;
            in_file = place.wrapping_add(1) as u8;
            if let Some(section) = self.sections.get_mut(place) {
                section.symbols.insert(value, number, &cx.meter);
            }
        } else {
            self.externals.insert(symbol.segment, number);
            if symbol.kind == SymbolKind::Local {
                return Err(cx.panic(bfmt!(
                    "in-file index for section ",
                    symbol.segment,
                    " not found, is_global = 0"
                )));
            }
            kind = N_EXT;
        }
        self.symbols.push(MachoSymbol {
            name: name.clone(),
            number,
            string: 0,
            kind,
            section: in_file,
            value,
        });
        if special.is_some() && !is_global {
            cx.nonfatal("no special symbol features supported here")?;
        }
        Ok(())
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let number = match self.find(data.segto) {
            Some(number) => number,
            None => {
                let msg = "attempt to assemble code in unknown section: defaulting to `.text'";
                cx.warn(WARN_OTHER, msg)?;
                match self.by_name.get(&section_key(b"__TEXT", b"__text")) {
                    Some(number) => *number,
                    None => return Err(cx.panic("text section not found")),
                }
            }
        };
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(());
        };
        if let Some(dwarf) = &mut self.dwarf {
            dwarf.output(data.segto, section.flags, section.size);
        }
        if section.is_zerofill() {
            section.size = section.size.wrapping_add(data.bss_size());
            if !matches!(data.kind, LegacyKind::Reserve) {
                let msg = "attempt to initialize memory in BSS section: ignored";
                cx.warn(WARN_OTHER, msg)?;
                let msg = "section size may be negative with address symbols";
                cx.warn(WARN_OTHER, msg)?;
            }
            return Ok(());
        }
        let value = match data.kind {
            LegacyKind::Reserve => {
                let (segment, name) = section.message_names();
                let msg = bfmt!(
                    "uninitialized space declared in ",
                    segment,
                    ",",
                    name,
                    " section: zeroing"
                );
                cx.warn(WARN_ZEROING, msg)?;
                // The size has 32 bits here.
                let size = u64::from(data.size as u32);
                cx.grow(&mut section.data, size)?;
                section.size = section.size.wrapping_add(size);
                return Ok(());
            }
            LegacyKind::Raw(bytes) => {
                cx.append(&mut section.data, bytes)?;
                section.size = section.size.wrapping_add(bytes.len() as u64);
                return Ok(());
            }
            LegacyKind::Address { .. } => self.address(cx, number, data)?.to_le_bytes(),
            LegacyKind::Relative { distance } if data.size < 4 => self
                .short_relative(cx, number, data, distance)?
                .to_le_bytes(),
            LegacyKind::Relative { distance } => {
                // Only four bytes have the value, even with eight in the file.
                let value = self.relative(cx, number, data, distance)?;
                u64::from(value as u32).to_le_bytes()
            }
        };
        if let Some(section) = self.sections.get_mut(number) {
            section.write(upto(&value, data.size as usize));
        }
        Ok(())
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        if name.is_none() {
            *bits = if self.is_64() { 64 } else { 32 };
        }
        self.declare(cx, name.unwrap_or(b".text"))
    }

    fn herelabel(
        &mut self,
        cx: &mut Core,
        _name: &[u8],
        kind: LabelType,
        segment: i32,
        subsection: &mut i32,
    ) -> (i32, bool) {
        if self.flags & SUBSECTIONS_VIA_SYMBOLS == 0 || kind == LabelType::Local {
            return (segment, false);
        }
        let Some(number) = self.find(segment) else {
            return (segment, false);
        };
        if *subsection == NO_SEG {
            *subsection = cx.seg_alloc();
            self.by_segment.insert(*subsection, number);
        }
        if let Some(section) = self.sections.get_mut(number) {
            section.subsection = *subsection;
        }
        (*subsection, true)
    }

    fn sectalign(&mut self, _cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        let number = self.find(segment);
        let section = number.and_then(|number| self.sections.get_mut(number));
        if let Some(section) = section.filter(|_| align.is_power_of_two()) {
            section.align = section.align.max(align.trailing_zeros().signed());
        }
        Ok(())
    }

    fn pragma_names(&self) -> &'static [&'static str] {
        &["macho"]
    }

    fn pragma(
        &mut self,
        cx: &mut Core,
        _name: Option<&'static str>,
        pragma: &Pragma,
    ) -> Result<DirResult, Halt> {
        match pragma.opcode {
            Directive::D_SUBSECTIONS_VIA_SYMBOLS => {
                if !pragma.tail.is_empty() {
                    return Ok(DirResult::BadParam);
                }
                if cx.pass != Pass::First {
                    self.flags |= SUBSECTIONS_VIA_SYMBOLS;
                }
                // Short jumps between subsections would break when the linker moves them.
                cx.cmd.optimizing |= OPTIM_NO_JCC_RELAX | OPTIM_NO_JMP_RELAX;
                Ok(DirResult::Ok)
            }
            Directive::D_NO_DEAD_STRIP => self.no_dead_strip(cx, &pragma.tail),
            Directive::D_unknown if pragma.opname == b"build_version" => {
                self.build_version(cx, &pragma.tail)
            }
            _ => Ok(DirResult::Unknown),
        }
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut out = cx.take_out();
        let result = self.write(cx, &mut out);
        cx.out = Some(out);
        result
    }
}

#[cfg(test)]
mod tests {
    use super::{c_number, section_key};

    #[test]
    fn numbers_of_c() {
        assert_eq!(c_number(b"16"), (16, 2));
        assert_eq!(c_number(b"0x10z"), (16, 4));
        assert_eq!(c_number(b"0x"), (0, 1));
        assert_eq!(c_number(b"0b101"), (5, 5));
        assert_eq!(c_number(b"0b"), (0, 1));
        assert_eq!(c_number(b"0B2"), (0, 1));
        assert_eq!(c_number(b"010"), (8, 3));
        assert_eq!(c_number(b"-1"), (u64::MAX, 2));
        assert_eq!(c_number(b"x"), (0, 0));
    }

    #[test]
    fn keys() {
        assert_eq!(
            section_key(b"a", b"b"),
            b"a               ,b               "
        );
        assert_eq!(section_key(&[b'a'; 40], b"b"), [b'a'; 33]);
    }
}
