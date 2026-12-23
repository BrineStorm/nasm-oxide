// Written by maint/gen_tables.py from the tables of NASM. Do not edit.

/// The standard macros. Every line has its length before it.
pub(crate) static STDMAC: &[u8] = include_bytes!("stdmac.bin");

/// The place of a package in [`STDMAC`].
pub(crate) struct Stdmac {
    pub(crate) start: usize,
    pub(crate) end: usize,
}

pub(crate) static STD_VERSION: Stdmac = Stdmac { start: 0, end: 187 };
pub(crate) static STD_TASM: Stdmac = Stdmac { start: 7961, end: 8046 };
pub(crate) static STD_NASM: Stdmac = Stdmac { start: 8046, end: 13545 };
pub(crate) static OUT_AOUT: Stdmac = Stdmac { start: 13846, end: 13917 };
pub(crate) static OUT_AS86: Stdmac = Stdmac { start: 13917, end: 13988 };
pub(crate) static OUT_BIN: Stdmac = Stdmac { start: 13988, end: 14100 };
pub(crate) static OUT_COFF: Stdmac = Stdmac { start: 14100, end: 14266 };
pub(crate) static OUT_DBG: Stdmac = Stdmac { start: 14266, end: 14610 };
pub(crate) static OUT_ELF: Stdmac = Stdmac { start: 14610, end: 14740 };
pub(crate) static OUT_MACHO: Stdmac = Stdmac { start: 14740, end: 15071 };
pub(crate) static OUT_OBJ: Stdmac = Stdmac { start: 15071, end: 15334 };

/// The macros of the output formats.
pub(crate) static FORMAT_MACROS: [(&str, &Stdmac); 17] = [
    ("aout", &OUT_AOUT),
    ("aoutb", &OUT_AOUT),
    ("as86", &OUT_AS86),
    ("bin", &OUT_BIN),
    ("ith", &OUT_BIN),
    ("srec", &OUT_BIN),
    ("coff", &OUT_COFF),
    ("win32", &OUT_COFF),
    ("win64", &OUT_COFF),
    ("dbg", &OUT_DBG),
    ("elf32", &OUT_ELF),
    ("elf64", &OUT_ELF),
    ("elfx32", &OUT_ELF),
    ("macho32", &OUT_MACHO),
    ("macho64", &OUT_MACHO),
    ("obj", &OUT_OBJ),
    ("obj2", &OUT_OBJ),
];

/// The packages of `%use`.
pub(crate) static USE_PACKAGES: [(&str, Stdmac); 6] = [
    ("altreg", Stdmac { start: 187, end: 1425 }),
    ("fp", Stdmac { start: 1425, end: 1995 }),
    ("ifunc", Stdmac { start: 1995, end: 2340 }),
    ("masm", Stdmac { start: 2340, end: 2916 }),
    ("smartalign", Stdmac { start: 2916, end: 7961 }),
    ("vtern", Stdmac { start: 13545, end: 13846 }),
];
