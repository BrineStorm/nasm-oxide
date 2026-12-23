//! Flags that describe the type of an operand and the decorators that it can have.
//!
//! An operand belongs to a class when it has all bits of the class.

// The arguments of these functions are constants, and the compiler checks the overflow.
#![allow(clippy::arithmetic_side_effects)]

const fn mask(bits: u32, shift: u32) -> u64 {
    ((1 << bits) - 1) << shift
}

const fn deco_mask(bits: u32, shift: u32) -> u16 {
    ((1 << bits) - 1) << shift
}

const fn optype(bit: u32) -> u64 {
    1 << (OPTYPE_SHIFT + bit)
}

const fn modifier(bit: u32) -> u64 {
    1 << (MODIFIER_SHIFT + bit)
}

const fn reg_class(bit: u32) -> u64 {
    1 << (REG_CLASS_SHIFT + bit)
}

const fn subclass(bit: u32) -> u64 {
    1 << (SUBCLASS_SHIFT + bit)
}

const fn size(bit: u32) -> u64 {
    1 << (SIZE_SHIFT + bit)
}

const fn regset(bit: u32) -> u64 {
    1 << (REGSET_SHIFT + bit)
}

const fn brsize(bit: u32) -> u16 {
    1 << (BRSIZE_SHIFT + bit)
}

/// The bits of the decorators for a number of elements, where 0 is `{1to2}`.
pub(crate) const fn val_brnum(value: u16) -> u16 {
    (value & 7) << BRNUM_SHIFT
}

/// The flags that depend on the number of a register.
pub(crate) const fn rn_flags(number: u32) -> u64 {
    (if number == 0 { RN_ZERO } else { RN_NZERO }) | (if number < 16 { RN_L16 } else { 0 })
}

/// Tells whether `op` belongs to `class`.
pub(crate) const fn is_class(class: u64, op: u64) -> bool {
    class & !op == 0
}

/// The size of an operand for the size of a broadcast element.
pub(crate) const fn brsize_to_size(decoflags: u16) -> u64 {
    ((decoflags & BRSIZE_MASK) as u64) << (SIZE_SHIFT - BRSIZE_SHIFT)
}

