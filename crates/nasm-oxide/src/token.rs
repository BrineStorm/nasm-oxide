//! Numbers of the tokens and of the words that the tokens stand for.
//!
//! A token is an `i32`. Values below 256 are characters. Registers, prefixes, sizes, special
//! words and decorators share one range of numbers, so no two of them are equal.

use crate::generated::registers::REG_ENUM_LIMIT;

// Types of tokens.

pub(crate) const TOKEN_INVALID: i32 = -1;
pub(crate) const TOKEN_EOS: i32 = 0;
pub(crate) const TOKEN_WHITESPACE: i32 = b' ' as i32;
pub(crate) const TOKEN_BOOL_NOT: i32 = b'!' as i32;
pub(crate) const TOKEN_AND: i32 = b'&' as i32;
pub(crate) const TOKEN_OR: i32 = b'|' as i32;
pub(crate) const TOKEN_XOR: i32 = b'^' as i32;
pub(crate) const TOKEN_NOT: i32 = b'~' as i32;
pub(crate) const TOKEN_MULT: i32 = b'*' as i32;
pub(crate) const TOKEN_DIV: i32 = b'/' as i32;
pub(crate) const TOKEN_MOD: i32 = b'%' as i32;
pub(crate) const TOKEN_LPAR: i32 = b'(' as i32;
pub(crate) const TOKEN_RPAR: i32 = b')' as i32;
pub(crate) const TOKEN_PLUS: i32 = b'+' as i32;
pub(crate) const TOKEN_MINUS: i32 = b'-' as i32;
pub(crate) const TOKEN_COMMA: i32 = b',' as i32;
pub(crate) const TOKEN_LBRACE: i32 = b'{' as i32;
pub(crate) const TOKEN_RBRACE: i32 = b'}' as i32;
pub(crate) const TOKEN_LBRACKET: i32 = b'[' as i32;
pub(crate) const TOKEN_RBRACKET: i32 = b']' as i32;
pub(crate) const TOKEN_QMARK: i32 = b'?' as i32;
pub(crate) const TOKEN_EQ: i32 = b'=' as i32;
pub(crate) const TOKEN_GT: i32 = b'>' as i32;
pub(crate) const TOKEN_LT: i32 = b'<' as i32;
pub(crate) const TOKEN_COLON: i32 = b':' as i32;
pub(crate) const TOKEN_SHL: i32 = 256;
pub(crate) const TOKEN_SHR: i32 = TOKEN_SHL + 1;
pub(crate) const TOKEN_SAR: i32 = TOKEN_SHR + 1;
pub(crate) const TOKEN_SDIV: i32 = TOKEN_SAR + 1;
pub(crate) const TOKEN_SMOD: i32 = TOKEN_SDIV + 1;
pub(crate) const TOKEN_GE: i32 = TOKEN_SMOD + 1;
pub(crate) const TOKEN_LE: i32 = TOKEN_GE + 1;
pub(crate) const TOKEN_NE: i32 = TOKEN_LE + 1;
pub(crate) const TOKEN_LEG: i32 = TOKEN_NE + 1;
pub(crate) const TOKEN_DBL_AND: i32 = TOKEN_LEG + 1;
pub(crate) const TOKEN_DBL_OR: i32 = TOKEN_DBL_AND + 1;
pub(crate) const TOKEN_DBL_XOR: i32 = TOKEN_DBL_OR + 1;
pub(crate) const TOKEN_MAX_OPERATOR: i32 = TOKEN_DBL_XOR + 1;
pub(crate) const TOKEN_NUM: i32 = TOKEN_MAX_OPERATOR + 1;
pub(crate) const TOKEN_ERRNUM: i32 = TOKEN_NUM + 1;
pub(crate) const TOKEN_STR: i32 = TOKEN_ERRNUM + 1;
pub(crate) const TOKEN_ERRSTR: i32 = TOKEN_STR + 1;
pub(crate) const TOKEN_ID: i32 = TOKEN_ERRSTR + 1;
pub(crate) const TOKEN_FLOAT: i32 = TOKEN_ID + 1;
pub(crate) const TOKEN_HERE: i32 = TOKEN_FLOAT + 1;
pub(crate) const TOKEN_BASE: i32 = TOKEN_HERE + 1;
pub(crate) const TOKEN_START_ASM: i32 = TOKEN_BASE + 1;
pub(crate) const TOKEN_SEG: i32 = TOKEN_START_ASM + 1;
pub(crate) const TOKEN_WRT: i32 = TOKEN_SEG + 1;
pub(crate) const TOKEN_TIMES: i32 = TOKEN_WRT + 1;
pub(crate) const TOKEN_FLOATIZE: i32 = TOKEN_TIMES + 1;
pub(crate) const TOKEN_STRFUNC: i32 = TOKEN_FLOATIZE + 1;
pub(crate) const TOKEN_IFUNC: i32 = TOKEN_STRFUNC + 1;
pub(crate) const TOKEN_DECORATOR: i32 = TOKEN_IFUNC + 1;
pub(crate) const TOKEN_MASM_PTR: i32 = TOKEN_DECORATOR + 1;
pub(crate) const TOKEN_MASM_FLAT: i32 = TOKEN_MASM_PTR + 1;
pub(crate) const TOKEN_OPMASK: i32 = TOKEN_MASM_FLAT + 1;
pub(crate) const TOKEN_SIZE: i32 = TOKEN_OPMASK + 1;
pub(crate) const TOKEN_SPECIAL: i32 = TOKEN_SIZE + 1;
pub(crate) const TOKEN_PREFIX: i32 = TOKEN_SPECIAL + 1;
pub(crate) const TOKEN_BRCCONST: i32 = TOKEN_PREFIX + 1;
pub(crate) const TOKEN_REG: i32 = TOKEN_BRCCONST + 1;
pub(crate) const TOKEN_INSN: i32 = TOKEN_REG + 1;
pub(crate) const TOKEN_END_ASM: i32 = TOKEN_INSN + 1;
pub(crate) const TOKEN_START_PP: i32 = TOKEN_END_ASM;
pub(crate) const TOKEN_OTHER: i32 = TOKEN_START_PP + 1;
pub(crate) const TOKEN_PREPROC_ID: i32 = TOKEN_OTHER + 1;
pub(crate) const TOKEN_MMACRO_PARAM: i32 = TOKEN_PREPROC_ID + 1;
pub(crate) const TOKEN_LOCAL_SYMBOL: i32 = TOKEN_MMACRO_PARAM + 1;
pub(crate) const TOKEN_LOCAL_MACRO: i32 = TOKEN_LOCAL_SYMBOL + 1;
pub(crate) const TOKEN_ENVIRON: i32 = TOKEN_LOCAL_MACRO + 1;
pub(crate) const TOKEN_INTERNAL_STR: i32 = TOKEN_ENVIRON + 1;
pub(crate) const TOKEN_NAKED_STR: i32 = TOKEN_INTERNAL_STR + 1;
pub(crate) const TOKEN_PREPROC_Q: i32 = TOKEN_NAKED_STR + 1;
pub(crate) const TOKEN_PREPROC_QQ: i32 = TOKEN_PREPROC_Q + 1;
pub(crate) const TOKEN_PREPROC_SQ: i32 = TOKEN_PREPROC_QQ + 1;
pub(crate) const TOKEN_PREPROC_SQQ: i32 = TOKEN_PREPROC_SQ + 1;
pub(crate) const TOKEN_PASTE: i32 = TOKEN_PREPROC_SQQ + 1;
pub(crate) const TOKEN_COND_COMMA: i32 = TOKEN_PASTE + 1;
pub(crate) const TOKEN_INDIRECT: i32 = TOKEN_COND_COMMA + 1;
pub(crate) const TOKEN_XDEF_PARAM: i32 = TOKEN_INDIRECT + 1;
pub(crate) const TOKEN_SMAC_START_PARAMS: i32 = TOKEN_XDEF_PARAM + 1;

