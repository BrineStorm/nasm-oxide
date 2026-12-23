// Written by maint/gen_tables.py from the tables of NASM. Do not edit.

use crate::x86::tables::Opcode;

pub(crate) const I_DB: Opcode = Opcode(0);
pub(crate) const I_DW: Opcode = Opcode(1);
pub(crate) const I_DD: Opcode = Opcode(2);
pub(crate) const I_DQ: Opcode = Opcode(3);
pub(crate) const I_DT: Opcode = Opcode(4);
pub(crate) const I_DO: Opcode = Opcode(5);
pub(crate) const I_DY: Opcode = Opcode(6);
pub(crate) const I_DZ: Opcode = Opcode(7);
pub(crate) const I_RESB: Opcode = Opcode(8);
pub(crate) const I_RESW: Opcode = Opcode(9);
pub(crate) const I_RESD: Opcode = Opcode(10);
pub(crate) const I_RESQ: Opcode = Opcode(11);
pub(crate) const I_REST: Opcode = Opcode(12);
pub(crate) const I_RESO: Opcode = Opcode(13);
pub(crate) const I_RESY: Opcode = Opcode(14);
pub(crate) const I_RESZ: Opcode = Opcode(15);
pub(crate) const I_INCBIN: Opcode = Opcode(16);
pub(crate) const I_EQU: Opcode = Opcode(17);
pub(crate) const I_XCHG: Opcode = Opcode(113);
pub(crate) const I_JMP: Opcode = Opcode(116);
pub(crate) const I_CALL: Opcode = Opcode(171);
