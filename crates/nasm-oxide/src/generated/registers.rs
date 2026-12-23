// Written by maint/gen_tables.py from the tables of NASM. Do not edit.

use crate::x86::opflags::*;

/// The name, the flags and the number of every register, starting with number 1.
pub(crate) static REGISTERS: [(&str, u64, u8); 344] = [
    ("ah", rn_flags(4) | REG_HIGH, 4),
    ("al", rn_flags(0) | REG_AL, 0),
    ("ax", rn_flags(0) | REG_AX, 0),
    ("bh", rn_flags(7) | REG_HIGH, 7),
    ("bl", rn_flags(3) | REG_BL, 3),
    ("bnd0", rn_flags(0) | BNDREG, 0),
    ("bnd1", rn_flags(1) | BNDREG, 1),
    ("bnd2", rn_flags(2) | BNDREG, 2),
    ("bnd3", rn_flags(3) | BNDREG, 3),
    ("bp", rn_flags(5) | REG16, 5),
    ("bpl", rn_flags(5) | REG8, 5),
    ("bx", rn_flags(3) | REG_BX, 3),
    ("ch", rn_flags(5) | REG_HIGH, 5),
    ("cl", rn_flags(1) | REG_CL, 1),
    ("cr0", rn_flags(0) | REG_CREG, 0),
    ("cr1", rn_flags(1) | REG_CREG, 1),
    ("cr10", rn_flags(10) | REG_CREG, 10),
    ("cr11", rn_flags(11) | REG_CREG, 11),
    ("cr12", rn_flags(12) | REG_CREG, 12),
    ("cr13", rn_flags(13) | REG_CREG, 13),
    ("cr14", rn_flags(14) | REG_CREG, 14),
    ("cr15", rn_flags(15) | REG_CREG, 15),
    ("cr16", rn_flags(16) | REG_CREG, 16),
    ("cr17", rn_flags(17) | REG_CREG, 17),
    ("cr18", rn_flags(18) | REG_CREG, 18),
    ("cr19", rn_flags(19) | REG_CREG, 19),
    ("cr2", rn_flags(2) | REG_CREG, 2),
    ("cr20", rn_flags(20) | REG_CREG, 20),
    ("cr21", rn_flags(21) | REG_CREG, 21),
    ("cr22", rn_flags(22) | REG_CREG, 22),
    ("cr23", rn_flags(23) | REG_CREG, 23),
    ("cr24", rn_flags(24) | REG_CREG, 24),
    ("cr25", rn_flags(25) | REG_CREG, 25),
    ("cr26", rn_flags(26) | REG_CREG, 26),
    ("cr27", rn_flags(27) | REG_CREG, 27),
    ("cr28", rn_flags(28) | REG_CREG, 28),
    ("cr29", rn_flags(29) | REG_CREG, 29),
    ("cr3", rn_flags(3) | REG_CREG, 3),
    ("cr30", rn_flags(30) | REG_CREG, 30),
    ("cr31", rn_flags(31) | REG_CREG, 31),
    ("cr4", rn_flags(4) | REG_CREG, 4),
    ("cr5", rn_flags(5) | REG_CREG, 5),
    ("cr6", rn_flags(6) | REG_CREG, 6),
    ("cr7", rn_flags(7) | REG_CREG, 7),
    ("cr8", rn_flags(8) | REG_CREG, 8),
    ("cr9", rn_flags(9) | REG_CREG, 9),
    ("cs", rn_flags(1) | REG_CS, 1),
    ("cx", rn_flags(1) | REG_CX, 1),
    ("dh", rn_flags(6) | REG_HIGH, 6),
    ("di", rn_flags(7) | REG16, 7),
    ("dil", rn_flags(7) | REG8, 7),
    ("dl", rn_flags(2) | REG_DL, 2),
    ("dr0", rn_flags(0) | REG_DREG, 0),
    ("dr1", rn_flags(1) | REG_DREG, 1),
    ("dr10", rn_flags(10) | REG_DREG, 10),
    ("dr11", rn_flags(11) | REG_DREG, 11),
    ("dr12", rn_flags(12) | REG_DREG, 12),
    ("dr13", rn_flags(13) | REG_DREG, 13),
    ("dr14", rn_flags(14) | REG_DREG, 14),
    ("dr15", rn_flags(15) | REG_DREG, 15),
    ("dr16", rn_flags(16) | REG_DREG, 16),
    ("dr17", rn_flags(17) | REG_DREG, 17),
    ("dr18", rn_flags(18) | REG_DREG, 18),
    ("dr19", rn_flags(19) | REG_DREG, 19),
    ("dr2", rn_flags(2) | REG_DREG, 2),
    ("dr20", rn_flags(20) | REG_DREG, 20),
    ("dr21", rn_flags(21) | REG_DREG, 21),
    ("dr22", rn_flags(22) | REG_DREG, 22),
    ("dr23", rn_flags(23) | REG_DREG, 23),
    ("dr24", rn_flags(24) | REG_DREG, 24),
    ("dr25", rn_flags(25) | REG_DREG, 25),
    ("dr26", rn_flags(26) | REG_DREG, 26),
    ("dr27", rn_flags(27) | REG_DREG, 27),
    ("dr28", rn_flags(28) | REG_DREG, 28),
    ("dr29", rn_flags(29) | REG_DREG, 29),
    ("dr3", rn_flags(3) | REG_DREG, 3),
    ("dr30", rn_flags(30) | REG_DREG, 30),
    ("dr31", rn_flags(31) | REG_DREG, 31),
    ("dr4", rn_flags(4) | REG_DREG, 4),
    ("dr5", rn_flags(5) | REG_DREG, 5),
    ("dr6", rn_flags(6) | REG_DREG, 6),
    ("dr7", rn_flags(7) | REG_DREG, 7),
    ("dr8", rn_flags(8) | REG_DREG, 8),
    ("dr9", rn_flags(9) | REG_DREG, 9),
    ("ds", rn_flags(3) | REG_DS, 3),
    ("dx", rn_flags(2) | REG_DX, 2),
    ("eax", rn_flags(0) | REG_EAX, 0),
    ("ebp", rn_flags(5) | REG32, 5),
    ("ebx", rn_flags(3) | REG_EBX, 3),
    ("ecx", rn_flags(1) | REG_ECX, 1),
    ("edi", rn_flags(7) | REG32, 7),
    ("edx", rn_flags(2) | REG_EDX, 2),
    ("es", rn_flags(0) | REG_ES, 0),
    ("esi", rn_flags(6) | REG32, 6),
    ("esp", rn_flags(4) | REG32, 4),
    ("fs", rn_flags(4) | REG_FS, 4),
    ("gs", rn_flags(5) | REG_GS, 5),
    ("k0", rn_flags(0) | OPMASKREG, 0),
    ("k1", rn_flags(1) | OPMASKREG, 1),
    ("k2", rn_flags(2) | OPMASKREG, 2),
    ("k3", rn_flags(3) | OPMASKREG, 3),
    ("k4", rn_flags(4) | OPMASKREG, 4),
    ("k5", rn_flags(5) | OPMASKREG, 5),
    ("k6", rn_flags(6) | OPMASKREG, 6),
    ("k7", rn_flags(7) | OPMASKREG, 7),
    ("mm0", rn_flags(0) | MMXREG, 0),
    ("mm1", rn_flags(1) | MMXREG, 1),
    ("mm2", rn_flags(2) | MMXREG, 2),
    ("mm3", rn_flags(3) | MMXREG, 3),
    ("mm4", rn_flags(4) | MMXREG, 4),
    ("mm5", rn_flags(5) | MMXREG, 5),
    ("mm6", rn_flags(6) | MMXREG, 6),
    ("mm7", rn_flags(7) | MMXREG, 7),
    ("r10", rn_flags(10) | REG64, 10),
    ("r10b", rn_flags(10) | REG8, 10),
    ("r10d", rn_flags(10) | REG32, 10),
    ("r10w", rn_flags(10) | REG16, 10),
    ("r11", rn_flags(11) | REG64, 11),
    ("r11b", rn_flags(11) | REG8, 11),
    ("r11d", rn_flags(11) | REG32, 11),
    ("r11w", rn_flags(11) | REG16, 11),
    ("r12", rn_flags(12) | REG64, 12),
    ("r12b", rn_flags(12) | REG8, 12),
    ("r12d", rn_flags(12) | REG32, 12),
    ("r12w", rn_flags(12) | REG16, 12),
    ("r13", rn_flags(13) | REG64, 13),
    ("r13b", rn_flags(13) | REG8, 13),
    ("r13d", rn_flags(13) | REG32, 13),
    ("r13w", rn_flags(13) | REG16, 13),
    ("r14", rn_flags(14) | REG64, 14),
    ("r14b", rn_flags(14) | REG8, 14),
    ("r14d", rn_flags(14) | REG32, 14),
    ("r14w", rn_flags(14) | REG16, 14),
    ("r15", rn_flags(15) | REG64, 15),
    ("r15b", rn_flags(15) | REG8, 15),
    ("r15d", rn_flags(15) | REG32, 15),
    ("r15w", rn_flags(15) | REG16, 15),
    ("r16", rn_flags(16) | REG64, 16),
    ("r16b", rn_flags(16) | REG8, 16),
    ("r16d", rn_flags(16) | REG32, 16),
    ("r16w", rn_flags(16) | REG16, 16),
    ("r17", rn_flags(17) | REG64, 17),
    ("r17b", rn_flags(17) | REG8, 17),
    ("r17d", rn_flags(17) | REG32, 17),
    ("r17w", rn_flags(17) | REG16, 17),
    ("r18", rn_flags(18) | REG64, 18),
    ("r18b", rn_flags(18) | REG8, 18),
    ("r18d", rn_flags(18) | REG32, 18),
    ("r18w", rn_flags(18) | REG16, 18),
    ("r19", rn_flags(19) | REG64, 19),
    ("r19b", rn_flags(19) | REG8, 19),
    ("r19d", rn_flags(19) | REG32, 19),
    ("r19w", rn_flags(19) | REG16, 19),
    ("r20", rn_flags(20) | REG64, 20),
    ("r20b", rn_flags(20) | REG8, 20),
    ("r20d", rn_flags(20) | REG32, 20),
    ("r20w", rn_flags(20) | REG16, 20),
    ("r21", rn_flags(21) | REG64, 21),
    ("r21b", rn_flags(21) | REG8, 21),
    ("r21d", rn_flags(21) | REG32, 21),
    ("r21w", rn_flags(21) | REG16, 21),
    ("r22", rn_flags(22) | REG64, 22),
    ("r22b", rn_flags(22) | REG8, 22),
    ("r22d", rn_flags(22) | REG32, 22),
    ("r22w", rn_flags(22) | REG16, 22),
    ("r23", rn_flags(23) | REG64, 23),
    ("r23b", rn_flags(23) | REG8, 23),
    ("r23d", rn_flags(23) | REG32, 23),
    ("r23w", rn_flags(23) | REG16, 23),
    ("r24", rn_flags(24) | REG64, 24),
    ("r24b", rn_flags(24) | REG8, 24),
    ("r24d", rn_flags(24) | REG32, 24),
    ("r24w", rn_flags(24) | REG16, 24),
    ("r25", rn_flags(25) | REG64, 25),
    ("r25b", rn_flags(25) | REG8, 25),
    ("r25d", rn_flags(25) | REG32, 25),
    ("r25w", rn_flags(25) | REG16, 25),
    ("r26", rn_flags(26) | REG64, 26),
    ("r26b", rn_flags(26) | REG8, 26),
    ("r26d", rn_flags(26) | REG32, 26),
    ("r26w", rn_flags(26) | REG16, 26),
    ("r27", rn_flags(27) | REG64, 27),
    ("r27b", rn_flags(27) | REG8, 27),
    ("r27d", rn_flags(27) | REG32, 27),
    ("r27w", rn_flags(27) | REG16, 27),
    ("r28", rn_flags(28) | REG64, 28),
    ("r28b", rn_flags(28) | REG8, 28),
    ("r28d", rn_flags(28) | REG32, 28),
    ("r28w", rn_flags(28) | REG16, 28),
    ("r29", rn_flags(29) | REG64, 29),
    ("r29b", rn_flags(29) | REG8, 29),
    ("r29d", rn_flags(29) | REG32, 29),
    ("r29w", rn_flags(29) | REG16, 29),
    ("r30", rn_flags(30) | REG64, 30),
    ("r30b", rn_flags(30) | REG8, 30),
    ("r30d", rn_flags(30) | REG32, 30),
    ("r30w", rn_flags(30) | REG16, 30),
    ("r31", rn_flags(31) | REG64, 31),
    ("r31b", rn_flags(31) | REG8, 31),
    ("r31d", rn_flags(31) | REG32, 31),
    ("r31w", rn_flags(31) | REG16, 31),
    ("r8", rn_flags(8) | REG64, 8),
    ("r8b", rn_flags(8) | REG8, 8),
    ("r8d", rn_flags(8) | REG32, 8),
    ("r8w", rn_flags(8) | REG16, 8),
    ("r9", rn_flags(9) | REG64, 9),
    ("r9b", rn_flags(9) | REG8, 9),
    ("r9d", rn_flags(9) | REG32, 9),
    ("r9w", rn_flags(9) | REG16, 9),
    ("rax", rn_flags(0) | REG_RAX, 0),
    ("rbp", rn_flags(5) | REG64, 5),
    ("rbx", rn_flags(3) | REG_RBX, 3),
    ("rcx", rn_flags(1) | REG_RCX, 1),
    ("rdi", rn_flags(7) | REG64, 7),
    ("rdx", rn_flags(2) | REG_RDX, 2),
    ("rsi", rn_flags(6) | REG64, 6),
    ("rsp", rn_flags(4) | REG64, 4),
    ("segr6", rn_flags(6) | REG_SEG67, 6),
    ("segr7", rn_flags(7) | REG_SEG67, 7),
    ("si", rn_flags(6) | REG16, 6),
    ("sil", rn_flags(6) | REG8, 6),
    ("sp", rn_flags(4) | REG16, 4),
    ("spl", rn_flags(4) | REG8, 4),
    ("ss", rn_flags(2) | REG_SS, 2),
    ("st0", rn_flags(0) | FPUREG, 0),
    ("st1", rn_flags(1) | FPUREG, 1),
    ("st2", rn_flags(2) | FPUREG, 2),
    ("st3", rn_flags(3) | FPUREG, 3),
    ("st4", rn_flags(4) | FPUREG, 4),
    ("st5", rn_flags(5) | FPUREG, 5),
    ("st6", rn_flags(6) | FPUREG, 6),
    ("st7", rn_flags(7) | FPUREG, 7),
    ("tmm0", rn_flags(0) | TMMREG, 0),
    ("tmm1", rn_flags(1) | TMMREG, 1),
    ("tmm2", rn_flags(2) | TMMREG, 2),
    ("tmm3", rn_flags(3) | TMMREG, 3),
    ("tmm4", rn_flags(4) | TMMREG, 4),
    ("tmm5", rn_flags(5) | TMMREG, 5),
    ("tmm6", rn_flags(6) | TMMREG, 6),
    ("tmm7", rn_flags(7) | TMMREG, 7),
    ("tr0", rn_flags(0) | REG_TREG, 0),
    ("tr1", rn_flags(1) | REG_TREG, 1),
    ("tr2", rn_flags(2) | REG_TREG, 2),
    ("tr3", rn_flags(3) | REG_TREG, 3),
    ("tr4", rn_flags(4) | REG_TREG, 4),
    ("tr5", rn_flags(5) | REG_TREG, 5),
    ("tr6", rn_flags(6) | REG_TREG, 6),
    ("tr7", rn_flags(7) | REG_TREG, 7),
    ("xmm0", rn_flags(0) | XMMREG, 0),
    ("xmm1", rn_flags(1) | XMMREG, 1),
    ("xmm10", rn_flags(10) | XMMREG, 10),
    ("xmm11", rn_flags(11) | XMMREG, 11),
    ("xmm12", rn_flags(12) | XMMREG, 12),
    ("xmm13", rn_flags(13) | XMMREG, 13),
    ("xmm14", rn_flags(14) | XMMREG, 14),
    ("xmm15", rn_flags(15) | XMMREG, 15),
    ("xmm16", rn_flags(16) | XMMREG, 16),
    ("xmm17", rn_flags(17) | XMMREG, 17),
    ("xmm18", rn_flags(18) | XMMREG, 18),
    ("xmm19", rn_flags(19) | XMMREG, 19),
    ("xmm2", rn_flags(2) | XMMREG, 2),
    ("xmm20", rn_flags(20) | XMMREG, 20),
    ("xmm21", rn_flags(21) | XMMREG, 21),
    ("xmm22", rn_flags(22) | XMMREG, 22),
    ("xmm23", rn_flags(23) | XMMREG, 23),
    ("xmm24", rn_flags(24) | XMMREG, 24),
    ("xmm25", rn_flags(25) | XMMREG, 25),
    ("xmm26", rn_flags(26) | XMMREG, 26),
    ("xmm27", rn_flags(27) | XMMREG, 27),
    ("xmm28", rn_flags(28) | XMMREG, 28),
    ("xmm29", rn_flags(29) | XMMREG, 29),
    ("xmm3", rn_flags(3) | XMMREG, 3),
    ("xmm30", rn_flags(30) | XMMREG, 30),
    ("xmm31", rn_flags(31) | XMMREG, 31),
    ("xmm4", rn_flags(4) | XMMREG, 4),
    ("xmm5", rn_flags(5) | XMMREG, 5),
    ("xmm6", rn_flags(6) | XMMREG, 6),
    ("xmm7", rn_flags(7) | XMMREG, 7),
    ("xmm8", rn_flags(8) | XMMREG, 8),
    ("xmm9", rn_flags(9) | XMMREG, 9),
    ("ymm0", rn_flags(0) | YMMREG, 0),
    ("ymm1", rn_flags(1) | YMMREG, 1),
    ("ymm10", rn_flags(10) | YMMREG, 10),
    ("ymm11", rn_flags(11) | YMMREG, 11),
    ("ymm12", rn_flags(12) | YMMREG, 12),
    ("ymm13", rn_flags(13) | YMMREG, 13),
    ("ymm14", rn_flags(14) | YMMREG, 14),
    ("ymm15", rn_flags(15) | YMMREG, 15),
    ("ymm16", rn_flags(16) | YMMREG, 16),
    ("ymm17", rn_flags(17) | YMMREG, 17),
    ("ymm18", rn_flags(18) | YMMREG, 18),
    ("ymm19", rn_flags(19) | YMMREG, 19),
    ("ymm2", rn_flags(2) | YMMREG, 2),
    ("ymm20", rn_flags(20) | YMMREG, 20),
    ("ymm21", rn_flags(21) | YMMREG, 21),
    ("ymm22", rn_flags(22) | YMMREG, 22),
    ("ymm23", rn_flags(23) | YMMREG, 23),
    ("ymm24", rn_flags(24) | YMMREG, 24),
    ("ymm25", rn_flags(25) | YMMREG, 25),
    ("ymm26", rn_flags(26) | YMMREG, 26),
    ("ymm27", rn_flags(27) | YMMREG, 27),
    ("ymm28", rn_flags(28) | YMMREG, 28),
    ("ymm29", rn_flags(29) | YMMREG, 29),
    ("ymm3", rn_flags(3) | YMMREG, 3),
    ("ymm30", rn_flags(30) | YMMREG, 30),
    ("ymm31", rn_flags(31) | YMMREG, 31),
    ("ymm4", rn_flags(4) | YMMREG, 4),
    ("ymm5", rn_flags(5) | YMMREG, 5),
    ("ymm6", rn_flags(6) | YMMREG, 6),
    ("ymm7", rn_flags(7) | YMMREG, 7),
    ("ymm8", rn_flags(8) | YMMREG, 8),
    ("ymm9", rn_flags(9) | YMMREG, 9),
    ("zmm0", rn_flags(0) | ZMMREG, 0),
    ("zmm1", rn_flags(1) | ZMMREG, 1),
    ("zmm10", rn_flags(10) | ZMMREG, 10),
    ("zmm11", rn_flags(11) | ZMMREG, 11),
    ("zmm12", rn_flags(12) | ZMMREG, 12),
    ("zmm13", rn_flags(13) | ZMMREG, 13),
    ("zmm14", rn_flags(14) | ZMMREG, 14),
    ("zmm15", rn_flags(15) | ZMMREG, 15),
    ("zmm16", rn_flags(16) | ZMMREG, 16),
    ("zmm17", rn_flags(17) | ZMMREG, 17),
    ("zmm18", rn_flags(18) | ZMMREG, 18),
    ("zmm19", rn_flags(19) | ZMMREG, 19),
    ("zmm2", rn_flags(2) | ZMMREG, 2),
    ("zmm20", rn_flags(20) | ZMMREG, 20),
    ("zmm21", rn_flags(21) | ZMMREG, 21),
    ("zmm22", rn_flags(22) | ZMMREG, 22),
    ("zmm23", rn_flags(23) | ZMMREG, 23),
    ("zmm24", rn_flags(24) | ZMMREG, 24),
    ("zmm25", rn_flags(25) | ZMMREG, 25),
    ("zmm26", rn_flags(26) | ZMMREG, 26),
    ("zmm27", rn_flags(27) | ZMMREG, 27),
    ("zmm28", rn_flags(28) | ZMMREG, 28),
    ("zmm29", rn_flags(29) | ZMMREG, 29),
    ("zmm3", rn_flags(3) | ZMMREG, 3),
    ("zmm30", rn_flags(30) | ZMMREG, 30),
    ("zmm31", rn_flags(31) | ZMMREG, 31),
    ("zmm4", rn_flags(4) | ZMMREG, 4),
    ("zmm5", rn_flags(5) | ZMMREG, 5),
    ("zmm6", rn_flags(6) | ZMMREG, 6),
    ("zmm7", rn_flags(7) | ZMMREG, 7),
    ("zmm8", rn_flags(8) | ZMMREG, 8),
    ("zmm9", rn_flags(9) | ZMMREG, 9),
];