// Flags of tokens.

pub(crate) const TFLAG_BRC: u32 = 1 << 0;
pub(crate) const TFLAG_BRC_OPT: u32 = 1 << 1;
pub(crate) const TFLAG_BRC_ANY: u32 = TFLAG_BRC | TFLAG_BRC_OPT;
pub(crate) const TFLAG_BRDCAST: u32 = 1 << 2;
pub(crate) const TFLAG_WARN: u32 = 1 << 3;
pub(crate) const TFLAG_DUP: u32 = 1 << 4;
pub(crate) const TFLAG_ORBIT: u32 = 1 << 5;

// Formats of floating-point numbers.

pub(crate) const FLOAT_8: i32 = 0;
pub(crate) const FLOAT_16: i32 = FLOAT_8 + 1;
pub(crate) const FLOAT_B16: i32 = FLOAT_16 + 1;
pub(crate) const FLOAT_32: i32 = FLOAT_B16 + 1;
pub(crate) const FLOAT_64: i32 = FLOAT_32 + 1;
pub(crate) const FLOAT_80M: i32 = FLOAT_64 + 1;
pub(crate) const FLOAT_80E: i32 = FLOAT_80M + 1;
pub(crate) const FLOAT_128L: i32 = FLOAT_80E + 1;
pub(crate) const FLOAT_128H: i32 = FLOAT_128L + 1;
pub(crate) const FLOAT_ERR: i32 = FLOAT_128H + 1;

