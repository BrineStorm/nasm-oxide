//! The `elf32`, `elfx32` and `elf64` formats.

use std::collections::HashMap;

use super::rbtree::RbTree;
use super::{Backend, Dfmt, DirResult, Symbol, SymbolKind};
use crate::assemble::{Legacy, LegacyKind};
use crate::bytes::{at, bfmt, from, is_space, upto};
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_OTHER, WARN_ZEROING};
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::srcfile::FileName;
use debug::{DWARF_SYMBOLS, Debug};

mod debug;

const SHT_NULL: u32 = 0;
const SHT_PROGBITS: u32 = 1;
const SHT_SYMTAB: u32 = 2;
const SHT_STRTAB: u32 = 3;
const SHT_RELA: u32 = 4;
const SHT_NOTE: u32 = 7;
const SHT_NOBITS: u32 = 8;
const SHT_REL: u32 = 9;
const SHT_INIT_ARRAY: u32 = 14;
const SHT_FINI_ARRAY: u32 = 15;
const SHT_PREINIT_ARRAY: u32 = 16;
const SHT_SYMTAB_SHNDX: u32 = 18;

const SHF_WRITE: u32 = 1;
const SHF_ALLOC: u32 = 2;
const SHF_EXECINSTR: u32 = 4;
const SHF_MERGE: u32 = 0x10;
const SHF_STRINGS: u32 = 0x20;
const SHF_TLS: u32 = 0x400;

const SHN_UNDEF: i32 = 0;
const SHN_LORESERVE: i32 = 0xff00;
const SHN_XINDEX: u16 = 0xffff;
/// The special sections are negative here, so that they differ from real ones.
const XSHN_ABS: i32 = -15;
const XSHN_COMMON: i32 = -14;

const STB_LOCAL: u8 = 0;
const STB_GLOBAL: u8 = 1;
const STB_WEAK: u8 = 2;

const STT_NOTYPE: u8 = 0;
const STT_OBJECT: u8 = 1;
const STT_FUNC: u8 = 2;
const STT_SECTION: u8 = 3;
const STT_FILE: u8 = 4;
const STT_TLS: u8 = 6;
const STT_GNU_IFUNC: u8 = 10;

const STV_DEFAULT: u8 = 0;
const STV_INTERNAL: u8 = 1;
const STV_HIDDEN: u8 = 2;
const STV_PROTECTED: u8 = 3;

const EM_386: u16 = 3;
const EM_X86_64: u16 = 62;

const R_386_32: u32 = 1;
const R_386_PC32: u32 = 2;
const R_386_GOT32: u32 = 3;
const R_386_PLT32: u32 = 4;
const R_386_GOTOFF: u32 = 9;
const R_386_GOTPC: u32 = 10;
const R_386_TLS_IE: u32 = 15;
const R_386_16: u32 = 20;
const R_386_PC16: u32 = 21;
const R_386_8: u32 = 22;
const R_386_PC8: u32 = 23;

const R_X86_64_64: u32 = 1;
const R_X86_64_PC32: u32 = 2;
const R_X86_64_GOT32: u32 = 3;
const R_X86_64_PLT32: u32 = 4;
const R_X86_64_GOTPCREL: u32 = 9;
const R_X86_64_32: u32 = 10;
const R_X86_64_32S: u32 = 11;
const R_X86_64_16: u32 = 12;
const R_X86_64_PC16: u32 = 13;
const R_X86_64_8: u32 = 14;
const R_X86_64_PC8: u32 = 15;
const R_X86_64_GOTTPOFF: u32 = 22;
const R_X86_64_PC64: u32 = 24;
const R_X86_64_GOTOFF64: u32 = 25;
const R_X86_64_GOTPC32: u32 = 26;
const R_X86_64_GOT64: u32 = 27;
const R_X86_64_GOTPCREL64: u32 = 28;

/// Sections start at multiples of this in the file.
const SEC_FILEALIGN: u64 = 16;
/// The header takes this much in the 32-bit formats too.
const HEADER_SIZE: u64 = 64;
/// `FILENAME_MAX` of Linux without the zero at the end.
const NAME_MAX: usize = 4095;

const NO_SEGMENT_BASE: &str = "ELF format does not support segment base references";
const NO_SUCH_WRT: &str = "ELF format does not support this use of WRT";
const NO_64_BITS: &str = "32-bit ELF format does not support 64-bit relocations";

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum ElfKind {
    Elf32,
    Elfx32,
    Elf64,
}

/// The type, the flags, the alignment and the size of an entry. A negative number counts pointers.
type Known = (u32, u32, i8, i8);

fn known_section(name: &[u8]) -> Known {
    const A: u32 = SHF_ALLOC;
    const W: u32 = SHF_WRITE;
    match name {
        b".text" => (SHT_PROGBITS, A | SHF_EXECINSTR, 16, 0),
        b".rodata" | b".lrodata" => (SHT_PROGBITS, A, 4, 0),
        b".data" | b".ldata" => (SHT_PROGBITS, A | W, 4, 0),
        b".bss" | b".lbss" => (SHT_NOBITS, A | W, 4, 0),
        b".tdata" => (SHT_PROGBITS, A | W | SHF_TLS, 4, 0),
        b".tbss" => (SHT_NOBITS, A | W | SHF_TLS, 4, 0),
        b".comment" => (SHT_PROGBITS, 0, 1, 0),
        b".preinit_array" => (SHT_PREINIT_ARRAY, A, -1, -1),
        b".init_array" => (SHT_INIT_ARRAY, A, -1, -1),
        b".fini_array" => (SHT_FINI_ARRAY, A, -1, -1),
        b".note" => (SHT_NOTE, 0, 4, 0),
        _ => (SHT_PROGBITS, A, 1, 0),
    }
}

/// The name, the size and the alignment.
const SIZE_UNITS: [(&str, i8, i8); 11] = [
    ("byte", 1, 1),
    ("word", 2, 2),
    ("dword", 4, 4),
    ("qword", 8, 8),
    ("tword", 10, 2),
    ("tbyte", 10, 2),
    ("oword", 16, 16),
    ("xword", 16, 16),
    ("yword", 32, 32),
    ("zword", 64, 64),
    ("pointer", -1, -1),
];

/// The attributes in a `SECTION` directive.
#[derive(Default)]
struct Attributes {
    flags_and: u32,
    flags_or: u32,
    align: u64,
    entsize: u64,
    /// Zero if there is none.
    kind: u32,
}

