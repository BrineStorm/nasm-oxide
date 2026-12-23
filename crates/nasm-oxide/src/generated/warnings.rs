// Written by maint/gen_tables.py from the tables of NASM. Do not edit.

use crate::error::{WARN_INIT_ERR, WARN_INIT_OFF, WARN_INIT_ON, WARN_SHR};

pub(crate) const WARN_IDX_NONE: usize = 0;
pub(crate) const WARN_IDX_DB_EMPTY: usize = 1;
pub(crate) const WARN_IDX_DIRECTIVE_GARBAGE_EOL: usize = 2;
pub(crate) const WARN_IDX_EA_ABSOLUTE: usize = 3;
pub(crate) const WARN_IDX_EA_DISPSIZE: usize = 4;
pub(crate) const WARN_IDX_FLOAT_DENORM: usize = 5;
pub(crate) const WARN_IDX_FLOAT_OVERFLOW: usize = 6;
pub(crate) const WARN_IDX_FLOAT_TOOLONG: usize = 7;
pub(crate) const WARN_IDX_FLOAT_UNDERFLOW: usize = 8;
pub(crate) const WARN_IDX_FORWARD: usize = 9;
pub(crate) const WARN_IDX_IMPLICIT_ABS_DEPRECATED: usize = 10;
pub(crate) const WARN_IDX_LABEL_ORPHAN: usize = 11;
pub(crate) const WARN_IDX_LABEL_REDEF: usize = 12;
pub(crate) const WARN_IDX_LABEL_REDEF_LATE: usize = 13;
pub(crate) const WARN_IDX_NUMBER_DEPRECATED_HEX: usize = 14;
pub(crate) const WARN_IDX_NUMBER_OVERFLOW: usize = 15;
pub(crate) const WARN_IDX_OBSOLETE_NOP: usize = 16;
pub(crate) const WARN_IDX_OBSOLETE_REMOVED: usize = 17;
pub(crate) const WARN_IDX_OBSOLETE_VALID: usize = 18;
pub(crate) const WARN_IDX_PHASE: usize = 19;
pub(crate) const WARN_IDX_PP_ELSE_ELIF: usize = 20;
pub(crate) const WARN_IDX_PP_ELSE_ELSE: usize = 21;
pub(crate) const WARN_IDX_PP_EMPTY_BRACES: usize = 22;
pub(crate) const WARN_IDX_PP_ENVIRONMENT: usize = 23;
pub(crate) const WARN_IDX_PP_MACRO_DEF_CASE_SINGLE: usize = 24;
pub(crate) const WARN_IDX_PP_MACRO_DEF_GREEDY_SINGLE: usize = 25;
pub(crate) const WARN_IDX_PP_MACRO_DEF_PARAM_SINGLE: usize = 26;
pub(crate) const WARN_IDX_PP_MACRO_DEFAULTS: usize = 27;
pub(crate) const WARN_IDX_PP_MACRO_PARAMS_LEGACY: usize = 28;
pub(crate) const WARN_IDX_PP_MACRO_PARAMS_MULTI: usize = 29;
pub(crate) const WARN_IDX_PP_MACRO_PARAMS_SINGLE: usize = 30;
pub(crate) const WARN_IDX_PP_MACRO_REDEF_MULTI: usize = 31;
pub(crate) const WARN_IDX_PP_OPEN_BRACES: usize = 32;
pub(crate) const WARN_IDX_PP_OPEN_BRACKETS: usize = 33;
pub(crate) const WARN_IDX_PP_OPEN_STRING: usize = 34;
pub(crate) const WARN_IDX_PP_REP_NEGATIVE: usize = 35;
pub(crate) const WARN_IDX_PP_RESERVED: usize = 36;
pub(crate) const WARN_IDX_PP_SEL_RANGE: usize = 37;
pub(crate) const WARN_IDX_PP_TRAILING: usize = 38;
pub(crate) const WARN_IDX_PRAGMA_BAD: usize = 39;
pub(crate) const WARN_IDX_PRAGMA_EMPTY: usize = 40;
pub(crate) const WARN_IDX_PRAGMA_NA: usize = 41;
pub(crate) const WARN_IDX_PRAGMA_UNKNOWN: usize = 42;
pub(crate) const WARN_IDX_PREFIX_BADMODE_O64: usize = 43;
pub(crate) const WARN_IDX_PREFIX_BND: usize = 44;
pub(crate) const WARN_IDX_PREFIX_HINT_DROPPED: usize = 45;
pub(crate) const WARN_IDX_PREFIX_HLE: usize = 46;
pub(crate) const WARN_IDX_PREFIX_INVALID: usize = 47;
pub(crate) const WARN_IDX_PREFIX_LOCK_ERROR: usize = 48;
pub(crate) const WARN_IDX_PREFIX_LOCK_XCHG: usize = 49;
pub(crate) const WARN_IDX_PREFIX_OPSIZE: usize = 50;
pub(crate) const WARN_IDX_PREFIX_SEG: usize = 51;
pub(crate) const WARN_IDX_PTR: usize = 52;
pub(crate) const WARN_IDX_REGSIZE: usize = 53;
pub(crate) const WARN_IDX_RELOC_ABS_BYTE: usize = 54;
pub(crate) const WARN_IDX_RELOC_ABS_DWORD: usize = 55;
pub(crate) const WARN_IDX_RELOC_ABS_QWORD: usize = 56;
pub(crate) const WARN_IDX_RELOC_ABS_WORD: usize = 57;
pub(crate) const WARN_IDX_RELOC_REL_BYTE: usize = 58;
pub(crate) const WARN_IDX_RELOC_REL_DWORD: usize = 59;
pub(crate) const WARN_IDX_RELOC_REL_QWORD: usize = 60;
pub(crate) const WARN_IDX_RELOC_REL_WORD: usize = 61;
pub(crate) const WARN_IDX_SECTION_ALIGNMENT_ROUNDED: usize = 62;
pub(crate) const WARN_IDX_UNKNOWN_WARNING: usize = 63;
pub(crate) const WARN_IDX_USER: usize = 64;
pub(crate) const WARN_IDX_WARN_STACK_EMPTY: usize = 65;
pub(crate) const WARN_IDX_ZEROING: usize = 66;
pub(crate) const WARN_IDX_ZEXT_RELOC: usize = 67;
pub(crate) const WARN_IDX_OTHER: usize = 68;
pub(crate) const WARN_IDX_ALL: usize = 69;