// Functions that change a string.

pub(crate) const STRFUNC_UTF16: i32 = 0;
pub(crate) const STRFUNC_UTF16LE: i32 = STRFUNC_UTF16 + 1;
pub(crate) const STRFUNC_UTF16BE: i32 = STRFUNC_UTF16LE + 1;
pub(crate) const STRFUNC_UTF32: i32 = STRFUNC_UTF16BE + 1;
pub(crate) const STRFUNC_UTF32LE: i32 = STRFUNC_UTF32 + 1;
pub(crate) const STRFUNC_UTF32BE: i32 = STRFUNC_UTF32LE + 1;

// Functions of an integer.

pub(crate) const IFUNC_ILOG2E: i32 = 0;
pub(crate) const IFUNC_ILOG2W: i32 = IFUNC_ILOG2E + 1;
pub(crate) const IFUNC_ILOG2F: i32 = IFUNC_ILOG2W + 1;
pub(crate) const IFUNC_ILOG2C: i32 = IFUNC_ILOG2F + 1;

pub(crate) const R_ZERO: i32 = 0;
pub(crate) const R_NONE: i32 = -1;

// Prefixes of instructions.

pub(crate) const P_NONE: i32 = 0;
pub(crate) const P_ANY: i32 = 1;
pub(crate) const PREFIX_ENUM_START: i32 = REG_ENUM_LIMIT;
pub(crate) const P_A16: i32 = PREFIX_ENUM_START;
pub(crate) const P_A32: i32 = P_A16 + 1;
pub(crate) const P_A64: i32 = P_A32 + 1;
pub(crate) const P_ASP: i32 = P_A64 + 1;
pub(crate) const P_LOCK: i32 = P_ASP + 1;
pub(crate) const P_O16: i32 = P_LOCK + 1;
pub(crate) const P_O32: i32 = P_O16 + 1;
pub(crate) const P_O64: i32 = P_O32 + 1;
pub(crate) const P_OSP: i32 = P_O64 + 1;
pub(crate) const P_REP: i32 = P_OSP + 1;
pub(crate) const P_REPE: i32 = P_REP + 1;
pub(crate) const P_REPNE: i32 = P_REPE + 1;
pub(crate) const P_REPNZ: i32 = P_REPNE + 1;
pub(crate) const P_REPZ: i32 = P_REPNZ + 1;
pub(crate) const P_WAIT: i32 = P_REPZ + 1;
pub(crate) const P_XACQUIRE: i32 = P_WAIT + 1;
pub(crate) const P_XRELEASE: i32 = P_XACQUIRE + 1;
pub(crate) const P_BND: i32 = P_XRELEASE + 1;
pub(crate) const P_NOBND: i32 = P_BND + 1;
pub(crate) const P_REX: i32 = P_NOBND + 1;
pub(crate) const P_REX2: i32 = P_REX + 1;
pub(crate) const P_EVEX: i32 = P_REX2 + 1;
pub(crate) const P_VEX: i32 = P_EVEX + 1;
pub(crate) const P_VEX3: i32 = P_VEX + 1;
pub(crate) const P_VEX2: i32 = P_VEX3 + 1;
pub(crate) const P_NF: i32 = P_VEX2 + 1;
pub(crate) const P_ZU: i32 = P_NF + 1;
pub(crate) const P_PT: i32 = P_ZU + 1;
pub(crate) const P_PN: i32 = P_PT + 1;
pub(crate) const PREFIX_ENUM_LIMIT: i32 = P_PN + 1;

// Places of the prefixes. The prefixes are written in this order.

pub(crate) const PPS_WAIT: u32 = 0;
pub(crate) const PPS_SEG: u32 = PPS_WAIT + 1;
pub(crate) const PPS_ASIZE: u32 = PPS_SEG + 1;
pub(crate) const PPS_LOCK: u32 = PPS_ASIZE + 1;
pub(crate) const PPS_OSIZE: u32 = PPS_LOCK + 1;
pub(crate) const PPS_REP: u32 = PPS_OSIZE + 1;
pub(crate) const PPS_REX: u32 = PPS_REP + 1;
pub(crate) const PPS_NF: u32 = PPS_REX + 1;
pub(crate) const PPS_ZU: u32 = PPS_NF + 1;
pub(crate) const MAXPREFIX: u32 = PPS_ZU + 1;

