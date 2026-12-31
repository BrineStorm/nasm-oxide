//! Formats of the output.

use crate::assemble::{Legacy, OutData};
use crate::error::Halt;
use crate::exprlib::{is_simple, reloc_value};
use crate::generated::directives::Directive;
use crate::insn::Insn;
use crate::labels::LabelType;
use crate::session::Core;
use crate::srcfile::FileName;
use crate::stdscan::TokenVal;
use crate::x86::tables::Template;
use aout::{Aout, AoutKind};
use as86::As86;
use bin::{Bin, BinKind};
use coff::{Coff, CoffKind};
use dbg::Dbg;
use elf::{Elf, ElfKind};
use ieee::Ieee;
use macho::{Macho, MachoKind};
use obj::{Obj, ObjKind};
use std::ops::Range;

mod aout;
mod as86;
mod bin;
mod coff;
pub(crate) mod dbg;
mod dwarf;
mod elf;
mod ieee;
mod macho;
mod md5;
mod obj;
mod rbtree;
pub(crate) mod typeinfo;

/// A format of debug information.
#[derive(Debug, PartialEq, Eq)]
pub(crate) struct Dfmt {
    pub(crate) shortname: &'static str,
    pub(crate) fullname: &'static str,
}

/// A format of object files.
#[derive(Debug, PartialEq, Eq)]
pub(crate) struct Ofmt {
    pub(crate) shortname: &'static str,
    pub(crate) fullname: &'static str,
    /// With the dot, or empty.
    pub(crate) extension: &'static str,
    pub(crate) maxbits: u8,
    /// The first one is the default.
    pub(crate) debug_formats: &'static [Dfmt],
    /// The format shows addresses as they are, also when their values are known.
    pub(crate) traces: bool,
    /// The directives that only some formats have.
    pub(crate) directives: &'static [Directive],
}

/// How the output format sees a label.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum SymbolKind {
    Local,
    Global,
    /// The offset is the size.
    Common,
    /// The special text of a symbol again in the last pass.
    Fixup,
}

pub(crate) struct Symbol {
    pub(crate) name: Vec<u8>,
    pub(crate) segment: i32,
    pub(crate) offset: i64,
    pub(crate) kind: SymbolKind,
    /// The text after the colon in the declaration.
    pub(crate) special: Option<Vec<u8>>,
}

/// What a format did with a directive.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum DirResult {
    Unknown,
    Ok,
    /// The error is already reported.
    Error,
    /// The parameter is wrong.
    BadParam,
}

/// A `%pragma` directive.
pub(crate) struct Pragma {
    pub(crate) facility: Vec<u8>,
    pub(crate) opname: Vec<u8>,
    pub(crate) opcode: Directive,
    /// The rest of the line.
    pub(crate) tail: Vec<u8>,
}

/// The part of a format that writes the file.
pub(crate) trait Backend {
    /// Runs once before the first pass.
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt>;

    /// Runs after `init` when there will be debug information.
    fn debug_init(&mut self, _cx: &mut Core, _dfmt: &Dfmt) -> Result<(), Halt> {
        Ok(())
    }

    /// The next data comes from a new line of the source.
    fn linenum(
        &mut self,
        _cx: &mut Core,
        _file: FileName,
        _line: i32,
        _segment: i32,
    ) -> Result<(), Halt> {
        Ok(())
    }

    /// Runs after `symdef` when there is debug information. The offset of a common variable is
    /// not its size here.
    fn debug_deflabel(&mut self, _cx: &mut Core, _symbol: &Symbol) -> Result<(), Halt> {
        Ok(())
    }

    /// Tells the type of the data after a label, see [`typeinfo`].
    fn debug_typevalue(&mut self, _cx: &mut Core, _info: u32) {}