pub(crate) const WARN_DB_EMPTY: u32 = 1 << WARN_SHR;
pub(crate) const WARN_DIRECTIVE_GARBAGE_EOL: u32 = 2 << WARN_SHR;
pub(crate) const WARN_EA_ABSOLUTE: u32 = 3 << WARN_SHR;
pub(crate) const WARN_EA_DISPSIZE: u32 = 4 << WARN_SHR;
pub(crate) const WARN_FLOAT_DENORM: u32 = 5 << WARN_SHR;
pub(crate) const WARN_FLOAT_OVERFLOW: u32 = 6 << WARN_SHR;
pub(crate) const WARN_FLOAT_TOOLONG: u32 = 7 << WARN_SHR;
pub(crate) const WARN_FLOAT_UNDERFLOW: u32 = 8 << WARN_SHR;
pub(crate) const WARN_FORWARD: u32 = 9 << WARN_SHR;
pub(crate) const WARN_IMPLICIT_ABS_DEPRECATED: u32 = 10 << WARN_SHR;
pub(crate) const WARN_LABEL_ORPHAN: u32 = 11 << WARN_SHR;
pub(crate) const WARN_LABEL_REDEF: u32 = 12 << WARN_SHR;
pub(crate) const WARN_LABEL_REDEF_LATE: u32 = 13 << WARN_SHR;
pub(crate) const WARN_NUMBER_DEPRECATED_HEX: u32 = 14 << WARN_SHR;
pub(crate) const WARN_NUMBER_OVERFLOW: u32 = 15 << WARN_SHR;
pub(crate) const WARN_OBSOLETE_NOP: u32 = 16 << WARN_SHR;
pub(crate) const WARN_OBSOLETE_REMOVED: u32 = 17 << WARN_SHR;
pub(crate) const WARN_OBSOLETE_VALID: u32 = 18 << WARN_SHR;
pub(crate) const WARN_PHASE: u32 = 19 << WARN_SHR;
pub(crate) const WARN_PP_ELSE_ELIF: u32 = 20 << WARN_SHR;
pub(crate) const WARN_PP_ELSE_ELSE: u32 = 21 << WARN_SHR;
pub(crate) const WARN_PP_EMPTY_BRACES: u32 = 22 << WARN_SHR;
pub(crate) const WARN_PP_ENVIRONMENT: u32 = 23 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_DEF_CASE_SINGLE: u32 = 24 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_DEF_GREEDY_SINGLE: u32 = 25 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_DEF_PARAM_SINGLE: u32 = 26 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_DEFAULTS: u32 = 27 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_PARAMS_LEGACY: u32 = 28 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_PARAMS_MULTI: u32 = 29 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_PARAMS_SINGLE: u32 = 30 << WARN_SHR;
pub(crate) const WARN_PP_MACRO_REDEF_MULTI: u32 = 31 << WARN_SHR;
pub(crate) const WARN_PP_OPEN_BRACES: u32 = 32 << WARN_SHR;
pub(crate) const WARN_PP_OPEN_BRACKETS: u32 = 33 << WARN_SHR;
pub(crate) const WARN_PP_OPEN_STRING: u32 = 34 << WARN_SHR;
pub(crate) const WARN_PP_REP_NEGATIVE: u32 = 35 << WARN_SHR;
pub(crate) const WARN_PP_RESERVED: u32 = 36 << WARN_SHR;
pub(crate) const WARN_PP_SEL_RANGE: u32 = 37 << WARN_SHR;
pub(crate) const WARN_PP_TRAILING: u32 = 38 << WARN_SHR;
pub(crate) const WARN_PRAGMA_BAD: u32 = 39 << WARN_SHR;
pub(crate) const WARN_PRAGMA_EMPTY: u32 = 40 << WARN_SHR;
pub(crate) const WARN_PRAGMA_NA: u32 = 41 << WARN_SHR;
pub(crate) const WARN_PRAGMA_UNKNOWN: u32 = 42 << WARN_SHR;
pub(crate) const WARN_PREFIX_BADMODE_O64: u32 = 43 << WARN_SHR;
pub(crate) const WARN_PREFIX_BND: u32 = 44 << WARN_SHR;
pub(crate) const WARN_PREFIX_HINT_DROPPED: u32 = 45 << WARN_SHR;
pub(crate) const WARN_PREFIX_HLE: u32 = 46 << WARN_SHR;
pub(crate) const WARN_PREFIX_INVALID: u32 = 47 << WARN_SHR;
pub(crate) const WARN_PREFIX_LOCK_ERROR: u32 = 48 << WARN_SHR;
pub(crate) const WARN_PREFIX_LOCK_XCHG: u32 = 49 << WARN_SHR;
pub(crate) const WARN_PREFIX_OPSIZE: u32 = 50 << WARN_SHR;
pub(crate) const WARN_PREFIX_SEG: u32 = 51 << WARN_SHR;
pub(crate) const WARN_PTR: u32 = 52 << WARN_SHR;
pub(crate) const WARN_REGSIZE: u32 = 53 << WARN_SHR;
pub(crate) const WARN_RELOC_ABS_BYTE: u32 = 54 << WARN_SHR;
pub(crate) const WARN_RELOC_ABS_DWORD: u32 = 55 << WARN_SHR;
pub(crate) const WARN_RELOC_ABS_QWORD: u32 = 56 << WARN_SHR;
pub(crate) const WARN_RELOC_ABS_WORD: u32 = 57 << WARN_SHR;
pub(crate) const WARN_RELOC_REL_BYTE: u32 = 58 << WARN_SHR;
pub(crate) const WARN_RELOC_REL_DWORD: u32 = 59 << WARN_SHR;
pub(crate) const WARN_RELOC_REL_QWORD: u32 = 60 << WARN_SHR;
pub(crate) const WARN_RELOC_REL_WORD: u32 = 61 << WARN_SHR;
pub(crate) const WARN_SECTION_ALIGNMENT_ROUNDED: u32 = 62 << WARN_SHR;
pub(crate) const WARN_UNKNOWN_WARNING: u32 = 63 << WARN_SHR;
pub(crate) const WARN_USER: u32 = 64 << WARN_SHR;
pub(crate) const WARN_WARN_STACK_EMPTY: u32 = 65 << WARN_SHR;
pub(crate) const WARN_ZEROING: u32 = 66 << WARN_SHR;
pub(crate) const WARN_ZEXT_RELOC: u32 = 67 << WARN_SHR;
pub(crate) const WARN_OTHER: u32 = 68 << WARN_SHR;