impl Attributes {
    fn flag(&mut self, flag: u32, on: bool) {
        self.flags_and |= flag;
        if on {
            self.flags_or |= flag;
        } else {
            self.flags_or &= !flag;
        }
    }

    /// Applies an attribute without a value.
    fn plain(&mut self, name: &[u8]) -> bool {
        match name.to_ascii_lowercase().as_slice() {
            b"alloc" => self.flag(SHF_ALLOC, true),
            b"noalloc" => self.flag(SHF_ALLOC, false),
            b"exec" => self.flag(SHF_EXECINSTR, true),
            b"noexec" => self.flag(SHF_EXECINSTR, false),
            b"write" => self.flag(SHF_WRITE, true),
            b"nowrite" | b"readonly" => self.flag(SHF_WRITE, false),
            b"tls" => self.flag(SHF_TLS, true),
            b"notls" => self.flag(SHF_TLS, false),
            b"merge" => self.flag(SHF_MERGE, true),
            b"nomerge" => self.flag(SHF_MERGE, false),
            b"strings" => self.flag(SHF_STRINGS, true),
            b"nostrings" => self.flag(SHF_STRINGS, false),
            b"progbits" => self.kind = SHT_PROGBITS,
            b"nobits" => self.kind = SHT_NOBITS,
            b"note" => self.kind = SHT_NOTE,
            b"preinit_array" => self.kind = SHT_PREINIT_ARRAY,
            b"init_array" => self.kind = SHT_INIT_ARRAY,
            b"fini_array" => self.kind = SHT_FINI_ARRAY,
            _ => return false,
        }
        true
    }
}

struct Reloc {
    address: u64,
    addend: i64,
    symbol: RelocSymbol,
    kind: u32,
}

#[derive(Clone, Copy)]
enum RelocSymbol {
    Index(u32),
    /// The number among the global symbols.
    Global(u32),
}

struct Section {
    name: Vec<u8>,
    /// Empty for sections without data in the file.
    data: Vec<u8>,
    length: u64,
    index: i32,
    shndx: u32,
    /// The offset of the name.
    strpos: u32,
    kind: u32,
    flags: u32,
    align: u64,
    entsize: u64,
    relocs: Vec<Reloc>,
    /// The global symbols by offset.
    globals: RbTree,
}

#[derive(Default)]
struct ElfSymbol {
    strpos: u32,
    section: i32,
    info: u8,
    other: u8,
    size: i32,
    /// The offset, or the alignment of a common variable.
    value: u64,
}

impl ElfSymbol {
    fn is_local(&self) -> bool {
        self.info >> 4 == STB_LOCAL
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
    gottpoff: i32,
    tlsie: i32,
}

#[derive(Default)]
struct SymbolTable {
    data: Vec<u8>,
    /// The numbers of sections that need more than 16 bits.
    indexes: Option<Vec<u8>>,
    count: usize,
}

/// A line of the section table.
#[derive(Default)]
struct Header<'a> {
    name: u32,
    kind: u32,
    flags: u32,
    data: Option<&'a [u8]>,
    length: u64,
    link: u32,
    info: u32,
    align: u64,
    entsize: u64,
}

pub(super) struct Elf {
    kind: ElfKind,
    sections: Vec<Section>,
    by_name: HashMap<Vec<u8>, usize>,
    /// The key is half of the segment number.
    by_index: HashMap<i32, usize>,
    /// The names of all sections in the file.
    names: Vec<u8>,
    name_count: u32,
    symbols: Vec<ElfSymbol>,
    strings: Vec<u8>,
    locals: u32,
    globals: u32,
    /// The global symbols from other files by segment.
    externals: HashMap<i32, u32>,
    /// The symbols with sizes that are not known yet.
    forward: HashMap<Vec<u8>, Vec<usize>>,
    default_segment: i32,
    special: Special,
    osabi: u8,
    abi_version: u8,
    debug: Debug,
}

pub(super) fn word_end(text: &[u8]) -> usize {
    text.iter().position(|&c| is_space(c)).unwrap_or(text.len())
}

pub(super) fn skip_blanks(text: &[u8]) -> &[u8] {
    let start = text.iter().position(|&c| !is_space(c));
    from(text, start.unwrap_or(text.len()))
}

/// The first word and the text after it.
fn get_word(text: &[u8]) -> (Option<&[u8]>, &[u8]) {
    let text = skip_blanks(text);
    let end = word_end(text);
    let word = Some(upto(text, end)).filter(|word| !word.is_empty());
    (word, from(text, end.wrapping_add(1)))
}

/// The name and the value of an option, and the text after it.
type OptVal<'a> = (&'a [u8], Option<&'a [u8]>, &'a [u8]);

fn opt_val(text: &[u8]) -> Option<OptVal<'_>> {
    let (word, rest) = get_word(text);
    let word = word?;
    if let Some(sign) = word.iter().position(|&c| c == b'=') {
        let name = upto(word, sign);
        if name.is_empty() {
            return None;
        }
        let value = from(word, sign.wrapping_add(1));
        if value.is_empty() {
            let (value, rest) = get_word(rest);
            return Some((name, value, rest));
        }
        return Some((name, Some(value), rest));
    }
    if let Some(text) = skip_blanks(rest).strip_prefix(b"=") {
        let (value, rest) = get_word(text);
        return Some((word, value, rest));
    }
    Some((word, None, rest))
}

/// The number of a section, or another number if it does not fit.
fn shndx(section: i32, overflow: u16) -> u16 {
    if section < SHN_LORESERVE {
        section as u16
    } else {
        overflow
    }
}

fn padding(length: u64) -> u64 {
    length.wrapping_neg() & SEC_FILEALIGN.wrapping_sub(1)
}

impl Elf {
    pub(super) fn new(kind: ElfKind) -> Elf {
        Elf {
            kind,
            sections: Vec::new(),
            by_name: HashMap::new(),
            by_index: HashMap::new(),
            names: Vec::new(),
            name_count: 0,
            symbols: Vec::new(),
            strings: Vec::new(),
            locals: 0,
            globals: 0,
            externals: HashMap::new(),
            forward: HashMap::new(),
            default_segment: NO_SEG,
            special: Special::default(),
            osabi: 0,
            abi_version: 0,
            debug: Debug::None,
        }
    }

    fn is_64(&self) -> bool {
        self.kind == ElfKind::Elf64
    }