    /// Runs before every pass.
    fn reset(&mut self, _cx: &mut Core) -> Result<(), Halt> {
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt>;

    /// Runs in the last pass after the bytes of an instruction, for the option `--unwind`.
    fn insn(
        &mut self,
        _cx: &mut Core,
        _insn: &Insn,
        _temp: &Template,
        _segment: i32,
        _range: Range<i64>,
    ) {
    }

    /// Takes data together with where it comes from.
    fn output_data(&mut self, cx: &mut Core, data: &OutData, bytes: &[u8]) -> Result<(), Halt> {
        self.output(cx, &data.legacy(bytes))
    }

    /// Adds data to a segment.
    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt>;

    /// Returns the segment with this name, or [`NO_SEG`](crate::exprlib::NO_SEG). Without a
    /// name this is the segment where a pass starts.
    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt>;

    /// May move a label at the current place to another segment. Returns the segment and
    /// whether the offset stays the same there.
    fn herelabel(
        &mut self,
        _cx: &mut Core,
        _name: &[u8],
        _kind: LabelType,
        segment: i32,
        _subsection: &mut i32,
    ) -> (i32, bool) {
        (segment, false)
    }

    /// Raises the alignment of a segment.
    fn sectalign(&mut self, _cx: &mut Core, _segment: i32, _align: u32) -> Result<(), Halt> {
        Ok(())
    }

    /// Whether a program may run what is in a segment, for the option `--unwind`.
    fn is_code(&self, _segment: i32) -> bool {
        true
    }

    fn segbase(&mut self, _cx: &mut Core, segment: i32) -> Result<i32, Halt> {
        Ok(segment)
    }

    /// Without a value it only tells whether the format has the directive.
    fn directive(
        &mut self,
        _cx: &mut Core,
        _directive: Directive,
        _value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        Ok(DirResult::Unknown)
    }

    /// The names that pragmas of this format may have.
    fn pragma_names(&self) -> &'static [&'static str] {
        &[]
    }

    /// Without a name, the pragma has the name of the format or `output`.
    fn pragma(
        &mut self,
        _cx: &mut Core,
        _name: Option<&'static str>,
        _pragma: &Pragma,
    ) -> Result<DirResult, Halt> {
        Ok(DirResult::Unknown)
    }

    /// Writes the rest of the file after the last pass.
    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt>;
}

const NULL_NAME: &str = "null";

const fn dfmt(shortname: &'static str, fullname: &'static str) -> Dfmt {
    Dfmt {
        shortname,
        fullname,
    }
}

const NULL: Dfmt = dfmt(NULL_NAME, "Null");
pub(crate) static NULL_DEBUG: Dfmt = NULL;

/// The format `dbg` has all directives, so it has no list.
const fn format_directives(shortname: &str) -> &'static [Directive] {
    match shortname.as_bytes() {
        b"bin" | b"ith" | b"srec" => &[Directive::D_ORG, Directive::D_MAP],
        b"elf32" | b"elfx32" | b"elf64" => &[Directive::D_OSABI],
        b"coff" | b"win64" => &[Directive::D_EXPORT],
        b"win32" => &[Directive::D_EXPORT, Directive::D_SAFESEH],
        b"obj" | b"obj2" => &[
            Directive::D_GROUP,
            Directive::D_UPPERCASE,
            Directive::D_IMPORT,
            Directive::D_EXPORT,
        ],
        b"ieee" => &[Directive::D_UPPERCASE],
        _ => &[],
    }
}

const fn ofmt(
    shortname: &'static str,
    fullname: &'static str,
    extension: &'static str,
    maxbits: u8,
    debug_formats: &'static [Dfmt],
) -> Ofmt {
    Ofmt {
        shortname,
        fullname,
        extension,
        maxbits,
        debug_formats,
        traces: matches!(shortname.as_bytes(), b"dbg"),
        directives: format_directives(shortname),
    }
}