pub(crate) const OPTYPE_SHIFT: u32 = 0;
pub(crate) const OPTYPE_BITS: u32 = 4;
pub(crate) const OPTYPE_MASK: u64 = mask(OPTYPE_BITS, OPTYPE_SHIFT);
pub(crate) const MODIFIER_SHIFT: u32 = OPTYPE_SHIFT + OPTYPE_BITS;
pub(crate) const MODIFIER_BITS: u32 = 3;
pub(crate) const MODIFIER_MASK: u64 = mask(MODIFIER_BITS, MODIFIER_SHIFT);
pub(crate) const REG_CLASS_SHIFT: u32 = MODIFIER_SHIFT + MODIFIER_BITS;
pub(crate) const REG_CLASS_BITS: u32 = 11;
pub(crate) const REG_CLASS_MASK: u64 = mask(REG_CLASS_BITS, REG_CLASS_SHIFT);
pub(crate) const SUBCLASS_SHIFT: u32 = REG_CLASS_SHIFT + REG_CLASS_BITS;
pub(crate) const SUBCLASS_BITS: u32 = 14;
pub(crate) const SUBCLASS_MASK: u64 = mask(SUBCLASS_BITS, SUBCLASS_SHIFT);
pub(crate) const SIZE_SHIFT: u32 = SUBCLASS_SHIFT + SUBCLASS_BITS;
pub(crate) const SIZE_BITS: u32 = 16;
pub(crate) const SIZE_MASK: u64 = mask(SIZE_BITS, SIZE_SHIFT);
pub(crate) const REGSET_SHIFT: u32 = SIZE_SHIFT + SIZE_BITS;
pub(crate) const REGSET_BITS: u32 = 5;
pub(crate) const REGSET_MASK: u64 = mask(REGSET_BITS, REGSET_SHIFT);
/// Register number in 'basereg'
pub(crate) const REGISTER: u64 = optype(0);
pub(crate) const IMMEDIATE: u64 = optype(1);
/// For r/m, ie EA, operands
pub(crate) const REGMEM: u64 = optype(2);
pub(crate) const MEMORY: u64 = optype(3) | REGMEM;
/// 8 bits (BYTE)
pub(crate) const BITS8: u64 = size(0);
/// 16 bits (WORD)
pub(crate) const BITS16: u64 = size(1);
/// 32 bits (DWORD)
pub(crate) const BITS32: u64 = size(2);
/// 64 bits (QWORD), x64 and FPU only
pub(crate) const BITS64: u64 = size(3);
/// 80 bits (TWORD), FPU only
pub(crate) const BITS80: u64 = size(4);
/// 128 bits (OWORD)
pub(crate) const BITS128: u64 = size(5);
/// 256 bits (YWORD)
pub(crate) const BITS256: u64 = size(6);
/// 512 bits (ZWORD)
pub(crate) const BITS512: u64 = size(7);
/// Grotty: this means 16:16 or 16:32, like in CALL/JMP
pub(crate) const FAR: u64 = size(8);
pub(crate) const NEAR: u64 = size(9);
/// And this means what it says :)
pub(crate) const SHORT: u64 = size(10);
/// JMP ABS, MOV ABS
pub(crate) const ABS: u64 = size(11);
/// Reverse effect in FADD, FSUB &c
pub(crate) const TO: u64 = modifier(0);
/// Operand is followed by a colon
pub(crate) const COLON: u64 = modifier(1);
/// Do not optimize this operand
pub(crate) const STRICT: u64 = modifier(2);
pub(crate) const REG_CLASS_CDT: u64 = reg_class(0);
pub(crate) const REG_CLASS_GPR: u64 = reg_class(1);
pub(crate) const REG_CLASS_SREG: u64 = reg_class(2);
pub(crate) const REG_CLASS_FPUREG: u64 = reg_class(3);
pub(crate) const REG_CLASS_RM_MMX: u64 = reg_class(4);
pub(crate) const REG_CLASS_RM_XMM: u64 = reg_class(5);
pub(crate) const REG_CLASS_RM_YMM: u64 = reg_class(6);
pub(crate) const REG_CLASS_RM_ZMM: u64 = reg_class(7);
pub(crate) const REG_CLASS_OPMASK: u64 = reg_class(8);
pub(crate) const REG_CLASS_BND: u64 = reg_class(9);
pub(crate) const REG_CLASS_RM_TMM: u64 = reg_class(10);
pub(crate) const REG_CLASS_VECTOR: u64 =
    REG_CLASS_RM_XMM | REG_CLASS_RM_YMM | REG_CLASS_RM_ZMM | REG_CLASS_RM_TMM;