    fn word(&self) -> u64 {
        if self.is_64() { 8 } else { 4 }
    }

    fn to_bytes(&self, value: i8) -> u64 {
        let bytes = u64::from(value.unsigned_abs());
        if value < 0 {
            bytes.wrapping_mul(self.word())
        } else {
            bytes
        }
    }

    /// A number with the size of a pointer.
    fn put_word(&self, out: &mut Vec<u8>, value: u64) {
        out.extend_from_slice(upto(&value.to_le_bytes(), self.word() as usize));
    }

    /// Returns the number of the section and the offset of its name.
    fn add_name(&mut self, first: &str, second: &[u8]) -> (u32, u32) {
        let position = self.names.len() as u32;
        self.names.extend_from_slice(first.as_bytes());
        self.names.extend_from_slice(second);
        self.names.push(0);
        let number = self.name_count;
        self.name_count = number.wrapping_add(1);
        (number, position)
    }

    fn attributes(
        &mut self,
        cx: &mut Core,
        section: &[u8],
        text: &[u8],
    ) -> Result<Attributes, Halt> {
        let mut result = Attributes::default();
        let mut align = 0u64;
        let mut unit_align = 0;
        if skip_blanks(text).is_empty() {
            return Ok(result);
        }

        let tail = std::mem::take(&mut cx.directive_tail);
        let mut tail = tail.as_slice();
        let mut rest = text;
        while let Some((name, mut value, next)) = opt_val(rest) {
            // After a final word like `align=` the value is what follows the bracket.
            let open = skip_blanks(rest).strip_suffix(b"=") == Some(name);
            rest = next;
            if open {
                (value, rest) = get_word(std::mem::take(&mut tail));
            }
            if name.eq_ignore_ascii_case(b"align") {
                let Some(value) = value else {
                    cx.nonfatal("section align without value specified")?;
                    continue;
                };
                let number = cx.readnum(value)?.unwrap_or(0).unsigned();
                if number != 0 && !number.is_power_of_two() {
                    let number = number.signed();
                    let msg = bfmt!("section alignment ", number, " is not a power of two");
                    cx.nonfatal(msg)?;
                } else {
                    align = align.max(number);
                }
            } else if !result.plain(name) {
                let star = name.iter().position(|&c| c == b'*');
                let (length, count) = match star {
                    Some(star) => {
                        let count = cx.readnum(from(name, star.wrapping_add(1)))?;
                        // The character before the star is not a part of the unit.
                        (star.wrapping_sub(1), count.unwrap_or(0).unsigned())
                    }
                    None => (name.len(), 1),
                };
                let unit = SIZE_UNITS.iter().find(|(unit, _, _)| {
                    let start = unit.as_bytes().get(..length);
                    start.is_some_and(|start| start.eq_ignore_ascii_case(upto(name, length)))
                });
                if let Some(&(_, size, align)) = unit {
                    result.entsize = self.to_bytes(size).wrapping_mul(count);
                    unit_align = self.to_bytes(align);
                } else {
                    let msg = bfmt!(
                        "unknown section attribute '",
                        name,
                        "' ignored on declaration of section `",
                        section,
                        "'"
                    );
                    cx.warn(WARN_OTHER, msg)?;
                }
            }
        }

        if matches!(
            result.kind,
            SHT_PREINIT_ARRAY | SHT_INIT_ARRAY | SHT_FINI_ARRAY
        ) {
            if unit_align == 0 {
                unit_align = self.word();
            }
            if result.entsize == 0 {
                result.entsize = self.word();
            }
        }
        if align == 0 {
            align = unit_align.max(1);
        }
        result.align = align;
        Ok(result)
    }

    fn make_section(&mut self, cx: &mut Core, name: &[u8], kind: u32, flags: u32) -> usize {
        let index = if name == b".text" {
            self.default_segment
        } else {
            cx.seg_alloc()
        };
        cx.meter.keep(name.len().saturating_mul(6));
        let (shndx, strpos) = self.add_name("", name);
        let number = self.sections.len();
        self.sections.push(Section {
            name: name.to_vec(),
            data: Vec::new(),
            length: 0,
            index,
            shndx,
            strpos,
            kind,
            flags,
            align: 0,
            entsize: 0,
            relocs: Vec::new(),
            globals: RbTree::new(),
        });
        self.by_name.insert(name.to_vec(), number);
        self.by_index.insert(index >> 1, number);
        number
    }

    fn find(&self, segment: i32) -> Option<(usize, &Section)> {
        let number = *self.by_index.get(&(segment >> 1))?;
        Some((number, self.sections.get(number)?))
    }

    /// Finds or creates a section from the text of a `SECTION` directive.
    fn declare(&mut self, cx: &mut Core, text: &[u8]) -> Result<i32, Halt> {
        let end = word_end(text);
        let name = upto(text, end);
        let given = self.attributes(cx, name, from(text, end.wrapping_add(1)))?;
        if matches!(
            name,
            b".shstrtab" | b".strtab" | b".symtab" | b".symtab_shndx"
        ) {
            let msg = bfmt!("attempt to redefine reserved section name `", name, "'");
            cx.nonfatal(msg)?;
            return Ok(NO_SEG);
        }

        let Attributes {
            flags_and,
            flags_or,
            mut align,
            mut entsize,
            mut kind,
        } = given;
        let number = if let Some(&number) = self.by_name.get(name) {
            number
        } else {
            let known = known_section(name);
            if kind == 0 {
                kind = known.0;
            }
            if align == 0 {
                align = self.to_bytes(known.2);
            }
            if entsize == 0 {
                entsize = self.to_bytes(known.3);
            }
            let flags = (known.1 & !flags_and) | flags_or;
            self.make_section(cx, name, kind, flags)
        };
        let Some(section) = self.sections.get_mut(number) else {
            return Ok(NO_SEG);
        };

        if (kind != 0 && section.kind != kind)
            || section.flags & flags_and != flags_or
            || (entsize != 0 && section.entsize != 0 && entsize != section.entsize)
        {
            let msg = bfmt!(
                "incompatible section attributes ignored on redeclaration of section `",
                name,
                "'"
            );
            cx.warn(WARN_OTHER, msg)?;
        }
        section.align = section.align.max(align);
        if section.entsize == 0 {
            section.entsize = entsize;
        }
        if flags_or & SHF_MERGE != 0 && section.entsize == 0 {
            if section.flags & SHF_STRINGS == 0 {
                cx.nonfatal(
                    "section attribute merge specified without an entry size or `strings'",
                )?;
            }
            section.entsize = 1;
        }
        Ok(section.index)
    }

