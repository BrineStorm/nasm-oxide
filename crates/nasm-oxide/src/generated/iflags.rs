// Written by maint/gen_tables.py from the tables of NASM. Do not edit.

/// Size match operand 0
pub(crate) const IF_SM0: u32 = 0;
/// Size match operand 1
pub(crate) const IF_SM1: u32 = 1;
/// Size match operand 2
pub(crate) const IF_SM2: u32 = 2;
/// Size match operand 3
pub(crate) const IF_SM3: u32 = 3;
/// Size match operand 4
pub(crate) const IF_SM4: u32 = 4;
/// SB, SW, SD applies to operand 0
pub(crate) const IF_AR0: u32 = 5;
/// SB, SW, SD applies to operand 1
pub(crate) const IF_AR1: u32 = 6;
/// SB, SW, SD applies to operand 2
pub(crate) const IF_AR2: u32 = 7;
/// SB, SW, SD applies to operand 3
pub(crate) const IF_AR3: u32 = 8;
/// SB, SW, SD applies to operand 4
pub(crate) const IF_AR4: u32 = 9;
/// Unsized operands can't be non-byte
pub(crate) const IF_SB: u32 = 10;
/// Unsized operands can't be non-word
pub(crate) const IF_SW: u32 = 11;
/// Unsized operands can't be non-dword
pub(crate) const IF_SD: u32 = 12;
/// Unsized operands can't be non-qword
pub(crate) const IF_SQ: u32 = 13;
/// Unsized operands can't be non-tword
pub(crate) const IF_ST: u32 = 14;
/// Unsized operands can't be non-oword
pub(crate) const IF_SO: u32 = 15;
/// Unsized operands can't be non-yword
pub(crate) const IF_SY: u32 = 16;
/// Unsized operands can't be non-zword
pub(crate) const IF_SZ: u32 = 17;
/// Operand size defaults to 64 in 64-bit mode
pub(crate) const IF_NWSIZE: u32 = 18;
/// Unsized operands must match the operand size
pub(crate) const IF_OSIZE: u32 = 19;
/// Unsized operands must match the address size
pub(crate) const IF_ASIZE: u32 = 20;
/// Ignore operand size even if explicit
pub(crate) const IF_ANYSIZE: u32 = 21;
/// Unsized operands not allowed
pub(crate) const IF_SX: u32 = 22;
/// Strict sdword64 matching
pub(crate) const IF_SDWORD: u32 = 23;
/// Pseudo-instruction (directive)
pub(crate) const IF_PSEUDO: u32 = 24;
/// Relaxable jump instruction
pub(crate) const IF_JMP_RELAX: u32 = 25;
/// Hintable jump instruction
pub(crate) const IF_JCC_HINT: u32 = 26;
/// Optimizing assembly only
pub(crate) const IF_OPT: u32 = 27;
/// Only if EVEX instructions are disabled
pub(crate) const IF_LATEVEX: u32 = 28;
/// Instruction does not support REX encoding
pub(crate) const IF_NOREX: u32 = 29;
/// Instruction does not support APX registers or REX2
pub(crate) const IF_NOAPX: u32 = 30;
/// Instruction supports the {nf} prefix
pub(crate) const IF_NF: u32 = 31;
/// Instruction requires the {nf} prefix
pub(crate) const IF_NF_R: u32 = 32;
/// Instruction doesn't allow the {nf} prefix
pub(crate) const IF_NF_N: u32 = 33;
/// EVEX.NF set with {nf} prefix
pub(crate) const IF_NF_E: u32 = 34;
/// Instruction supports the {zu} prefix
pub(crate) const IF_ZU: u32 = 35;
/// Instruction requires the {zu} prefix
pub(crate) const IF_ZU_R: u32 = 36;
/// EVEX.ND set with {zu} prefix
pub(crate) const IF_ZU_E: u32 = 37;
/// Ignore VEX/EVEX L field
pub(crate) const IF_LIG: u32 = 38;
/// Ignore VEX/EVEX W field
pub(crate) const IF_WIG: u32 = 39;
/// VEX/EVEX W is REX.W
pub(crate) const IF_WW: u32 = 40;
/// SIB encoding required
pub(crate) const IF_SIB: u32 = 41;
/// Lockable if operand 0 is memory
pub(crate) const IF_LOCK: u32 = 42;
/// Lockable if operand 1 is memory
pub(crate) const IF_LOCK1: u32 = 43;
/// Not available in long mode
pub(crate) const IF_NOLONG: u32 = 44;
/// Long mode
pub(crate) const IF_LONG: u32 = 45;
/// HLE prefixes forbidden
pub(crate) const IF_NOHLE: u32 = 46;
/// split base/index EA
pub(crate) const IF_MIB: u32 = 47;
/// BND (0xF2) prefix available
pub(crate) const IF_BND: u32 = 48;
/// REX2 encoding required
pub(crate) const IF_REX2: u32 = 49;
/// HLE prefixed
pub(crate) const IF_HLE: u32 = 50;
/// Instruction modifies the flags
pub(crate) const IF_FL: u32 = 51;
/// M operand is a vector
pub(crate) const IF_MOPVEC: u32 = 52;
/// EVEX[27:24] is special condition code
pub(crate) const IF_SCC: u32 = 53;
/// Preferred disassembly pattern
pub(crate) const IF_BESTDIS: u32 = 54;
/// Destination flag values
pub(crate) const IF_DFV: u32 = 55;
/// VEX or XOP encoded instruction
pub(crate) const IF_VEX: u32 = 64;
/// EVEX encoded instruction
pub(crate) const IF_EVEX: u32 = 65;
/// Privileged instruction
pub(crate) const IF_PRIV: u32 = 66;
/// Only valid in SMM
pub(crate) const IF_SMM: u32 = 67;
/// Protected mode only
pub(crate) const IF_PROT: u32 = 68;
/// Undocumented
pub(crate) const IF_UNDOC: u32 = 69;
/// FPU
pub(crate) const IF_FPU: u32 = 70;
/// MMX
pub(crate) const IF_MMX: u32 = 71;
/// 3DNow!
pub(crate) const IF_3DNOW: u32 = 72;
/// SSE (KNI, MMX2)
pub(crate) const IF_SSE: u32 = 73;
/// SSE2
pub(crate) const IF_SSE2: u32 = 74;
/// SSE3 (PNI)
pub(crate) const IF_SSE3: u32 = 75;
/// VMX
pub(crate) const IF_VMX: u32 = 76;
/// SSSE3
pub(crate) const IF_SSSE3: u32 = 77;
/// AMD SSE4a
pub(crate) const IF_SSE4A: u32 = 78;
/// SSE4.1
pub(crate) const IF_SSE41: u32 = 79;
/// SSE4.2
pub(crate) const IF_SSE42: u32 = 80;
/// SSE5
pub(crate) const IF_SSE5: u32 = 81;
/// AVX  (256-bit floating point)
pub(crate) const IF_AVX: u32 = 82;
/// AVX2 (256-bit integer)
pub(crate) const IF_AVX2: u32 = 83;
/// Fused multiply-add
pub(crate) const IF_FMA: u32 = 84;
/// Bit manipulation instructions 1
pub(crate) const IF_BMI1: u32 = 85;
/// Bit manipulation instructions 2
pub(crate) const IF_BMI2: u32 = 86;
pub(crate) const IF_TBM: u32 = 87;
pub(crate) const IF_RTM: u32 = 88;
/// AVX-512
pub(crate) const IF_AVX512: u32 = 89;
/// AVX-512F (base architecture)
pub(crate) const IF_AVX512F: u32 = 90;
/// AVX-512 Conflict Detection
pub(crate) const IF_AVX512CD: u32 = 91;
/// AVX-512 Exponential and Reciprocal
pub(crate) const IF_AVX512ER: u32 = 92;
/// AVX-512 Prefetch
pub(crate) const IF_AVX512PF: u32 = 93;
/// MPX
pub(crate) const IF_MPX: u32 = 94;
/// SHA
pub(crate) const IF_SHA: u32 = 95;
/// AVX-512 Vector Length Orthogonality
pub(crate) const IF_AVX512VL: u32 = 96;
/// AVX-512 Dword and Qword
pub(crate) const IF_AVX512DQ: u32 = 97;
/// AVX-512 Byte and Word
pub(crate) const IF_AVX512BW: u32 = 98;
/// AVX-512 IFMA instructions
pub(crate) const IF_AVX512IFMA: u32 = 99;
/// AVX-512 VBMI instructions
pub(crate) const IF_AVX512VBMI: u32 = 100;
/// AES instructions
pub(crate) const IF_AES: u32 = 101;
/// AES AVX instructions
pub(crate) const IF_VAES: u32 = 102;
/// AVX Carryless Multiplication
pub(crate) const IF_VPCLMULQDQ: u32 = 103;
/// Galois Field instructions
pub(crate) const IF_GFNI: u32 = 104;
/// AVX-512 VBMI2 instructions
pub(crate) const IF_AVX512VBMI2: u32 = 105;
/// AVX-512 VNNI instructions
pub(crate) const IF_AVX512VNNI: u32 = 106;
/// AVX-512 Bit Algorithm instructions
pub(crate) const IF_AVX512BITALG: u32 = 107;
/// AVX-512 VPOPCNTD/VPOPCNTQ
pub(crate) const IF_AVX512VPOPCNTDQ: u32 = 108;
/// AVX-512 4-iteration multiply-add
pub(crate) const IF_AVX5124FMAPS: u32 = 109;
/// AVX-512 4-iteration dot product
pub(crate) const IF_AVX5124VNNIW: u32 = 110;
/// AVX-512 FP16 instructions
pub(crate) const IF_AVX512FP16: u32 = 111;
/// AVX-512 BMM instructions
pub(crate) const IF_AVX512BMM: u32 = 112;
/// F16C instructions
pub(crate) const IF_F16C: u32 = 113;
/// Intel Software Guard Extensions (SGX)
pub(crate) const IF_SGX: u32 = 114;
/// Intel Control-Flow Enforcement Technology (CET)
pub(crate) const IF_CET: u32 = 115;
/// Enqueue command instructions
pub(crate) const IF_ENQCMD: u32 = 116;
/// TSX suspend load address tracking
pub(crate) const IF_TSXLDTRK: u32 = 117;
/// AVX-512 bfloat16
pub(crate) const IF_AVX512BF16: u32 = 118;
/// AVX-512 VP2INTERSECT instructions
pub(crate) const IF_AVX512VP2INTERSECT: u32 = 119;
/// AMX tile configuration instructions
pub(crate) const IF_AMXTILE: u32 = 120;
/// AMX bfloat16 multiplication
pub(crate) const IF_AMXBF16: u32 = 121;
/// AMX FP16 multiplication
pub(crate) const IF_AMXFP16: u32 = 122;
/// AMX FP8 instructions
pub(crate) const IF_AMXFP8: u32 = 123;
/// AMX TF32 multiplication
pub(crate) const IF_AMXTF32: u32 = 124;
/// AMX 8-bit integer multiplication
pub(crate) const IF_AMXINT8: u32 = 125;
/// AMX float16 complex multiplication
pub(crate) const IF_AMXCOMPLEX: u32 = 126;
/// EVEX zmm<-tmm conversion instructions
pub(crate) const IF_AMXAVX512: u32 = 127;
/// AMX loads with MOVRS hint
pub(crate) const IF_AMXMOVRS: u32 = 128;
/// AMX transpose instructions
pub(crate) const IF_AMXTRANSPOSE: u32 = 129;
/// Flexible Return and Exception Delivery (FRED)
pub(crate) const IF_FRED: u32 = 130;
/// Remote atomic operations (RAO-INT)
pub(crate) const IF_RAOINT: u32 = 131;
/// User interrupts
pub(crate) const IF_UINTR: u32 = 132;
/// CMPccXADD instructions
pub(crate) const IF_CMPCCXADD: u32 = 133;
/// PREFETCHI0 and PREFETCHI1
pub(crate) const IF_PREFETCHI: u32 = 134;
/// RDMSRLIST and WRMSRLIST
pub(crate) const IF_MSRLIST: u32 = 135;
/// AVX exceptionless floating-point conversions
pub(crate) const IF_AVXNECONVERT: u32 = 136;
/// AVX Vector Neural Network instructions
pub(crate) const IF_AVXVNNI: u32 = 137;
/// AVX Vector Neural Network 8-bit integer instructions
pub(crate) const IF_AVXVNNIINT8: u32 = 138;
/// AVX Vector Neural Network 16-bit integer instructions
pub(crate) const IF_AVXVNNIINT16: u32 = 139;
/// AVX integer multiply and add
pub(crate) const IF_AVXIFMA: u32 = 140;
/// History reset
pub(crate) const IF_HRESET: u32 = 141;
/// Supervisor Mode Access Prevention (SMAP)
pub(crate) const IF_SMAP: u32 = 142;
/// SHA512 instructions
pub(crate) const IF_SHA512: u32 = 143;
/// SM3 hash instructions
pub(crate) const IF_HSM3: u32 = 144;
/// SM4 hash instructions
pub(crate) const IF_HSM4: u32 = 145;
/// Advanced Performance Extensions (APX)
pub(crate) const IF_APX: u32 = 146;
/// AVX 10.1 instructions
pub(crate) const IF_AVX10_1: u32 = 147;
/// AVX 10.2 instructions
pub(crate) const IF_AVX10_2: u32 = 148;
/// AVX Vector Neural Network integer instructions
pub(crate) const IF_AVX10_VNNIINT: u32 = 149;
/// ADCX and ADOX instructions
pub(crate) const IF_ADX: u32 = 150;
/// Protection key for user mode
pub(crate) const IF_PKU: u32 = 151;
/// MONITOR and MWAIT
pub(crate) const IF_MONITOR: u32 = 152;
/// MONITORX and MWAITX
pub(crate) const IF_MONITORX: u32 = 153;
/// User wait instruction package
pub(crate) const IF_WAITPKG: u32 = 154;
/// Immediate RDMSR/WRMSRNS instructions
pub(crate) const IF_MSR_IMM: u32 = 155;
/// AES key locker
pub(crate) const IF_AESKLE: u32 = 156;
/// AES wide key locker
pub(crate) const IF_AESKLEWIDE_KL: u32 = 157;
/// INVPCID instruction
pub(crate) const IF_INVPCID: u32 = 158;
/// PREFETCHWT1 instruction
pub(crate) const IF_PREFETCHWT1: u32 = 159;
/// PBNDKB instruction
pub(crate) const IF_PBNDKB: u32 = 160;
/// PCONFIG instruction
pub(crate) const IF_PCONFIG: u32 = 161;
/// WBNOINVD instruction
pub(crate) const IF_WBNOINVD: u32 = 162;
/// SERIALIZE instruction
pub(crate) const IF_SERIALIZE: u32 = 163;
/// LKGS instruction
pub(crate) const IF_LKGS: u32 = 164;
/// WRMSRNS instruction
pub(crate) const IF_WRMSRNS: u32 = 165;
/// CLFLUSHOPT instruction
pub(crate) const IF_CLFLUSHOPT: u32 = 166;
/// CLWB instruction
pub(crate) const IF_CLWB: u32 = 167;
/// RDRAND instruction
pub(crate) const IF_RDRAND: u32 = 168;
/// RDSEED instruction
pub(crate) const IF_RDSEED: u32 = 169;
/// RDPID instruction
pub(crate) const IF_RDPID: u32 = 170;
/// LZCNT instruction
pub(crate) const IF_LZCNT: u32 = 171;
/// PTWRITE instruction
pub(crate) const IF_PTWRITE: u32 = 172;
/// CLDEMOTE instruction
pub(crate) const IF_CLDEMOTE: u32 = 173;
/// MOVDIRI instruction
pub(crate) const IF_MOVDIRI: u32 = 174;
/// MOVDIR64B instruction
pub(crate) const IF_MOVDIR64B: u32 = 175;
/// CLZERO instruction
pub(crate) const IF_CLZERO: u32 = 176;
/// MOVBE instruction
pub(crate) const IF_MOVBE: u32 = 177;
/// MOVRS instruction
pub(crate) const IF_MOVRS: u32 = 178;
/// Instruction removed from architecture
pub(crate) const IF_OBSOLETE: u32 = 179;
/// Instruction never implemented
pub(crate) const IF_NEVER: u32 = 180;
/// Instruction is always a (nonintentional) NOP
pub(crate) const IF_NOP: u32 = 181;
/// 8086
pub(crate) const IF_8086: u32 = 192;
/// 186+
pub(crate) const IF_186: u32 = 193;
/// 286+
pub(crate) const IF_286: u32 = 194;
/// 386+
pub(crate) const IF_386: u32 = 195;
/// 486+
pub(crate) const IF_486: u32 = 196;
/// Pentium
pub(crate) const IF_PENT: u32 = 197;
/// P6
pub(crate) const IF_P6: u32 = 198;
/// Katmai
pub(crate) const IF_KATMAI: u32 = 199;
/// Willamette
pub(crate) const IF_WILLAMETTE: u32 = 200;
/// Prescott
pub(crate) const IF_PRESCOTT: u32 = 201;
/// IA64 (in x86 mode)
pub(crate) const IF_IA64: u32 = 202;
/// x86-64 (long or legacy mode)
pub(crate) const IF_X86_64: u32 = 203;
/// Nehalem
pub(crate) const IF_NEHALEM: u32 = 204;
/// Westmere
pub(crate) const IF_WESTMERE: u32 = 205;
/// Sandy Bridge
pub(crate) const IF_SANDYBRIDGE: u32 = 206;
/// Ivy Bridge or newer
pub(crate) const IF_FUTURE: u32 = 207;
/// Default CPU level
pub(crate) const IF_DEFAULT: u32 = 208;
/// Allow any known instruction
pub(crate) const IF_ANY: u32 = 209;
/// Cyrix-specific
pub(crate) const IF_CYRIX: u32 = 210;
/// AMD-specific
pub(crate) const IF_AMD: u32 = 211;
pub(crate) const IF_IGEN_FIRST: usize = 0;
pub(crate) const IF_IGEN_COUNT: usize = 56;
pub(crate) const IF_IGEN_FIELD: usize = 0;
pub(crate) const IF_IGEN_NFIELDS: usize = 2;
pub(crate) const IF_FEATURE_FIRST: usize = 64;
pub(crate) const IF_FEATURE_COUNT: usize = 118;
pub(crate) const IF_FEATURE_FIELD: usize = 2;
pub(crate) const IF_FEATURE_NFIELDS: usize = 4;
pub(crate) const IF_CPU_FIRST: usize = 192;
pub(crate) const IF_CPU_COUNT: usize = 20;
pub(crate) const IF_CPU_FIELD: usize = 6;
pub(crate) const IF_CPU_NFIELDS: usize = 1;
pub(crate) const IF_FIELD_COUNT: usize = 7;