/// Register number 0-15
pub(crate) const RN_L16: u64 = subclass(10);
/// Register number 0
pub(crate) const RN_ZERO: u64 = subclass(11) | RN_L16;
/// Register number 1+
pub(crate) const RN_NZERO: u64 = subclass(12);
/// Register number 1-15
pub(crate) const RN_1_15: u64 = RN_NZERO | RN_L16;
pub(crate) const RM_L16: u64 = RN_L16 | REGMEM;
pub(crate) const RM_ZERO: u64 = RN_ZERO | REGMEM;
pub(crate) const RM_NZERO: u64 = RN_NZERO | REGMEM;
/// Valid segment selector
pub(crate) const RM_SEL: u64 = subclass(13) | REGMEM;
pub(crate) const REG_L16: u64 = RN_L16 | REGISTER;
pub(crate) const REG_ZERO: u64 = RN_ZERO | REGISTER;
pub(crate) const REG_NZERO: u64 = RN_NZERO | REGISTER;
pub(crate) const REG_1_15: u64 = RN_1_15 | REGISTER;
pub(crate) const REG_SMASK: u64 = SUBCLASS_MASK;
/// 'normal' reg, qualifies as EA
pub(crate) const REG_EA: u64 = REGMEM | REGISTER;
/// Integer operand
pub(crate) const RM_GPR: u64 = REG_CLASS_GPR | REGMEM;
/// Integer register
pub(crate) const REG_GPR: u64 = REG_CLASS_GPR | REG_EA;
/// Fp stack registers
pub(crate) const FPUREG: u64 = REG_CLASS_FPUREG | REGISTER;
/// Fp stack register zero
pub(crate) const FPU0: u64 = REG_CLASS_FPUREG | REG_ZERO;
/// MMX operand
pub(crate) const RM_MMX: u64 = REG_CLASS_RM_MMX | REGMEM;
/// MMX register
pub(crate) const MMXREG: u64 = REG_CLASS_RM_MMX | REG_EA;
/// XMM operand
pub(crate) const RM_XMM: u64 = REG_CLASS_RM_XMM | REGMEM;
/// XMM register
pub(crate) const XMMREG: u64 = REG_CLASS_RM_XMM | REG_EA;
/// XMM operand reg 0-15
pub(crate) const RM_XMM_L16: u64 = REG_CLASS_RM_XMM | REGMEM | RN_L16;
/// XMM register 0-15
pub(crate) const XMM_L16: u64 = REG_CLASS_RM_XMM | REG_EA | RN_L16;
/// XMM register 0
pub(crate) const XMM0: u64 = REG_CLASS_RM_XMM | REGMEM | REG_ZERO;
/// YMM operand
pub(crate) const RM_YMM: u64 = REG_CLASS_RM_YMM | REGMEM;
/// YMM register
pub(crate) const YMMREG: u64 = REG_CLASS_RM_YMM | REG_EA;
/// YMM operand reg 0-15
pub(crate) const RM_YMM_L16: u64 = REG_CLASS_RM_YMM | REGMEM | RN_L16;
/// YMM register 0-15
pub(crate) const YMM_L16: u64 = REG_CLASS_RM_YMM | REG_EA | RN_L16;
/// YMM register 0
pub(crate) const YMM0: u64 = REG_CLASS_RM_YMM | REGMEM | REG_ZERO;
/// ZMM operand
pub(crate) const RM_ZMM: u64 = REG_CLASS_RM_ZMM | REGMEM;
/// ZMM register
pub(crate) const ZMMREG: u64 = REG_CLASS_RM_ZMM | REG_EA;
/// ZMM operand reg 0-15
pub(crate) const RM_ZMM_L16: u64 = REG_CLASS_RM_ZMM | REGMEM | RN_L16;
/// ZMM register 0-15
pub(crate) const ZMM_L16: u64 = REG_CLASS_RM_ZMM | REG_EA | RN_L16;
/// ZMM register 0
pub(crate) const ZMM0: u64 = REG_CLASS_RM_ZMM | REGMEM | REG_ZERO;
/// Opmask operand
pub(crate) const RM_OPMASK: u64 = REG_CLASS_OPMASK | REGMEM;
/// Opmask register
pub(crate) const OPMASKREG: u64 = REG_CLASS_OPMASK | REG_EA;
/// Opmask register zero (k0)
pub(crate) const OPMASK0: u64 = REG_CLASS_OPMASK | REG_EA;
pub(crate) const RM_K: u64 = RM_OPMASK;
pub(crate) const KREG: u64 = OPMASKREG;
/// Bounds operand
pub(crate) const RM_BND: u64 = REG_CLASS_BND | REGMEM;
/// Bounds register
pub(crate) const BNDREG: u64 = REG_CLASS_BND | REG_EA;
/// TMM (AMX) register
pub(crate) const TMMREG: u64 = REG_CLASS_RM_TMM | REG_EA;
/// CRn, DRn and TRn
pub(crate) const REG_CDT: u64 = REG_CLASS_CDT | REGISTER;
/// CRn
pub(crate) const REG_CREG: u64 = subclass(0) | REG_CDT;
/// DRn
pub(crate) const REG_DREG: u64 = subclass(1) | REG_CDT;
/// TRn
pub(crate) const REG_TREG: u64 = subclass(2) | REG_CDT;
/// Segment register
pub(crate) const REG_SREG: u64 = REG_CLASS_SREG | REG_L16 | BITS16;
/// ES
pub(crate) const REG_ES: u64 = subclass(0) | subclass(2) | REG_SREG;
/// CS
pub(crate) const REG_CS: u64 = subclass(1) | subclass(2) | REG_SREG;
/// SS
pub(crate) const REG_SS: u64 = subclass(0) | subclass(3) | REG_SREG;
/// DS
pub(crate) const REG_DS: u64 = subclass(1) | subclass(3) | REG_SREG;
/// FS
pub(crate) const REG_FS: u64 = subclass(0) | subclass(4) | REG_SREG;
/// GS
pub(crate) const REG_GS: u64 = subclass(1) | subclass(4) | REG_SREG;
/// FS or GS
pub(crate) const REG_FSGS: u64 = subclass(4) | REG_SREG;
pub(crate) const REG_SEG6: u64 = subclass(0) | subclass(5) | REG_SREG;
pub(crate) const REG_SEG7: u64 = subclass(1) | subclass(5) | REG_SREG;
pub(crate) const REG_SEG67: u64 = subclass(5) | REG_SREG;
pub(crate) const REG8: u64 = REG_GPR | BITS8;
pub(crate) const REG16: u64 = REG_GPR | BITS16 | RM_SEL;
pub(crate) const REG32: u64 = REG_GPR | BITS32 | RM_SEL;
pub(crate) const REG64: u64 = REG_GPR | BITS64 | RM_SEL;
pub(crate) const REG_ACCUM: u64 = REG_GPR | REG_ZERO;
pub(crate) const REG_AL: u64 = REG_ACCUM | REG8;
pub(crate) const REG_AX: u64 = REG_ACCUM | REG16;
pub(crate) const REG_EAX: u64 = REG_ACCUM | REG32;
pub(crate) const REG_RAX: u64 = REG_ACCUM | REG64;
pub(crate) const REG_COUNT: u64 = REG_GPR | REG_1_15 | subclass(0);
pub(crate) const REG_CL: u64 = REG_COUNT | REG8;
pub(crate) const REG_CX: u64 = REG_COUNT | REG16;
pub(crate) const REG_ECX: u64 = REG_COUNT | REG32;
pub(crate) const REG_RCX: u64 = REG_COUNT | REG64;
pub(crate) const REG_DATA: u64 = REG_GPR | REG_1_15 | subclass(1);
pub(crate) const REG_DL: u64 = REG_DATA | REG8;
pub(crate) const REG_DX: u64 = REG_DATA | REG16;
pub(crate) const REG_EDX: u64 = REG_DATA | REG32;
pub(crate) const REG_RDX: u64 = REG_DATA | REG64;
pub(crate) const REG_BASE: u64 = REG_GPR | REG_1_15 | subclass(2);
pub(crate) const REG_BL: u64 = REG_BASE | REG8;
pub(crate) const REG_BX: u64 = REG_BASE | REG16;
pub(crate) const REG_EBX: u64 = REG_BASE | REG32;
pub(crate) const REG_RBX: u64 = REG_BASE | REG64;
pub(crate) const REG_HIGH: u64 = REG8 | REG_1_15 | subclass(3);
pub(crate) const REG_NA: u64 = REG_GPR | REG_NZERO;
pub(crate) const REG8NA: u64 = REG_NA | REG8;
pub(crate) const REG16NA: u64 = REG_NA | REG16;
pub(crate) const REG32NA: u64 = REG_NA | REG32;
pub(crate) const REG64NA: u64 = REG_NA | REG64;
/// Simple [address] offset - absolute!
pub(crate) const MEM_OFFS: u64 = subclass(0) | MEMORY;
/// IP-relative offset
pub(crate) const IP_REL: u64 = subclass(1) | MEMORY;
/// 128-bit vector SIB
pub(crate) const XMEM: u64 = subclass(2) | MEMORY;
/// 256-bit vector SIB
pub(crate) const YMEM: u64 = subclass(3) | MEMORY;
/// 512-bit vector SIB
pub(crate) const ZMEM: u64 = subclass(4) | MEMORY;
pub(crate) const MEMORY_ANY: u64 = MEMORY
    | RM_GPR
    | RM_MMX
    | RM_XMM
    | RM_YMM
    | RM_ZMM
    | RM_L16
    | RM_ZERO
    | RM_NZERO
    | RM_OPMASK
    | RM_BND;