    /// Creates the section `.text` for code before any `SECTION` directive.
    fn declare_text(&mut self, cx: &mut Core, segment: i32) -> Result<(), Halt> {
        if self.declare(cx, b".text")? == segment {
            Ok(())
        } else {
            Err(cx.panic("strange segment conditions in ELF driver"))
        }
    }

    /// Sets the size that was not known in the first pass.
    fn fix_size(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let Some(number) = self.forward.get_mut(&symbol.name).and_then(Vec::pop) else {
            return Ok(());
        };
        let special = symbol.special.as_deref().unwrap_or_default();
        let text = skip_blanks(from(special, word_end(special)));
        let (size, _) = cx.symbol_size(self, text, true)?;
        if let Some(size) = size {
            if let Some(symbol) = self.symbols.get_mut(number) {
                symbol.size = size;
            }
        }
        Ok(())
    }

    fn add_reloc(&mut self, number: usize, segment: i32, addend: i64, kind: u32) {
        let symbol = if segment == NO_SEG {
            RelocSymbol::Index(0)
        } else if let Some((_, section)) = self.find(segment) {
            RelocSymbol::Index(section.shndx.wrapping_add(1))
        } else {
            RelocSymbol::Global(self.externals.get(&segment).copied().unwrap_or(0))
        };
        self.push_reloc(number, addend, symbol, kind);
    }

    fn push_reloc(&mut self, number: usize, addend: i64, symbol: RelocSymbol, kind: u32) {
        if let Some(section) = self.sections.get_mut(number) {
            section.relocs.push(Reloc {
                address: section.length,
                addend,
                symbol,
                kind,
            });
        }
    }

    /// Adds a relocation to a global symbol instead of its section. Some kinds need the exact
    /// address of the symbol. Returns the offset from it.
    fn add_symbol_reloc(
        &mut self,
        cx: &mut Core,
        number: usize,
        place: (i32, i64),
        distance: i64,
        kind: u32,
        exact: bool,
    ) -> Result<i64, Halt> {
        let (segment, offset) = place;
        let Some((_, section)) = self.find(segment) else {
            if exact && offset != 0 {
                cx.nonfatal("invalid access to an external symbol")?;
            } else {
                self.add_reloc(number, segment, offset.wrapping_sub(distance), kind);
            }
            return Ok(0);
        };
        let key = offset.unsigned();
        let found = section.globals.search(key, &cx.meter);
        let Some((start, global)) = found.filter(|(start, _)| !exact || *start == key) else {
            cx.nonfatal("unable to find a suitable global symbol for this reference")?;
            return Ok(0);
        };
        let addend = offset.wrapping_sub(distance);
        let addend = addend.wrapping_sub(start.signed());
        self.push_reloc(number, addend, RelocSymbol::Global(global), kind);
        Ok(addend)
    }

    /// Adds the relocation for an address in `elf32`. Returns the value to write.
    fn address_32(&mut self, cx: &mut Core, number: usize, data: &Legacy) -> Result<i64, Halt> {
        let (segment, wrt, size) = (data.segment, data.wrt, data.size);
        let mut value = data.address;
        if segment == NO_SEG {
            return Ok(value);
        }
        if segment & 1 != 0 {
            cx.nonfatal(NO_SEGMENT_BASE)?;
            return Ok(value);
        }
        let plain = match size {
            1 => Some(R_386_8),
            2 => Some(R_386_16),
            4 => Some(R_386_32),
            _ => None,
        };
        let place = (segment, value);
        let mut fits = size == 4;
        if wrt == NO_SEG {
            fits = plain.is_some();
            if let Some(kind) = plain {
                self.add_reloc(number, segment, 0, kind);
            }
        } else if wrt == self.special.gotpc {
            // The source has the distance from the start of the section, the file has it from here.
            let length = self.sections.get(number).map_or(0, |s| s.length);
            value = value.wrapping_add(length.signed());
            self.add_reloc(number, segment, 0, R_386_GOTPC);
        } else if wrt == self.special.gotoff {
            self.add_reloc(number, segment, 0, R_386_GOTOFF);
        } else if wrt == self.special.tlsie {
            value = self.add_symbol_reloc(cx, number, place, 0, R_386_TLS_IE, true)?;
        } else if wrt == self.special.got {
            value = self.add_symbol_reloc(cx, number, place, 0, R_386_GOT32, true)?;
        } else if wrt == self.special.sym {
            fits = plain.is_some();
            if let Some(kind) = plain {
                value = self.add_symbol_reloc(cx, number, place, 0, kind, false)?;
            }
        } else {
            fits = true;
            cx.nonfatal(if wrt == self.special.plt {
                "ELF format cannot produce non-PC-relative PLT references"
            } else {
                NO_SUCH_WRT
            })?;
        }
        if !fits {
            let bits = size.wrapping_mul(8);
            cx.nonfatal(bfmt!("Unsupported ", bits, "-bit ELF relocation"))?;
        }
        Ok(value)
    }

    /// Adds the relocation for a distance in `elf32`. Returns the value to write.
    fn relative_32(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        distance: i64,
    ) -> Result<i64, Halt> {
        let (segment, wrt) = (data.segment, data.wrt);
        if data.size == 8 {
            cx.nonfatal(NO_64_BITS)?;
            return Ok(0);
        }
        let value = data.address.wrapping_sub(distance);
        if segment == data.segto {
            return Err(cx.panic(if data.size == 4 {
                "intra-segment OUT_REL4ADR"
            } else {
                "assertion segment != segto failed in elf32_out at output/outelf.c:1233"
            }));
        }
        if segment != NO_SEG && segment & 1 != 0 {
            cx.nonfatal(NO_SEGMENT_BASE)?;
        } else if wrt == NO_SEG {
            let kind = match data.size {
                1 => R_386_PC8,
                2 => R_386_PC16,
                _ => R_386_PC32,
            };
            self.add_reloc(number, segment, 0, kind);
        } else if data.size != 4 {
            let bits = data.size.wrapping_mul(8);
            cx.nonfatal(bfmt!("Unsupported ", bits, "-bit ELF relocation"))?;
        } else if wrt == self.special.plt {
            self.add_reloc(number, segment, 0, R_386_PLT32);
        } else if [self.special.gotpc, self.special.gotoff, self.special.got].contains(&wrt) {
            cx.nonfatal("ELF format cannot produce PC-relative GOT references")?;
        } else {
            cx.nonfatal(NO_SUCH_WRT)?;
        }
        Ok(value)
    }