static DRIVERS: [Ofmt; 18] = [
    ofmt(
        "bin",
        "Flat raw binary (MS-DOS, embedded, ...)",
        "",
        64,
        &[NULL],
    ),
    ofmt("ith", "Intel Hex encoded flat binary", ".ith", 64, &[NULL]),
    ofmt(
        "srec",
        "Motorola S-records encoded flat binary",
        ".srec",
        64,
        &[NULL],
    ),
    ofmt("aout", "Linux a.out", ".o", 32, &[NULL]),
    ofmt("aoutb", "NetBSD/FreeBSD a.out", ".o", 32, &[NULL]),
    ofmt(
        "coff",
        "COFF (i386) (DJGPP, some Unix variants)",
        ".o",
        32,
        &[NULL],
    ),
    ofmt(
        "elf32",
        "ELF32 (i386) (Linux, most Unix variants)",
        ".o",
        32,
        &[
            dfmt("dwarf", "ELF32 (i386) dwarf (newer)"),
            dfmt("stabs", "ELF32 (i386) stabs (older)"),
        ],
    ),
    ofmt(
        "elf64",
        "ELF64 (x86-64) (Linux, most Unix variants)",
        ".o",
        64,
        &[
            dfmt("dwarf", "ELF64 (x86-64) dwarf (newer)"),
            dfmt("stabs", "ELF64 (x86-64) stabs (older)"),
        ],
    ),
    ofmt(
        "elfx32",
        "ELFx32 (ELF32 for x86-64) (Linux)",
        ".o",
        64,
        &[
            dfmt("dwarf", "ELFx32 (x86-64) dwarf (newer)"),
            dfmt("stabs", "ELFx32 (x86-64) stabs (older)"),
        ],
    ),
    ofmt("as86", "as86 (bin86/dev86 toolchain)", ".o", 32, &[NULL]),
    ofmt(
        "obj",
        "Intel/Microsoft OMF (MS-DOS, OS/2, Win16)",
        ".obj",
        32,
        &[dfmt("borland", "Borland Debug Records"), NULL],
    ),
    ofmt(
        "obj2",
        "Intel/Microsoft OMF (i386) (OS/2)",
        ".obj",
        32,
        &[dfmt("borland", "Borland Debug Records"), NULL],
    ),
    ofmt(
        "win32",
        "Microsoft extended COFF for Win32 (i386)",
        ".obj",
        32,
        &[dfmt("cv8", "Codeview 8+")],
    ),
    ofmt(
        "win64",
        "Microsoft extended COFF for Win64 (x86-64)",
        ".obj",
        64,
        &[dfmt("cv8", "Codeview 8+")],
    ),
    ofmt(
        "ieee",
        "IEEE-695 (LADsoft variant) object file format",
        ".o",
        32,
        &[dfmt("ladsoft", "LADsoft Debug Records"), NULL],
    ),
    ofmt(
        "macho32",
        "Mach-O i386 (Mach, including MacOS X and variants)",
        ".o",
        32,
        &[dfmt("dwarf", "Mach-O i386 dwarf for Darwin/MacOS")],
    ),
    ofmt(
        "macho64",
        "Mach-O x86-64 (Mach, including MacOS X and variants)",
        ".o",
        64,
        &[dfmt("dwarf", "Mach-O x86-64 dwarf for Darwin/MacOS")],
    ),
    ofmt(
        "dbg",
        "Trace of all info passed to output stage",
        ".dbg",
        64,
        &[
            dfmt("debug", "Trace of all info passed to debug stage"),
            NULL,
        ],
    ),
];

const ALIASES: [(&str, &str); 6] = [
    ("elf", "elf32"),
    ("macho", "macho32"),
    ("omf", "obj"),
    ("omf2", "obj2"),
    ("os2", "obj2"),
    ("win", "win32"),
];

pub(crate) fn default_ofmt() -> &'static Ofmt {
    let [first, ..] = &DRIVERS;
    first
}

fn driver(name: &[u8]) -> Option<&'static Ofmt> {
    DRIVERS
        .iter()
        .find(|driver| name.eq_ignore_ascii_case(driver.shortname.as_bytes()))
}

/// The format and the name that macros see, which may be an alias.
pub(crate) fn ofmt_find(name: &[u8]) -> Option<(&'static Ofmt, &'static str)> {
    if let Some(driver) = driver(name) {
        return Some((driver, driver.shortname));
    }
    let (alias, target) = ALIASES
        .iter()
        .find(|(alias, _)| name.eq_ignore_ascii_case(alias.as_bytes()))?;
    Some((driver(target.as_bytes())?, alias))
}

pub(crate) fn dfmt_find(ofmt: &Ofmt, name: &[u8]) -> Option<&'static Dfmt> {
    ofmt.debug_formats
        .iter()
        .find(|format| name.eq_ignore_ascii_case(format.shortname.as_bytes()))
}

impl Dfmt {
    pub(crate) fn is_null(&self) -> bool {
        self.shortname == NULL_NAME
    }
}

pub(crate) fn ofmt_list(default: &Ofmt) -> String {
    let mut text = String::new();
    for driver in &DRIVERS {
        let mark = if driver == default { " [default]" } else { "" };
        let line = format!(
            "       {:<20} {}{mark}\n",
            driver.shortname, driver.fullname
        );
        text.push_str(&line);
    }
    for (alias, target) in ALIASES {
        text.push_str(&format!("       {alias:<20} Alias for \"{target}\"\n"));
    }
    text
}

pub(crate) fn dfmt_list() -> String {
    let mut text = String::new();
    for driver in &DRIVERS {
        let mut prefix = format!("{}:", driver.shortname);
        let mut mark = " [default]";
        for format in driver.debug_formats {
            if !format.is_null() {
                let line = format!(
                    "       {prefix:<10} {:<9} {}{mark}\n",
                    format.shortname, format.fullname
                );
                text.push_str(&line);
            }
            prefix.clear();
            mark = "";
        }
    }
    text
}