pub(crate) const NUM_WARNINGS: usize = 69;

/// The name and the description of every class.
pub(crate) static WARNING_NAMES: [(&str, &str); 70] = [
    ("", ""),
    ("db-empty", "no operand for data declaration"),
    ("directive-garbage-eol", "garbage after directive"),
    ("ea-absolute", "absolute address cannot be RIP-relative"),
    ("ea-dispsize", "displacement size ignored on absolute address"),
    ("float-denorm", "floating point denormal"),
    ("float-overflow", "floating point overflow"),
    ("float-toolong", "too many digits in floating-point number"),
    ("float-underflow", "floating point underflow"),
    ("forward", "forward reference may have unpredictable results"),
    ("implicit-abs-deprecated", "implicit DEFAULT ABS is deprecated"),
    ("label-orphan", "labels alone on lines without trailing :"),
    ("label-redef", "label redefined to an identical value"),
    ("label-redef-late", "label (re)defined during code generation"),
    ("number-deprecated-hex", "$ prefix for hexadecimal is deprecated"),
    ("number-overflow", "numeric constant does not fit"),
    ("obsolete-nop", "instruction obsolete and is a noop on the target CPU"),
    ("obsolete-removed", "instruction obsolete and removed on the target CPU"),
    ("obsolete-valid", "instruction obsolete but valid on the target CPU"),
    ("phase", "phase error during stabilization"),
    ("pp-else-elif", "%elif after %else"),
    ("pp-else-else", "%else after %else"),
    ("pp-empty-braces", "empty %{} construct"),
    ("pp-environment", "nonexistent environment variable"),
    ("pp-macro-def-case-single", "single-line macro defined both case sensitive and insensitive"),
    ("pp-macro-def-greedy-single", "single-line macro"),
    ("pp-macro-def-param-single", "single-line macro defined with and without parameters"),
    ("pp-macro-defaults", "macros with more default than optional parameters"),
    ("pp-macro-params-legacy", "improperly calling multi-line macro for legacy support"),
    ("pp-macro-params-multi", "multi-line macro calls with wrong parameter count"),
    ("pp-macro-params-single", "single-line macro calls with wrong parameter count"),
    ("pp-macro-redef-multi", "redefining multi-line macro"),
    ("pp-open-braces", "unterminated %{...}"),
    ("pp-open-brackets", "unterminated %[...]"),
    ("pp-open-string", "unterminated string"),
    ("pp-rep-negative", "negative %rep count"),
    ("pp-reserved", "reserved unimplemented preprocessor directive"),
    ("pp-sel-range", "%sel() argument out of range"),
    ("pp-trailing", "trailing garbage ignored"),
    ("pragma-bad", "malformed %pragma"),
    ("pragma-empty", "empty %pragma directive"),
    ("pragma-na", "%pragma not applicable to this compilation"),
    ("pragma-unknown", "unknown %pragma facility or directive"),
    ("prefix-badmode-o64", "o64 prefix invalid in 16/32-bit mode"),
    ("prefix-bnd", "invalid BND prefix"),
    ("prefix-hint-dropped", "invalid branch hint prefix dropped"),
    ("prefix-hle", "invalid HLE prefix"),
    ("prefix-invalid", "invalid prefix for instruction"),
    ("prefix-lock-error", "LOCK prefix on unlockable instruction"),
    ("prefix-lock-xchg", "superfluous LOCK prefix on XCHG instruction"),
    ("prefix-opsize", "invalid operand size prefix"),
    ("prefix-seg", "segment prefix ignored in 64-bit mode"),
    ("ptr", "non-NASM keyword used in other assemblers"),
    ("regsize", "register size specification ignored"),
    ("reloc-abs-byte", "8-bit absolute section-crossing relocation"),
    ("reloc-abs-dword", "32-bit absolute section-crossing relocation"),
    ("reloc-abs-qword", "64-bit absolute section-crossing relocation"),
    ("reloc-abs-word", "16-bit absolute section-crossing relocation"),
    ("reloc-rel-byte", "8-bit relative section-crossing relocation"),
    ("reloc-rel-dword", "32-bit relative section-crossing relocation"),
    ("reloc-rel-qword", "64-bit relative section-crossing relocation"),
    ("reloc-rel-word", "16-bit relative section-crossing relocation"),
    ("section-alignment-rounded", "section alignment rounded up"),
    ("unknown-warning", "unknown warning in -W/-w or warning directive"),
    ("user", "%warning directives"),
    ("warn-stack-empty", "warning stack empty"),
    ("zeroing", "RESx in initialized section becomes zero"),
    ("zext-reloc", "relocation zero-extended to match output format"),
    ("other", "any warning not assigned to a specific warning class"),
    ("all", "all possible warnings"),
];