/// Operand is NOT a brcconst
pub(crate) const IMM_NORMAL: u64 = subclass(0) | IMMEDIATE;
/// Operand equals 1
pub(crate) const UNITY: u64 = subclass(1) | IMMEDIATE;
/// Operand is in the range -128..127 mod 2^16
pub(crate) const SBYTEWORD: u64 = subclass(2) | IMMEDIATE;
/// Operand is in the range -128..127 mod 2^32
pub(crate) const SBYTEDWORD: u64 = subclass(3) | IMMEDIATE;
/// Operand is in the range -0x80000000..0x7FFFFFFF
pub(crate) const SDWORD: u64 = subclass(4) | IMMEDIATE;
/// Operand is in the range 0..0xFFFFFFFF
pub(crate) const UDWORD: u64 = subclass(5) | IMMEDIATE;
/// Operand is in the range 0-15
pub(crate) const FOURBITS: u64 = subclass(6) | IMMEDIATE;
/// Operand value is known at compile time
pub(crate) const IMM_KNOWN: u64 = subclass(7) | IMMEDIATE;
pub(crate) const BYTEEXTMASK: u64 = subclass(2) | subclass(3);
pub(crate) const DWORDEXTMASK: u64 = subclass(4) | subclass(5);
pub(crate) const RS2: u64 = regset(0);
pub(crate) const RS4: u64 = regset(1);
pub(crate) const RS8: u64 = regset(2);
pub(crate) const RS16: u64 = regset(3);
pub(crate) const RS32: u64 = regset(4);
pub(crate) const OPMASK_SHIFT: u32 = 0;
pub(crate) const OPMASK_BITS: u32 = 4;
pub(crate) const OPMASK_MASK: u16 = deco_mask(OPMASK_BITS, OPMASK_SHIFT);
pub(crate) const Z_SHIFT: u32 = 4;
pub(crate) const Z_BITS: u32 = 1;
pub(crate) const Z_MASK: u16 = deco_mask(Z_BITS, Z_SHIFT);
pub(crate) const BRDCAST_SHIFT: u32 = 5;
pub(crate) const BRDCAST_BITS: u32 = 1;
pub(crate) const BRDCAST_MASK: u16 = deco_mask(BRDCAST_BITS, BRDCAST_SHIFT);
pub(crate) const STATICRND_SHIFT: u32 = 6;
pub(crate) const STATICRND_BITS: u32 = 1;
pub(crate) const STATICRND_MASK: u16 = deco_mask(STATICRND_BITS, STATICRND_SHIFT);
pub(crate) const SAE_SHIFT: u32 = 7;
pub(crate) const SAE_BITS: u32 = 1;
pub(crate) const SAE_MASK: u16 = deco_mask(SAE_BITS, SAE_SHIFT);
pub(crate) const BRSIZE_SHIFT: u32 = 8;
pub(crate) const BRSIZE_BITS: u32 = 4;
pub(crate) const BRSIZE_MASK: u16 = deco_mask(BRSIZE_BITS, BRSIZE_SHIFT);
/// For potential future use
pub(crate) const BR_BITS8: u16 = brsize(0);
pub(crate) const BR_BITS16: u16 = brsize(1);
pub(crate) const BR_BITS32: u16 = brsize(2);
pub(crate) const BR_BITS64: u16 = brsize(3);
pub(crate) const BRNUM_SHIFT: u32 = 12;
pub(crate) const BRNUM_BITS: u32 = 3;
pub(crate) const BRNUM_MASK: u16 = deco_mask(BRNUM_BITS, BRNUM_SHIFT);
pub(crate) const BR_1TO2: u16 = val_brnum(0);
pub(crate) const BR_1TO4: u16 = val_brnum(1);
pub(crate) const BR_1TO8: u16 = val_brnum(2);
pub(crate) const BR_1TO16: u16 = val_brnum(3);
pub(crate) const BR_1TO32: u16 = val_brnum(4);
/// For potential future use
pub(crate) const BR_1TO64: u16 = val_brnum(5);
/// Opmask (k1 ~ 7) can be used
pub(crate) const MASK: u16 = OPMASK_MASK;
pub(crate) const Z: u16 = Z_MASK;
/// {1to32} : broadcast 16b * 32 to zmm(512b)
pub(crate) const B16: u16 = BRDCAST_MASK | BR_BITS16;
/// {1to16} : broadcast 32b * 16 to zmm(512b)
pub(crate) const B32: u16 = BRDCAST_MASK | BR_BITS32;
/// {1to8}  : broadcast 64b *  8 to zmm(512b)
pub(crate) const B64: u16 = BRDCAST_MASK | BR_BITS64;
/// ER(Embedded Rounding) == Static rounding mode
pub(crate) const ER: u16 = STATICRND_MASK;
/// SAE(Suppress All Exception)
pub(crate) const SAE: u16 = SAE_MASK;