// Sizes in bytes.

pub(crate) const SIZE_BYTE: u32 = 1;
pub(crate) const SIZE_WORD: u32 = 2;
pub(crate) const SIZE_DWORD: u32 = 4;
pub(crate) const SIZE_LONG: u32 = 4;
pub(crate) const SIZE_QWORD: u32 = 8;
pub(crate) const SIZE_TWORD: u32 = 10;
pub(crate) const SIZE_OWORD: u32 = 16;
pub(crate) const SIZE_YWORD: u32 = 32;
pub(crate) const SIZE_ZWORD: u32 = 64;

// Sizes and special words.

pub(crate) const SIZE_ENUM_START: i32 = PREFIX_ENUM_LIMIT;
pub(crate) const S_BYTE: i32 = SIZE_ENUM_START;
pub(crate) const S_WORD: i32 = S_BYTE + 1;
pub(crate) const S_DWORD: i32 = S_WORD + 1;
pub(crate) const S_LONG: i32 = S_DWORD + 1;
pub(crate) const S_QWORD: i32 = S_LONG + 1;
pub(crate) const S_TWORD: i32 = S_QWORD + 1;
pub(crate) const S_OWORD: i32 = S_TWORD + 1;
pub(crate) const S_YWORD: i32 = S_OWORD + 1;
pub(crate) const S_ZWORD: i32 = S_YWORD + 1;
pub(crate) const SIZE_ENUM_LIMIT: i32 = S_ZWORD + 1;
pub(crate) const SPECIAL_ENUM_START: i32 = SIZE_ENUM_LIMIT;
pub(crate) const S_ABS: i32 = SPECIAL_ENUM_START;
pub(crate) const S_FAR: i32 = S_ABS + 1;
pub(crate) const S_NEAR: i32 = S_FAR + 1;
pub(crate) const S_NOSPLIT: i32 = S_NEAR + 1;
pub(crate) const S_REL: i32 = S_NOSPLIT + 1;
pub(crate) const S_SHORT: i32 = S_REL + 1;
pub(crate) const S_STRICT: i32 = S_SHORT + 1;
pub(crate) const S_TO: i32 = S_STRICT + 1;
pub(crate) const SPECIAL_ENUM_LIMIT: i32 = S_TO + 1;

// Decorators in braces.

pub(crate) const DECORATOR_ENUM_START: i32 = SPECIAL_ENUM_LIMIT;
pub(crate) const BRC_1TO2: i32 = DECORATOR_ENUM_START;
pub(crate) const BRC_1TO4: i32 = BRC_1TO2 + 1;
pub(crate) const BRC_1TO8: i32 = BRC_1TO4 + 1;
pub(crate) const BRC_1TO16: i32 = BRC_1TO8 + 1;
pub(crate) const BRC_1TO32: i32 = BRC_1TO16 + 1;
pub(crate) const BRC_RN: i32 = BRC_1TO32 + 1;
pub(crate) const BRC_RD: i32 = BRC_RN + 1;
pub(crate) const BRC_RU: i32 = BRC_RD + 1;
pub(crate) const BRC_RZ: i32 = BRC_RU + 1;
pub(crate) const BRC_SAE: i32 = BRC_RZ + 1;
pub(crate) const BRC_Z: i32 = BRC_SAE + 1;
pub(crate) const DECORATOR_ENUM_LIMIT: i32 = BRC_Z + 1;

// Default flags of `CCMPcc` and `CTESTcc`.

pub(crate) const DFV_CF: i32 = 1;
pub(crate) const DFV_ZF: i32 = 2;
pub(crate) const DFV_SF: i32 = 4;
pub(crate) const DFV_OF: i32 = 8;

// Flags of an address in memory.

pub(crate) const EAF_BYTEOFFS: u32 = 1;
pub(crate) const EAF_WORDOFFS: u32 = 2;
pub(crate) const EAF_TIMESTWO: u32 = 4;
pub(crate) const EAF_REL: u32 = 8;
pub(crate) const EAF_ABS: u32 = 16;
pub(crate) const EAF_MIB: u32 = 32;
pub(crate) const EAF_SIB: u32 = 64;
pub(crate) const EAF_NOTFSGS: u32 = 128;
pub(crate) const EAF_FS: u32 = 256;
pub(crate) const EAF_GS: u32 = 512;