/// The state of every class at the start.
pub(crate) static WARNING_DEFAULT: [u8; 69] = [
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ERR,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_ERR,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ERR,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_ERR,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_OFF,
    WARN_INIT_ON,
    WARN_INIT_OFF,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
    WARN_INIT_ON,
];

/// The names that the command line and `[warning]` accept, sorted.
pub(crate) static WARNING_ALIAS: [(&str, usize); 85] = [
    ("all", 69),
    ("bad-pragma", 39),
    ("bnd", 44),
    ("db-empty", 1),
    ("directive-garbage-eol", 2),
    ("ea-absolute", 3),
    ("ea-dispsize", 4),
    ("environment", 23),
    ("float-denorm", 5),
    ("float-overflow", 6),
    ("float-toolong", 7),
    ("float-underflow", 8),
    ("forward", 9),
    ("hle", 46),
    ("implicit-abs-deprecated", 10),
    ("label-orphan", 11),
    ("label-redef", 12),
    ("label-redef-late", 13),
    ("lock", 48),
    ("macro-def-case-single", 24),
    ("macro-def-greedy-single", 25),
    ("macro-def-param-single", 26),
    ("macro-defaults", 27),
    ("macro-params-legacy", 28),
    ("macro-params-multi", 29),
    ("macro-params-single", 30),
    ("negative-rep", 35),
    ("not-my-pragma", 41),
    ("number-deprecated-hex", 14),
    ("number-overflow", 15),
    ("obsolete-nop", 16),
    ("obsolete-removed", 17),
    ("obsolete-valid", 18),
    ("orphan-labels", 11),
    ("other", 68),
    ("phase", 19),
    ("pp-else-elif", 20),
    ("pp-else-else", 21),
    ("pp-empty-braces", 22),
    ("pp-environment", 23),
    ("pp-macro-def-case-single", 24),
    ("pp-macro-def-greedy-single", 25),
    ("pp-macro-def-param-single", 26),
    ("pp-macro-defaults", 27),
    ("pp-macro-params-legacy", 28),
    ("pp-macro-params-multi", 29),
    ("pp-macro-params-single", 30),
    ("pp-macro-redef-multi", 31),
    ("pp-open-braces", 32),
    ("pp-open-brackets", 33),
    ("pp-open-string", 34),
    ("pp-rep-negative", 35),
    ("pp-reserved", 36),
    ("pp-sel-range", 37),
    ("pp-trailing", 38),
    ("pragma-bad", 39),
    ("pragma-empty", 40),
    ("pragma-na", 41),
    ("pragma-unknown", 42),
    ("prefix-badmode-o64", 43),
    ("prefix-bnd", 44),
    ("prefix-hint-dropped", 45),
    ("prefix-hle", 46),
    ("prefix-invalid", 47),
    ("prefix-lock-error", 48),
    ("prefix-lock-xchg", 49),
    ("prefix-opsize", 50),
    ("prefix-seg", 51),
    ("ptr", 52),
    ("regsize", 53),
    ("reloc-abs-byte", 54),
    ("reloc-abs-dword", 55),
    ("reloc-abs-qword", 56),
    ("reloc-abs-word", 57),
    ("reloc-rel-byte", 58),
    ("reloc-rel-dword", 59),
    ("reloc-rel-qword", 60),
    ("reloc-rel-word", 61),
    ("section-alignment-rounded", 62),
    ("unknown-pragma", 42),
    ("unknown-warning", 63),
    ("user", 64),
    ("warn-stack-empty", 65),
    ("zeroing", 66),
    ("zext-reloc", 67),
];