    /// Adds the relocation for an address in `elf64` and `elfx32`. Returns the value to write.
    fn address_64(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        signed: bool,
    ) -> Result<i64, Halt> {
        let (segment, wrt, size) = (data.segment, data.wrt, data.size);
        let value = data.address;
        if segment == NO_SEG {
            return Ok(value);
        }
        if segment & 1 != 0 {
            cx.nonfatal(NO_SEGMENT_BASE)?;
            return Ok(value);
        }
        let plain = match size {
            1 => Some(R_X86_64_8),
            2 => Some(R_X86_64_16),
            4 if signed => Some(R_X86_64_32S),
            4 => Some(R_X86_64_32),
            8 => Some(R_X86_64_64),
            _ => None,
        };
        let format = if self.is_64() { "elf64" } else { "elfx32" };
        let place = (segment, value);
        if wrt == NO_SEG {
            let Some(kind) = plain else {
                return Err(cx.panic(bfmt!("internal error ", format, "-hpa-871")));
            };
            self.add_reloc(number, segment, value, kind);
        } else if wrt == self.special.gotpc {
            // The source has the distance from the start of the section, the file has it from here.
            let length = self.sections.get(number).map_or(0, |s| s.length);
            let value = value.wrapping_add(length.signed());
            self.add_reloc(number, segment, value, R_X86_64_GOTPC32);
        } else if wrt == self.special.gotoff {
            if !self.is_64() {
                cx.nonfatal("ELFX32 doesn't support R_X86_64_GOTOFF64")?;
                return Ok(value);
            }
            if size != 8 {
                cx.nonfatal("ELF64 requires ..gotoff references to be qword")?;
                return Ok(value);
            }
            self.add_reloc(number, segment, value, R_X86_64_GOTOFF64);
        } else if wrt == self.special.got {
            let kind = match size {
                4 => R_X86_64_GOT32,
                8 if self.is_64() => R_X86_64_GOT64,
                _ => {
                    cx.nonfatal("invalid ..got reference")?;
                    return Ok(value);
                }
            };
            self.add_symbol_reloc(cx, number, place, 0, kind, true)?;
        } else if wrt == self.special.sym {
            let Some(kind) = plain else {
                return Err(cx.panic(bfmt!("internal error ", format, "-hpa-903")));
            };
            self.add_symbol_reloc(cx, number, place, 0, kind, false)?;
        } else {
            cx.nonfatal(if wrt == self.special.plt {
                "ELF format cannot produce non-PC-relative PLT references"
            } else {
                NO_SUCH_WRT
            })?;
            return Ok(value);
        }
        Ok(0)
    }

    /// Adds the relocation for a distance in `elf64` and `elfx32`. Returns the value to write.
    fn relative_64(
        &mut self,
        cx: &mut Core,
        number: usize,
        data: &Legacy,
        distance: i64,
    ) -> Result<i64, Halt> {
        let (segment, wrt, size) = (data.segment, data.wrt, data.size);
        if size == 8 && !self.is_64() {
            cx.nonfatal(NO_64_BITS)?;
            return Ok(0);
        }
        let value = data.address.wrapping_sub(distance);
        if segment == data.segto {
            let name = match size {
                4 => "REL4ADR",
                8 => "REL8ADR",
                _ => "REL1ADR",
            };
            return Err(cx.panic(bfmt!("intra-segment OUT_", name)));
        }
        if segment == NO_SEG {
            return Ok(value);
        }
        let format = if self.is_64() { "ELF64" } else { "ELFX32" };
        if segment & 1 != 0 {
            let format = if size < 4 { "ELF" } else { format };
            let msg = bfmt!(format, " format does not support segment base references");
            cx.nonfatal(msg)?;
            return Ok(value);
        }
        if wrt == NO_SEG {
            let kind = match size {
                1 => R_X86_64_PC8,
                2 => R_X86_64_PC16,
                4 => R_X86_64_PC32,
                _ => R_X86_64_PC64,
            };
            self.add_reloc(number, segment, value, kind);
            return Ok(0);
        }
        if size < 4 {
            let word = if self.is_64() {
                "Unsupported "
            } else {
                "unsupported "
            };
            let bits = size.wrapping_mul(8);
            cx.nonfatal(bfmt!(word, bits, "-bit ELF relocation"))?;
            return Ok(value);
        }

        let kind = if wrt == self.special.gotpc || wrt == self.special.got {
            Some(if size == 4 {
                R_X86_64_GOTPCREL
            } else {
                R_X86_64_GOTPCREL64
            })
        } else if size != 4 {
            None
        } else if wrt == self.special.plt {
            Some(R_X86_64_PLT32)
        } else if wrt == self.special.gottpoff {
            Some(R_X86_64_GOTTPOFF)
        } else {
            None
        };
        if let Some(kind) = kind {
            let place = (segment, data.address);
            self.add_symbol_reloc(cx, number, place, distance, kind, true)?;
            return Ok(0);
        }
        if wrt == self.special.gotoff {
            cx.nonfatal(match (self.is_64(), size) {
                (false, _) => "invalid ..gotoff reference",
                (true, 4) => "ELF64 requires ..gotoff references to be qword absolute",
                _ => "ELF64 requires ..gotoff references to be absolute",
            })?;
        } else if wrt == self.special.gottpoff {
            cx.nonfatal("ELF64 requires ..gottpoff references to be dword")?;
        } else {
            cx.nonfatal(bfmt!(format, " format does not support this use of WRT"))?;
        }
        Ok(value)
    }

    fn put_symbol(&self, table: &mut SymbolTable, symbol: &ElfSymbol) {
        let large = symbol.section >= SHN_LORESERVE;
        if large && table.indexes.is_none() {
            table.indexes = Some(vec![0; table.count.wrapping_mul(4)]);
        }
        if let Some(indexes) = &mut table.indexes {
            let number = if large { symbol.section } else { 0 };
            indexes.extend_from_slice(&number.to_le_bytes());
        }

        let size = i64::from(symbol.size).unsigned();
        let section = shndx(symbol.section, SHN_XINDEX).to_le_bytes();
        let out = &mut table.data;
        out.extend_from_slice(&symbol.strpos.to_le_bytes());
        if self.is_64() {
            out.extend_from_slice(&[symbol.info, symbol.other]);
            out.extend_from_slice(&section);
            self.put_word(out, symbol.value);
            self.put_word(out, size);
        } else {
            self.put_word(out, symbol.value);
            self.put_word(out, size);
            out.extend_from_slice(&[symbol.info, symbol.other]);
            out.extend_from_slice(&section);
        }
        table.count = table.count.wrapping_add(1);
    }