pub(crate) const R_AH: i32 = 1;
pub(crate) const R_AL: i32 = 2;
pub(crate) const R_AX: i32 = 3;
pub(crate) const R_BH: i32 = 4;
pub(crate) const R_BL: i32 = 5;
pub(crate) const R_BND0: i32 = 6;
pub(crate) const R_BND1: i32 = 7;
pub(crate) const R_BND2: i32 = 8;
pub(crate) const R_BND3: i32 = 9;
pub(crate) const R_BP: i32 = 10;
pub(crate) const R_BPL: i32 = 11;
pub(crate) const R_BX: i32 = 12;
pub(crate) const R_CH: i32 = 13;
pub(crate) const R_CL: i32 = 14;
pub(crate) const R_CR0: i32 = 15;
pub(crate) const R_CR1: i32 = 16;
pub(crate) const R_CR10: i32 = 17;
pub(crate) const R_CR11: i32 = 18;
pub(crate) const R_CR12: i32 = 19;
pub(crate) const R_CR13: i32 = 20;
pub(crate) const R_CR14: i32 = 21;
pub(crate) const R_CR15: i32 = 22;
pub(crate) const R_CR16: i32 = 23;
pub(crate) const R_CR17: i32 = 24;
pub(crate) const R_CR18: i32 = 25;
pub(crate) const R_CR19: i32 = 26;
pub(crate) const R_CR2: i32 = 27;
pub(crate) const R_CR20: i32 = 28;
pub(crate) const R_CR21: i32 = 29;
pub(crate) const R_CR22: i32 = 30;
pub(crate) const R_CR23: i32 = 31;
pub(crate) const R_CR24: i32 = 32;
pub(crate) const R_CR25: i32 = 33;
pub(crate) const R_CR26: i32 = 34;
pub(crate) const R_CR27: i32 = 35;
pub(crate) const R_CR28: i32 = 36;
pub(crate) const R_CR29: i32 = 37;
pub(crate) const R_CR3: i32 = 38;
pub(crate) const R_CR30: i32 = 39;
pub(crate) const R_CR31: i32 = 40;
pub(crate) const R_CR4: i32 = 41;
pub(crate) const R_CR5: i32 = 42;
pub(crate) const R_CR6: i32 = 43;
pub(crate) const R_CR7: i32 = 44;
pub(crate) const R_CR8: i32 = 45;
pub(crate) const R_CR9: i32 = 46;
pub(crate) const R_CS: i32 = 47;
pub(crate) const R_CX: i32 = 48;
pub(crate) const R_DH: i32 = 49;
pub(crate) const R_DI: i32 = 50;
pub(crate) const R_DIL: i32 = 51;
pub(crate) const R_DL: i32 = 52;
pub(crate) const R_DR0: i32 = 53;
pub(crate) const R_DR1: i32 = 54;
pub(crate) const R_DR10: i32 = 55;
pub(crate) const R_DR11: i32 = 56;
pub(crate) const R_DR12: i32 = 57;
pub(crate) const R_DR13: i32 = 58;
pub(crate) const R_DR14: i32 = 59;
pub(crate) const R_DR15: i32 = 60;
pub(crate) const R_DR16: i32 = 61;
pub(crate) const R_DR17: i32 = 62;
pub(crate) const R_DR18: i32 = 63;
pub(crate) const R_DR19: i32 = 64;
pub(crate) const R_DR2: i32 = 65;
pub(crate) const R_DR20: i32 = 66;
pub(crate) const R_DR21: i32 = 67;
pub(crate) const R_DR22: i32 = 68;
pub(crate) const R_DR23: i32 = 69;
pub(crate) const R_DR24: i32 = 70;
pub(crate) const R_DR25: i32 = 71;
pub(crate) const R_DR26: i32 = 72;
pub(crate) const R_DR27: i32 = 73;
pub(crate) const R_DR28: i32 = 74;
pub(crate) const R_DR29: i32 = 75;
pub(crate) const R_DR3: i32 = 76;
pub(crate) const R_DR30: i32 = 77;
pub(crate) const R_DR31: i32 = 78;
pub(crate) const R_DR4: i32 = 79;
pub(crate) const R_DR5: i32 = 80;
pub(crate) const R_DR6: i32 = 81;
pub(crate) const R_DR7: i32 = 82;
pub(crate) const R_DR8: i32 = 83;
pub(crate) const R_DR9: i32 = 84;
pub(crate) const R_DS: i32 = 85;
pub(crate) const R_DX: i32 = 86;
pub(crate) const R_EAX: i32 = 87;
pub(crate) const R_EBP: i32 = 88;
pub(crate) const R_EBX: i32 = 89;
pub(crate) const R_ECX: i32 = 90;
pub(crate) const R_EDI: i32 = 91;
pub(crate) const R_EDX: i32 = 92;
pub(crate) const R_ES: i32 = 93;
pub(crate) const R_ESI: i32 = 94;
pub(crate) const R_ESP: i32 = 95;
pub(crate) const R_FS: i32 = 96;
pub(crate) const R_GS: i32 = 97;
pub(crate) const R_K0: i32 = 98;
pub(crate) const R_K1: i32 = 99;
pub(crate) const R_K2: i32 = 100;
pub(crate) const R_K3: i32 = 101;
pub(crate) const R_K4: i32 = 102;
pub(crate) const R_K5: i32 = 103;
pub(crate) const R_K6: i32 = 104;
pub(crate) const R_K7: i32 = 105;
pub(crate) const R_MM0: i32 = 106;
pub(crate) const R_MM1: i32 = 107;
pub(crate) const R_MM2: i32 = 108;
pub(crate) const R_MM3: i32 = 109;
pub(crate) const R_MM4: i32 = 110;
pub(crate) const R_MM5: i32 = 111;
pub(crate) const R_MM6: i32 = 112;
pub(crate) const R_MM7: i32 = 113;
pub(crate) const R_R10: i32 = 114;
pub(crate) const R_R10B: i32 = 115;
pub(crate) const R_R10D: i32 = 116;
pub(crate) const R_R10W: i32 = 117;
pub(crate) const R_R11: i32 = 118;
pub(crate) const R_R11B: i32 = 119;
pub(crate) const R_R11D: i32 = 120;
pub(crate) const R_R11W: i32 = 121;
pub(crate) const R_R12: i32 = 122;
pub(crate) const R_R12B: i32 = 123;
pub(crate) const R_R12D: i32 = 124;
pub(crate) const R_R12W: i32 = 125;
pub(crate) const R_R13: i32 = 126;
pub(crate) const R_R13B: i32 = 127;
pub(crate) const R_R13D: i32 = 128;
pub(crate) const R_R13W: i32 = 129;
pub(crate) const R_R14: i32 = 130;
pub(crate) const R_R14B: i32 = 131;
pub(crate) const R_R14D: i32 = 132;
pub(crate) const R_R14W: i32 = 133;
pub(crate) const R_R15: i32 = 134;
pub(crate) const R_R15B: i32 = 135;
pub(crate) const R_R15D: i32 = 136;
pub(crate) const R_R15W: i32 = 137;
pub(crate) const R_R16: i32 = 138;
pub(crate) const R_R16B: i32 = 139;
pub(crate) const R_R16D: i32 = 140;
pub(crate) const R_R16W: i32 = 141;
pub(crate) const R_R17: i32 = 142;
pub(crate) const R_R17B: i32 = 143;
pub(crate) const R_R17D: i32 = 144;
pub(crate) const R_R17W: i32 = 145;
pub(crate) const R_R18: i32 = 146;
pub(crate) const R_R18B: i32 = 147;
pub(crate) const R_R18D: i32 = 148;
pub(crate) const R_R18W: i32 = 149;
pub(crate) const R_R19: i32 = 150;
pub(crate) const R_R19B: i32 = 151;
pub(crate) const R_R19D: i32 = 152;
pub(crate) const R_R19W: i32 = 153;
pub(crate) const R_R20: i32 = 154;
pub(crate) const R_R20B: i32 = 155;
pub(crate) const R_R20D: i32 = 156;
pub(crate) const R_R20W: i32 = 157;
pub(crate) const R_R21: i32 = 158;
pub(crate) const R_R21B: i32 = 159;
pub(crate) const R_R21D: i32 = 160;
pub(crate) const R_R21W: i32 = 161;
pub(crate) const R_R22: i32 = 162;
pub(crate) const R_R22B: i32 = 163;
pub(crate) const R_R22D: i32 = 164;
pub(crate) const R_R22W: i32 = 165;
pub(crate) const R_R23: i32 = 166;
pub(crate) const R_R23B: i32 = 167;
pub(crate) const R_R23D: i32 = 168;
pub(crate) const R_R23W: i32 = 169;
pub(crate) const R_R24: i32 = 170;
pub(crate) const R_R24B: i32 = 171;
pub(crate) const R_R24D: i32 = 172;
pub(crate) const R_R24W: i32 = 173;
pub(crate) const R_R25: i32 = 174;
pub(crate) const R_R25B: i32 = 175;
pub(crate) const R_R25D: i32 = 176;
pub(crate) const R_R25W: i32 = 177;
pub(crate) const R_R26: i32 = 178;
pub(crate) const R_R26B: i32 = 179;
pub(crate) const R_R26D: i32 = 180;
pub(crate) const R_R26W: i32 = 181;
pub(crate) const R_R27: i32 = 182;
pub(crate) const R_R27B: i32 = 183;
pub(crate) const R_R27D: i32 = 184;
pub(crate) const R_R27W: i32 = 185;
pub(crate) const R_R28: i32 = 186;
pub(crate) const R_R28B: i32 = 187;
pub(crate) const R_R28D: i32 = 188;
pub(crate) const R_R28W: i32 = 189;
pub(crate) const R_R29: i32 = 190;
pub(crate) const R_R29B: i32 = 191;
pub(crate) const R_R29D: i32 = 192;
pub(crate) const R_R29W: i32 = 193;
pub(crate) const R_R30: i32 = 194;
pub(crate) const R_R30B: i32 = 195;
pub(crate) const R_R30D: i32 = 196;
pub(crate) const R_R30W: i32 = 197;
pub(crate) const R_R31: i32 = 198;
pub(crate) const R_R31B: i32 = 199;
pub(crate) const R_R31D: i32 = 200;
pub(crate) const R_R31W: i32 = 201;
pub(crate) const R_R8: i32 = 202;
pub(crate) const R_R8B: i32 = 203;
pub(crate) const R_R8D: i32 = 204;
pub(crate) const R_R8W: i32 = 205;
pub(crate) const R_R9: i32 = 206;
pub(crate) const R_R9B: i32 = 207;
pub(crate) const R_R9D: i32 = 208;
pub(crate) const R_R9W: i32 = 209;
pub(crate) const R_RAX: i32 = 210;
pub(crate) const R_RBP: i32 = 211;
pub(crate) const R_RBX: i32 = 212;
pub(crate) const R_RCX: i32 = 213;
pub(crate) const R_RDI: i32 = 214;
pub(crate) const R_RDX: i32 = 215;
pub(crate) const R_RSI: i32 = 216;
pub(crate) const R_RSP: i32 = 217;
pub(crate) const R_SEGR6: i32 = 218;
pub(crate) const R_SEGR7: i32 = 219;
pub(crate) const R_SI: i32 = 220;
pub(crate) const R_SIL: i32 = 221;
pub(crate) const R_SP: i32 = 222;
pub(crate) const R_SPL: i32 = 223;
pub(crate) const R_SS: i32 = 224;
pub(crate) const R_ST0: i32 = 225;
pub(crate) const R_ST1: i32 = 226;
pub(crate) const R_ST2: i32 = 227;
pub(crate) const R_ST3: i32 = 228;
pub(crate) const R_ST4: i32 = 229;
pub(crate) const R_ST5: i32 = 230;
pub(crate) const R_ST6: i32 = 231;
pub(crate) const R_ST7: i32 = 232;
pub(crate) const R_TMM0: i32 = 233;
pub(crate) const R_TMM1: i32 = 234;
pub(crate) const R_TMM2: i32 = 235;
pub(crate) const R_TMM3: i32 = 236;
pub(crate) const R_TMM4: i32 = 237;
pub(crate) const R_TMM5: i32 = 238;
pub(crate) const R_TMM6: i32 = 239;
pub(crate) const R_TMM7: i32 = 240;
pub(crate) const R_TR0: i32 = 241;
pub(crate) const R_TR1: i32 = 242;
pub(crate) const R_TR2: i32 = 243;
pub(crate) const R_TR3: i32 = 244;
pub(crate) const R_TR4: i32 = 245;
pub(crate) const R_TR5: i32 = 246;
pub(crate) const R_TR6: i32 = 247;
pub(crate) const R_TR7: i32 = 248;
pub(crate) const R_XMM0: i32 = 249;
pub(crate) const R_XMM1: i32 = 250;
pub(crate) const R_XMM10: i32 = 251;
pub(crate) const R_XMM11: i32 = 252;
pub(crate) const R_XMM12: i32 = 253;
pub(crate) const R_XMM13: i32 = 254;
pub(crate) const R_XMM14: i32 = 255;
pub(crate) const R_XMM15: i32 = 256;
pub(crate) const R_XMM16: i32 = 257;
pub(crate) const R_XMM17: i32 = 258;
pub(crate) const R_XMM18: i32 = 259;
pub(crate) const R_XMM19: i32 = 260;
pub(crate) const R_XMM2: i32 = 261;
pub(crate) const R_XMM20: i32 = 262;
pub(crate) const R_XMM21: i32 = 263;
pub(crate) const R_XMM22: i32 = 264;
pub(crate) const R_XMM23: i32 = 265;
pub(crate) const R_XMM24: i32 = 266;
pub(crate) const R_XMM25: i32 = 267;
pub(crate) const R_XMM26: i32 = 268;
pub(crate) const R_XMM27: i32 = 269;
pub(crate) const R_XMM28: i32 = 270;
pub(crate) const R_XMM29: i32 = 271;
pub(crate) const R_XMM3: i32 = 272;
pub(crate) const R_XMM30: i32 = 273;
pub(crate) const R_XMM31: i32 = 274;
pub(crate) const R_XMM4: i32 = 275;
pub(crate) const R_XMM5: i32 = 276;
pub(crate) const R_XMM6: i32 = 277;
pub(crate) const R_XMM7: i32 = 278;
pub(crate) const R_XMM8: i32 = 279;
pub(crate) const R_XMM9: i32 = 280;
pub(crate) const R_YMM0: i32 = 281;
pub(crate) const R_YMM1: i32 = 282;
pub(crate) const R_YMM10: i32 = 283;
pub(crate) const R_YMM11: i32 = 284;
pub(crate) const R_YMM12: i32 = 285;
pub(crate) const R_YMM13: i32 = 286;
pub(crate) const R_YMM14: i32 = 287;
pub(crate) const R_YMM15: i32 = 288;
pub(crate) const R_YMM16: i32 = 289;
pub(crate) const R_YMM17: i32 = 290;
pub(crate) const R_YMM18: i32 = 291;
pub(crate) const R_YMM19: i32 = 292;
pub(crate) const R_YMM2: i32 = 293;
pub(crate) const R_YMM20: i32 = 294;
pub(crate) const R_YMM21: i32 = 295;
pub(crate) const R_YMM22: i32 = 296;
pub(crate) const R_YMM23: i32 = 297;
pub(crate) const R_YMM24: i32 = 298;
pub(crate) const R_YMM25: i32 = 299;
pub(crate) const R_YMM26: i32 = 300;
pub(crate) const R_YMM27: i32 = 301;
pub(crate) const R_YMM28: i32 = 302;
pub(crate) const R_YMM29: i32 = 303;
pub(crate) const R_YMM3: i32 = 304;
pub(crate) const R_YMM30: i32 = 305;
pub(crate) const R_YMM31: i32 = 306;
pub(crate) const R_YMM4: i32 = 307;
pub(crate) const R_YMM5: i32 = 308;
pub(crate) const R_YMM6: i32 = 309;
pub(crate) const R_YMM7: i32 = 310;
pub(crate) const R_YMM8: i32 = 311;
pub(crate) const R_YMM9: i32 = 312;
pub(crate) const R_ZMM0: i32 = 313;
pub(crate) const R_ZMM1: i32 = 314;
pub(crate) const R_ZMM10: i32 = 315;
pub(crate) const R_ZMM11: i32 = 316;
pub(crate) const R_ZMM12: i32 = 317;
pub(crate) const R_ZMM13: i32 = 318;
pub(crate) const R_ZMM14: i32 = 319;
pub(crate) const R_ZMM15: i32 = 320;
pub(crate) const R_ZMM16: i32 = 321;
pub(crate) const R_ZMM17: i32 = 322;
pub(crate) const R_ZMM18: i32 = 323;
pub(crate) const R_ZMM19: i32 = 324;
pub(crate) const R_ZMM2: i32 = 325;
pub(crate) const R_ZMM20: i32 = 326;
pub(crate) const R_ZMM21: i32 = 327;
pub(crate) const R_ZMM22: i32 = 328;
pub(crate) const R_ZMM23: i32 = 329;
pub(crate) const R_ZMM24: i32 = 330;
pub(crate) const R_ZMM25: i32 = 331;
pub(crate) const R_ZMM26: i32 = 332;
pub(crate) const R_ZMM27: i32 = 333;
pub(crate) const R_ZMM28: i32 = 334;
pub(crate) const R_ZMM29: i32 = 335;
pub(crate) const R_ZMM3: i32 = 336;
pub(crate) const R_ZMM30: i32 = 337;
pub(crate) const R_ZMM31: i32 = 338;
pub(crate) const R_ZMM4: i32 = 339;
pub(crate) const R_ZMM5: i32 = 340;
pub(crate) const R_ZMM6: i32 = 341;
pub(crate) const R_ZMM7: i32 = 342;
pub(crate) const R_ZMM8: i32 = 343;
pub(crate) const R_ZMM9: i32 = 344;
pub(crate) const REG_ENUM_LIMIT: i32 = 345;