impl Core<'_> {
    /// Makes room in a buffer that the source can make as large as it wants.
    fn reserve(&mut self, buffer: &mut Vec<u8>, size: u64) -> Result<usize, Halt> {
        self.meter.add(size);
        self.check_budget()?;
        let size = usize::try_from(size).ok();
        // A large buffer may not fit into the memory twice, so it grows by less then.
        let fits = |&size: &usize| {
            let less = size.saturating_add(buffer.len() / 8);
            buffer.try_reserve(size).is_ok() || buffer.try_reserve_exact(less).is_ok()
        };
        match size.filter(fits) {
            Some(size) => Ok(buffer.len().wrapping_add(size)),
            None => Err(self.out_of_memory()),
        }
    }

    pub(crate) fn append(&mut self, buffer: &mut Vec<u8>, bytes: &[u8]) -> Result<(), Halt> {
        self.reserve(buffer, bytes.len() as u64)?;
        buffer.extend_from_slice(bytes);
        Ok(())
    }

    /// Adds zeros.
    pub(crate) fn grow(&mut self, buffer: &mut Vec<u8>, size: u64) -> Result<(), Halt> {
        let end = self.reserve(buffer, size)?;
        buffer.resize(end, 0);
        Ok(())
    }

    /// Keeps the special text of a symbol as the scanner has left it.
    fn keep_scanned(&mut self, text: &[u8]) {
        let after = self.scan.text(0);
        if self.scanned.is_none() && after != text {
            self.scanned = Some((text.len(), after.to_vec()));
        }
    }

    /// Evaluates the size of a symbol. The flag tells that it depends on later labels.
    fn symbol_size(
        &mut self,
        be: &mut dyn Backend,
        text: &[u8],
        critical: bool,
    ) -> Result<(Option<i32>, bool), Halt> {
        let mut forward = 0;
        let mut tv = TokenVal::invalid();
        self.scan.reset(text);
        let value = self.evaluate(be, &mut tv, &mut forward, critical, None)?;
        self.keep_scanned(text);
        self.scan.size = critical.then_some(text.len());
        if forward != 0 && !critical {
            return Ok((None, true));
        }
        let Some(value) = value else {
            return Ok((None, false));
        };
        if !is_simple(&value) {
            self.nonfatal("cannot use relocatable expression as symbol size")?;
            return Ok((None, false));
        }
        Ok((Some(reloc_value(&value) as i32), false))
    }
}

/// The writer of a format, if it is ported.
pub(crate) fn backend(ofmt: &Ofmt) -> Option<Box<dyn Backend>> {
    match ofmt.shortname {
        "bin" => Some(Box::new(Bin::new(BinKind::Bin))),
        "ith" => Some(Box::new(Bin::new(BinKind::Ith))),
        "srec" => Some(Box::new(Bin::new(BinKind::Srec))),
        "aout" => Some(Box::new(Aout::new(AoutKind::Linux))),
        "aoutb" => Some(Box::new(Aout::new(AoutKind::Bsd))),
        "as86" => Some(Box::new(As86::default())),
        "dbg" => Some(Box::new(Dbg::new())),
        "elf32" => Some(Box::new(Elf::new(ElfKind::Elf32))),
        "elfx32" => Some(Box::new(Elf::new(ElfKind::Elfx32))),
        "elf64" => Some(Box::new(Elf::new(ElfKind::Elf64))),
        "coff" => Some(Box::new(Coff::new(CoffKind::Coff))),
        "win32" => Some(Box::new(Coff::new(CoffKind::Win32))),
        "win64" => Some(Box::new(Coff::new(CoffKind::Win64))),
        "ieee" => Some(Box::new(Ieee::new())),
        "obj" => Some(Box::new(Obj::new(ObjKind::Obj))),
        "obj2" => Some(Box::new(Obj::new(ObjKind::Obj2))),
        "macho32" => Some(Box::new(Macho::new(MachoKind::Macho32))),
        "macho64" => Some(Box::new(Macho::new(MachoKind::Macho64))),
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        let find = |name: &[u8]| ofmt_find(name).map(|(ofmt, name)| (ofmt.shortname, name));
        assert_eq!(find(b"ELF64"), Some(("elf64", "elf64")));
        assert_eq!(find(b"elf"), Some(("elf32", "elf")));
        assert_eq!(find(b"exe"), None);
    }
}