    /// Returns the table and the count of local symbols.
    fn symbol_table(&self, debug: &[u32]) -> (SymbolTable, u32) {
        let mut table = SymbolTable::default();
        self.put_symbol(&mut table, &ElfSymbol::default());
        let file = ElfSymbol {
            strpos: 1,
            info: STT_FILE,
            section: XSHN_ABS,
            ..ElfSymbol::default()
        };
        self.put_symbol(&mut table, &file);
        let sections = self.sections.iter().map(|section| section.shndx);
        // Without sections the symbols of the debug sections have no type.
        let info = if self.sections.is_empty() {
            0
        } else {
            STT_SECTION
        };
        for number in sections.chain(debug.iter().copied()) {
            let symbol = ElfSymbol {
                info,
                section: number as i32,
                ..ElfSymbol::default()
            };
            self.put_symbol(&mut table, &symbol);
        }
        for symbol in self.symbols.iter().filter(|symbol| symbol.is_local()) {
            self.put_symbol(&mut table, symbol);
        }
        let locals = table.count as u32;
        for symbol in self.symbols.iter().filter(|symbol| !symbol.is_local()) {
            self.put_symbol(&mut table, symbol);
        }
        (table, locals)
    }

    fn reloc_table(&self, relocs: &[Reloc], first_global: u32) -> Vec<u8> {
        let mut out = Vec::new();
        for reloc in relocs {
            let symbol = match reloc.symbol {
                RelocSymbol::Index(index) => index,
                RelocSymbol::Global(number) => first_global.wrapping_add(number),
            };
            let info = if self.is_64() {
                u64::from(symbol) << 32 | u64::from(reloc.kind)
            } else {
                u64::from(symbol) << 8 | u64::from(reloc.kind & 0xff)
            };
            self.put_word(&mut out, reloc.address);
            self.put_word(&mut out, info);
            if self.kind != ElfKind::Elf32 {
                self.put_word(&mut out, reloc.addend.unsigned());
            }
        }
        out
    }

    fn put_header(&self, out: &mut Vec<u8>, header: &Header, position: u64) {
        out.extend_from_slice(&header.name.to_le_bytes());
        out.extend_from_slice(&header.kind.to_le_bytes());
        self.put_word(out, u64::from(header.flags));
        self.put_word(out, 0);
        self.put_word(out, position);
        self.put_word(out, header.length);
        out.extend_from_slice(&header.link.to_le_bytes());
        out.extend_from_slice(&header.info.to_le_bytes());
        self.put_word(out, header.align);
        self.put_word(out, header.entsize);
    }

    /// The header of the file.
    fn file_header(&self, names: u32) -> Vec<u8> {
        let class = if self.is_64() { 2 } else { 1 };
        let machine = if self.kind == ElfKind::Elf32 {
            EM_386
        } else {
            EM_X86_64
        };
        let (header_size, line_size) = if self.is_64() {
            (64u16, 64u16)
        } else {
            (52, 40)
        };
        let mut out = b"\x7fELF".to_vec();
        out.extend_from_slice(&[class, 1, 1, self.osabi, self.abi_version]);
        out.resize(16, 0);
        out.extend_from_slice(&1u16.to_le_bytes());
        out.extend_from_slice(&machine.to_le_bytes());
        out.extend_from_slice(&1u32.to_le_bytes());
        self.put_word(&mut out, 0);
        self.put_word(&mut out, 0);
        self.put_word(&mut out, HEADER_SIZE);
        out.extend_from_slice(&0u32.to_le_bytes());
        let count = shndx(self.name_count as i32, 0);
        let names = shndx(names as i32, SHN_XINDEX);
        for number in [header_size, 0, 0, line_size, count, names] {
            out.extend_from_slice(&number.to_le_bytes());
        }
        out.resize(HEADER_SIZE as usize, 0);
        out
    }

