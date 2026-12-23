//! Formats of the output.

use crate::bytes::bfmt;
use crate::error::Halt;
use crate::generated::directives::Directive;
use crate::labels::LabelType;
use crate::session::Core;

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

    /// Runs before every pass.
    fn reset(&mut self, _cx: &mut Core) -> Result<(), Halt> {
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt>;

    /// Returns the segment with this name, or [`NO_SEG`](crate::exprlib::NO_SEG). Without a
    /// name this is the segment where a pass starts.
    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt>;

    /// May move a label at the current place to another segment. Returns the segment and
    /// whether the offset stays the same there.
    fn herelabel(
        &mut self,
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

    fn segbase(&mut self, segment: i32) -> i32 {
        segment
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

/// Raw bytes. Empty files are all that it writes so far.
#[derive(Default)]
struct Bin {
    /// The segment of the start of `.text` in the file.
    start_index: i32,
    /// The segment of the start of `.text` in memory.
    vstart_index: i32,
}

impl Backend for Bin {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.start_index = cx.seg_alloc();
        self.vstart_index = cx.seg_alloc();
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
            // The map file needs the labels when it is ported.
            Ok(())
        }
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        if name.is_some() {
            return Err(cx.not_ported("sections in this output format"));
        }
        *bits = 16;
        Ok(self.vstart_index)
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        match (directive, value) {
            (Directive::D_ORG | Directive::D_MAP, None) => Ok(DirResult::Ok),
            (Directive::D_ORG | Directive::D_MAP, _) => {
                Err(cx.not_ported("directives of this output format"))
            }
            _ => Ok(DirResult::Unknown),
        }
    }

    fn cleanup(&mut self, _cx: &mut Core) -> Result<(), Halt> {
        Ok(())
    }
}

/// The writer of a format, if it is ported.
pub(crate) fn backend(ofmt: &Ofmt) -> Option<Box<dyn Backend>> {
    match ofmt.shortname {
        "bin" => Some(Box::<Bin>::default()),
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
