//! Types of data for debug information. The count of elements is above the lowest eight bits.

pub(crate) const LABEL: u32 = 0x08;
pub(crate) const BYTE: u32 = 0x10;
pub(crate) const WORD: u32 = 0x18;
pub(crate) const DWORD: u32 = 0x20;
pub(crate) const FLOAT: u32 = 0x28;
pub(crate) const QWORD: u32 = 0x30;
pub(crate) const TBYTE: u32 = 0x38;
pub(crate) const OWORD: u32 = 0x40;
pub(crate) const YWORD: u32 = 0x48;
pub(crate) const ZWORD: u32 = 0x50;

pub(crate) fn kind(info: u32) -> u32 {
    info & 0xf8
}