    fn write(&mut self, cx: &mut Core, out: &mut Vec<u8>) -> Result<(), Halt> {
        let (reloc_prefix, reloc_kind) = self.reloc_names();
        let mut debug_names = Vec::new();
        for name in self.debug.section_names() {
            debug_names.push(match name.strip_prefix('*') {
                Some(name) => self.add_name(reloc_prefix, name.as_bytes()),
                None => self.add_name("", name.as_bytes()),
            });
        }
        let debug_number = |place: usize| debug_names.get(place).map_or(0, |name| name.0);
        let debug_symbols = match self.debug {
            Debug::Dwarf(_) => DWARF_SYMBOLS.map(debug_number).to_vec(),
            _ => Vec::new(),
        };
        let (names_number, names_name) = self.add_name("", b".shstrtab");
        let (symbols_number, symbols_name) = self.add_name("", b".symtab");
        let (strings_number, strings_name) = self.add_name("", b".strtab");
        let (table, locals) = self.symbol_table(&debug_symbols);
        let indexes_name = match table.indexes {
            Some(_) => self.add_name("", b".symtab_shndx").1,
            None => 0,
        };

        let debug_rows = self.debug_rows(cx);
        let first_global = (self.sections.len() as u32)
            .wrapping_add(debug_symbols.len() as u32)
            .wrapping_add(self.locals)
            .wrapping_add(2);
        let mut relocs = Vec::new();
        for number in 0..self.sections.len() {
            let Some(section) = self.sections.get(number) else {
                break;
            };
            if !section.relocs.is_empty() {
                let data = self.reloc_table(&section.relocs, first_global);
                let info = section.shndx;
                let name = section.name.clone();
                relocs.push((self.add_name(reloc_prefix, &name).1, info, data));
            }
        }

        let word = self.word();
        let large = |number: u32| {
            if number as i32 >= SHN_LORESERVE {
                number
            } else {
                0
            }
        };
        let mut headers = vec![Header {
            length: if self.name_count as i32 > SHN_LORESERVE {
                u64::from(self.name_count)
            } else {
                0
            },
            link: large(names_number),
            ..Header::default()
        }];
        for section in &self.sections {
            headers.push(Header {
                name: section.strpos,
                kind: section.kind,
                flags: section.flags,
                data: (section.kind != SHT_NOBITS).then_some(&section.data),
                length: section.length,
                align: section.align,
                entsize: section.entsize,
                ..Header::default()
            });
        }
        for (row, (_, name)) in debug_rows.iter().zip(&debug_names) {
            let link = match (row.link, row.info) {
                (Some(link), _) => debug_number(link),
                (None, Some(_)) => symbols_number,
                (None, None) => 0,
            };
            headers.push(Header {
                name: *name,
                kind: row.kind,
                data: Some(&row.data),
                length: row.data.len() as u64,
                link,
                info: row.info.map_or(0, debug_number),
                align: row.align,
                entsize: row.entsize,
                ..Header::default()
            });
        }
        let special = |name: u32, kind: u32, data| Header {
            name,
            kind,
            data: Some(data),
            length: data.len() as u64,
            align: 1,
            ..Header::default()
        };
        headers.push(special(names_name, SHT_STRTAB, self.names.as_slice()));
        headers.push(Header {
            link: strings_number,
            info: locals,
            align: word,
            entsize: if self.is_64() { 24 } else { 16 },
            ..special(symbols_name, SHT_SYMTAB, &table.data)
        });
        headers.push(special(strings_name, SHT_STRTAB, &self.strings));
        if let Some(indexes) = &table.indexes {
            headers.push(Header {
                link: symbols_number,
                ..special(indexes_name, SHT_SYMTAB_SHNDX, indexes)
            });
        }
        for (name, info, data) in &relocs {
            headers.push(Header {
                link: symbols_number,
                info: *info,
                align: word,
                entsize: self.reloc_size(),
                ..special(*name, reloc_kind, data)
            });
        }

        cx.append(out, &self.file_header(names_number))?;
        let line_size = if self.is_64() { 64 } else { 40u64 };
        let table_size = line_size.wrapping_mul(headers.len() as u64);
        let table_padding = padding(table_size);
        let mut position = HEADER_SIZE
            .wrapping_add(table_size)
            .wrapping_add(table_padding);
        let mut lines = Vec::new();
        for header in &headers {
            let start = if header.kind == SHT_NULL { 0 } else { position };
            self.put_header(&mut lines, header, start);
            if header.data.is_some() {
                let length = header.length.wrapping_add(padding(header.length));
                position = position.wrapping_add(length);
            }
        }
        cx.append(out, &lines)?;
        cx.grow(out, table_padding)?;
        for data in headers.iter().filter_map(|header| header.data) {
            cx.append(out, data)?;
            cx.grow(out, padding(data.len() as u64))?;
        }
        Ok(())
    }
}

/// What the special text of a symbol says.
struct SymbolWords<'a> {
    bind: u8,
    kind: u8,
    visibility: u8,
    /// The text after the known words.
    rest: &'a [u8],
}

impl SymbolWords<'_> {
    fn read(&mut self) {
        loop {
            let end = word_end(self.rest);
            match upto(self.rest, end).to_ascii_lowercase().as_slice() {
                b"data" | b"object" => self.kind = STT_OBJECT,
                b"notype" => self.kind = STT_NOTYPE,
                b"function" => self.kind = STT_FUNC,
                b"gnu_ifunc" => self.kind = STT_GNU_IFUNC,
                b"weak" => self.bind = STB_WEAK,
                b"strong" => self.bind = STB_GLOBAL,
                b"default" => self.visibility = STV_DEFAULT,
                b"hidden" => self.visibility = STV_HIDDEN,
                b"protected" => self.visibility = STV_PROTECTED,
                // This one has to be the last word.
                b"internal" if end == self.rest.len() => self.visibility = STV_INTERNAL,
                _ => break,
            }
            self.rest = skip_blanks(from(self.rest, end));
        }
    }
}

impl Backend for Elf {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.strings.push(0);
        self.strings
            .extend_from_slice(upto(cx.cmd.inname.as_deref().unwrap_or_default(), NAME_MAX));
        self.strings.push(0);
        self.add_name("", b"");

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
            gottpoff: label("..gottpoff")?,
            tlsie: label("..tlsie")?,
        };
        self.special = special;
        self.default_segment = cx.seg_alloc();
        Ok(())
    }

    fn debug_init(&mut self, _cx: &mut Core, dfmt: &Dfmt) -> Result<(), Halt> {
        self.debug = Debug::new(dfmt.shortname, self.word() as u8);
        Ok(())
    }

    fn linenum(
        &mut self,
        _cx: &mut Core,
        file: FileName,
        line: i32,
        _segment: i32,
    ) -> Result<(), Halt> {
        self.debug.linenum(file, line);
        Ok(())
    }

    fn debug_typevalue(&mut self, _cx: &mut Core, kind: u32) {
        if !matches!(self.debug, Debug::None) {
            self.set_type(kind);
        }
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let name = symbol.name.as_slice();
        if name.starts_with(b"..") && at(name, 2) != b'@' {
            return match name {
                b"..gotpc" | b"..gotoff" | b"..got" | b"..plt" | b"..sym" | b"..gottpoff"
                | b"..tlsie" => Ok(()),
                _ => cx.nonfatal(bfmt!("unrecognised special symbol `", name, "'")),
            };
        }
        if symbol.kind == SymbolKind::Fixup {
            return self.fix_size(cx, symbol);
        }

        let strpos = self.strings.len() as u32;
        cx.append(&mut self.strings, name)?;
        self.strings.push(0);

        let segment = symbol.segment;
        let is_global = symbol.kind != SymbolKind::Local;
        let mut section = XSHN_ABS;
        let mut is_tls = false;
        if segment != NO_SEG {
            section = SHN_UNDEF;
            if segment == self.default_segment {
                self.declare_text(cx, segment)?;
            }
            if let Some((_, found)) = self.find(segment) {
                section = found.shndx as i32;
                is_tls = found.flags & SHF_TLS != 0;
            }
        }

        let special = symbol.special.as_deref();
        let mut words = SymbolWords {
            bind: if is_global { STB_GLOBAL } else { STB_LOCAL },
            kind: STT_NOTYPE,
            visibility: STV_DEFAULT,
            rest: skip_blanks(special.unwrap_or_default()),
        };
        let mut size = 0;
        let mut value = 0;
        if symbol.kind == SymbolKind::Common {
            size = symbol.offset as i32;
            section = XSHN_COMMON;
            if let Some(special) = special {
                let error = match cx.readnum(words.rest)?.map(Sign::unsigned) {
                    None => Some("valid number"),
                    Some(number) => {
                        value = number;
                        (!number.is_power_of_two()).then_some("power of two")
                    }
                };
                if let Some(error) = error {
                    cx.nonfatal(bfmt!(
                        "alignment constraint `",
                        special,
                        "' is not a ",
                        error
                    ))?;
                }
                words.rest = skip_blanks(from(words.rest, word_end(words.rest)));
            }
        } else if section != SHN_UNDEF {
            value = symbol.offset.unsigned();
        }

        let mut forward = false;
        if !words.rest.is_empty() {
            words.read();
            if !is_global && words.bind != STB_LOCAL {
                cx.nonfatal("weak and strong only applies to global symbols")?;
                words.bind = STB_LOCAL;
            }
            if !words.rest.is_empty() {
                let scan = std::mem::take(&mut cx.scan);
                let result = cx.symbol_size(self, words.rest, false);
                cx.scan = scan;
                let (known, later) = result?;
                size = known.unwrap_or(size);
                forward = later;
            }
        }
        if is_tls {
            words.kind = STT_TLS;
        }

        if forward {
            let number = self.symbols.len();
            self.forward.entry(name.to_vec()).or_default().push(number);
        }
        if words.bind == STB_LOCAL {
            self.locals = self.locals.wrapping_add(1);
        } else {
            if section == SHN_UNDEF || section == XSHN_COMMON {
                self.externals.insert(segment, self.globals);
            } else if section != XSHN_ABS {
                let number = self.by_index.get(&(segment >> 1));
                if let Some(section) = number.and_then(|&number| self.sections.get_mut(number)) {
                    section.globals.insert(value, self.globals, &cx.meter);
                }
            }
            self.globals = self.globals.wrapping_add(1);
        }
        self.symbols.push(ElfSymbol {
            strpos,
            section,
            info: words.bind << 4 | words.kind,
            other: words.visibility,
            size,
            value,
        });
        Ok(())
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let reserve = matches!(data.kind, LegacyKind::Reserve);
        if data.segto == NO_SEG {
            if !reserve {
                cx.nonfatal("attempt to assemble code in [ABSOLUTE] space")?;
            }
            return Ok(());
        }
        if self.find(data.segto).is_none() {
            self.declare_text(cx, data.segto)?;
        }
        let number = self.by_index.get(&(data.segto >> 1)).copied();
        let number = number.unwrap_or(usize::MAX);
        let Some(section) = self.sections.get_mut(number) else {
            return Err(cx.panic("strange segment conditions in ELF driver"));
        };
        self.debug.output(number, section.flags, section.length);

        if section.kind == SHT_NOBITS {
            section.length = section.length.wrapping_add(data.bss_size());
            if !reserve {
                let msg = bfmt!(
                    "attempt to initialize memory in BSS section `",
                    section.name,
                    "': ignored"
                );
                cx.warn(WARN_OTHER, msg)?;
            }
            return Ok(());
        }

        let value = match data.kind {
            LegacyKind::Raw(bytes) => {
                cx.append(&mut section.data, bytes)?;
                None
            }
            LegacyKind::Reserve => {
                let msg = bfmt!(
                    "uninitialized space declared in non-BSS section `",
                    section.name,
                    "': zeroing"
                );
                cx.warn(WARN_ZEROING, msg)?;
                cx.grow(&mut section.data, data.size)?;
                None
            }
            LegacyKind::Address { signed } => Some(if self.kind == ElfKind::Elf32 {
                self.address_32(cx, number, data)?
            } else {
                self.address_64(cx, number, data, signed)?
            }),
            LegacyKind::Relative { distance } => Some(if self.kind == ElfKind::Elf32 {
                self.relative_32(cx, number, data, distance)?
            } else {
                self.relative_64(cx, number, data, distance)?
            }),
        };
        if let Some(section) = self.sections.get_mut(number) {
            if let Some(value) = value {
                let size = usize::try_from(data.size).unwrap_or(usize::MAX);
                cx.append(&mut section.data, upto(&value.to_le_bytes(), size))?;
            }
            section.length = section.data.len() as u64;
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
        let number = self.by_index.get(&(segment >> 1));
        let section = number.and_then(|&number| self.sections.get_mut(number));
        if let Some(section) = section.filter(|_| align.is_power_of_two()) {
            section.align = section.align.max(u64::from(align));
        }
        Ok(())
    }

    /// The linker joins some sections with its own code by their names, whatever the flags are.
    fn is_code(&self, segment: i32) -> bool {
        self.find(segment).is_some_and(|(_, section)| {
            let name = section.name.as_slice();
            section.flags & SHF_EXECINSTR != 0
                || name.starts_with(b".text.")
                || matches!(name, b".init" | b".fini")
        })
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        if directive != Directive::D_OSABI {
            return Ok(DirResult::Unknown);
        }
        let Some(value) = value.filter(|_| cx.pass == Pass::First) else {
            return Ok(DirResult::Ok);
        };
        let Some(number) = cx.readnum(value)? else {
            cx.nonfatal("`osabi' directive requires a parameter")?;
            return Ok(DirResult::Error);
        };
        let Ok(number) = u8::try_from(number) else {
            cx.nonfatal("valid osabi numbers are 0 to 255")?;
            return Ok(DirResult::Error);
        };
        self.osabi = number;
        self.abi_version = 0;
        let Some(comma) = value.iter().position(|&c| c == b',') else {
            return Ok(DirResult::Ok);
        };
        let number = cx.readnum(from(value, comma.wrapping_add(1)))?;
        let Some(number) = number.and_then(|number| u8::try_from(number).ok()) else {
            cx.nonfatal("invalid ABI version number (valid: 0 to 255)")?;
            return Ok(DirResult::Error);
        };
        self.abi_version = number;
        Ok(DirResult::Ok)
    }

    fn pragma_names(&self) -> &'static [&'static str] {
        // `elfx32` has no list.
        if self.kind == ElfKind::Elfx32 {
            &[]
        } else {
            &["elf"]
        }
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut out = cx.take_out();
        let result = self.write(cx, &mut out);
        cx.out = Some(out);
        result
    }
}
