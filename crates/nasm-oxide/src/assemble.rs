//! From parsed lines to bytes in the output.

use crate::bytes::bfmt;
use crate::error::{ERR_PASS2, Halt};
use crate::exprlib::{NO_SEG, SEG_ABS};
use crate::generated::iflags::{IF_NEVER, IF_NOP, IF_OBSOLETE};
use crate::generated::opcodes::{I_EQU, I_INCBIN};
use crate::generated::warnings::{
    WARN_NUMBER_OVERFLOW, WARN_OBSOLETE_NOP, WARN_OBSOLETE_REMOVED, WARN_OBSOLETE_VALID,
    WARN_RELOC_ABS_BYTE, WARN_RELOC_ABS_DWORD, WARN_RELOC_ABS_QWORD, WARN_RELOC_ABS_WORD,
    WARN_RELOC_REL_BYTE, WARN_RELOC_REL_DWORD, WARN_RELOC_REL_QWORD, WARN_RELOC_REL_WORD,
    WARN_ZEXT_RELOC,
};
use crate::insn::{ExtNum, ExtOp, ExtValue, Insn, element_bytes};
use crate::listing::ListType;
use crate::output::{Backend, typeinfo};
use crate::session::{Core, Location, Pass};
use crate::sign::Sign;
use crate::x86::opflags::{COLON, IMMEDIATE};
use crate::x86::tables::{I_NONE, Template};
use std::sync::Arc;

/// The memory for a relocation in a backend.
const RELOC_COST: u64 = 48;
/// The memory for a line in the debug information.
const LINE_COST: u64 = 32;

const ZERO_BUF_SIZE: usize = 65536;
static ZERO_BUFFER: [u8; ZERO_BUF_SIZE] = [0; ZERO_BUF_SIZE];

/// Any value that fits as signed or unsigned.
pub(crate) const OUT_WRAP: u32 = 0;
pub(crate) const OUT_SIGNED: u32 = 1;
pub(crate) const OUT_UNSIGNED: u32 = 2;
const OUT_SIGNMASK: u32 = 3;
pub(crate) const OUT_NOWARN: u32 = 4;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum OutKind {
    Raw,
    Zero,
    Reserve,
    Address,
    /// An address minus the place of the end of the instruction.
    Relative,
    Segment,
}

/// Data on the way to the output.
#[derive(Clone, Copy, Debug)]
pub(crate) struct OutData {
    pub(crate) loc: Location,
    pub(crate) kind: OutKind,
    pub(crate) flags: u32,
    /// The length of the instruction, and how much of it is out already.
    pub(crate) inslen: i32,
    pub(crate) insoffs: i32,
    pub(crate) bits: u8,
    pub(crate) size: u64,
    pub(crate) toffset: i64,
    pub(crate) tsegment: i32,
    pub(crate) twrt: i32,
    /// The place that relative addresses count from.
    pub(crate) relbase: i64,
    /// The name, the number of the template and the operands of the instruction.
    pub(crate) template: Option<(&'static [u8], usize, u8)>,
    /// The name of the value in warnings.
    pub(crate) what: Option<&'static str>,
}

/// What a format does with data.
#[derive(Clone, Copy, Debug)]
pub(crate) enum LegacyKind<'a> {
    Raw(&'a [u8]),
    Reserve,
    Address {
        signed: bool,
    },
    /// The distance from the address to the end of the instruction.
    Relative {
        distance: i64,
    },
}

/// Data in the form that formats take.
#[derive(Clone, Copy, Debug)]
pub(crate) struct Legacy<'a> {
    /// The segment to write to.
    pub(crate) segto: i32,
    pub(crate) kind: LegacyKind<'a>,
    pub(crate) size: u64,
    pub(crate) address: i64,
    pub(crate) segment: i32,
    pub(crate) wrt: i32,
}

impl Legacy<'_> {
    /// How much longer the data makes a section without contents. Signed addresses
    /// make it shorter.
    pub(crate) fn bss_size(&self) -> u64 {
        if matches!(self.kind, LegacyKind::Address { signed: true }) {
            self.size.wrapping_neg()
        } else {
            self.size
        }
    }
}

fn overflow_signed(value: i64, bytes: u64) -> bool {
    let shift = 64u32.saturating_sub((bytes as u32).wrapping_shl(3));
    bytes < 8 && value.wrapping_shl(shift).wrapping_shr(shift) != value
}

fn overflow_unsigned(value: i64, bytes: u64) -> bool {
    bytes < 8
        && value
            .unsigned()
            .wrapping_shr((bytes as u32).wrapping_shl(3))
            != 0
}

/// Whether a value fits neither as signed nor as unsigned.
pub(crate) fn overflow_general(value: i64, bytes: u64) -> bool {
    overflow_unsigned(value, bytes) && overflow_unsigned(value.wrapping_neg(), bytes)
}

fn size_name(size: u64) -> &'static str {
    match size {
        1 => "byte",
        2 => "word",
        4 => "dword",
        8 => "qword",
        10 => "tword",
        16 => "oword",
        32 => "yword",
        64 => "zword",
        _ => "???",
    }
}

/// How many zeros follow `len` bytes in elements of this size.
fn pad_bytes(len: usize, elem: i32) -> usize {
    let elem = usize::try_from(elem).unwrap_or(1);
    match len.checked_rem(elem) {
        None | Some(0) => 0,
        Some(partial) => elem.wrapping_sub(partial),
    }
}

/// The offset and the length that the parameters of `INCBIN` select in a file.
fn incbin_part(insn: &Insn, size: u64) -> (i64, i64) {
    let number = |index: usize| match insn.eops.get(index) {
        Some(ExtOp {
            value: ExtValue::Number(ExtNum { offset, .. }),
            ..
        }) => Some(*offset),
        _ => None,
    };
    let size = i64::try_from(size).unwrap_or(i64::MAX);
    let Some(base) = number(1) else {
        return (0, size);
    };
    if base >= size {
        return (base, 0);
    }
    let rest = size.wrapping_sub(base);
    (base, number(2).map_or(rest, |limit| rest.min(limit)))
}

/// The steps for a copy of the items of a data declaration.
fn eops_cost(eops: &[ExtOp]) -> usize {
    eops.iter().fold(0, |sum, eop| {
        let size = match &eop.value {
            ExtValue::Text(text) | ExtValue::Made(text) | ExtValue::Float(text) => text.len() >> 6,
            ExtValue::Group(group) => eops_cost(group),
            _ => 0,
        };
        sum.saturating_add(size).saturating_add(1)
    })
}

/// Whether the size of the data takes no warning about a number.
fn eops_fit(eops: &[ExtOp]) -> bool {
    eops.iter().all(|eop| match &eop.value {
        ExtValue::Group(group) => eops_fit(group),
        ExtValue::Number(number) => {
            !overflow_general(number.offset, u64::try_from(eop.elem).unwrap_or(0))
        }
        _ => true,
    })
}

fn incbin_name(insn: &Insn) -> Vec<u8> {
    match insn.eops.first() {
        Some(ExtOp {
            value: ExtValue::Text(name),
            ..
        }) => name.split(|&c| c == 0).next().unwrap_or_default().to_vec(),
        _ => Vec::new(),
    }
}

impl OutData {
    pub(crate) fn new(insn: &Insn) -> OutData {
        OutData {
            loc: insn.loc,
            kind: OutKind::Raw,
            flags: 0,
            inslen: 0,
            insoffs: 0,
            bits: insn.bits,
            size: 0,
            toffset: 0,
            tsegment: 0,
            twrt: 0,
            relbase: 0,
            template: None,
            what: None,
        }
    }

    fn advance(&mut self, size: u64) {
        self.loc.offset = self.loc.offset.wrapping_add(size.signed());
        self.insoffs = self.insoffs.wrapping_add(size as i32);
    }

    pub(crate) fn legacy<'a>(&self, bytes: &'a [u8]) -> Legacy<'a> {
        let (mut segment, mut wrt) = (self.tsegment, self.twrt);
        let signed = self.flags & OUT_SIGNED != 0;
        let kind = match self.kind {
            OutKind::Address => LegacyKind::Address { signed },
            OutKind::Segment => {
                if segment != NO_SEG && segment < SEG_ABS {
                    segment |= 1;
                }
                LegacyKind::Address { signed }
            }
            OutKind::Relative => LegacyKind::Relative {
                distance: self.relbase.wrapping_sub(self.loc.offset),
            },
            OutKind::Raw | OutKind::Zero | OutKind::Reserve => {
                (segment, wrt) = (NO_SEG, NO_SEG);
                if self.kind == OutKind::Reserve {
                    LegacyKind::Reserve
                } else {
                    LegacyKind::Raw(bytes)
                }
            }
        };
        Legacy {
            segto: self.loc.segment,
            kind,
            size: self.size,
            address: self.toffset,
            segment,
            wrt,
        }
    }
}

/// Reserves the space for all of `TIMES` at once.
fn merge_resb(insn: &mut Insn, size: i64) -> i64 {
    let elem = i64::from(element_bytes(insn.opcode));
    let mut op = insn.operand(0);
    if elem == 0 || size != elem.wrapping_mul(op.offset) {
        return size;
    }
    let times = i64::from(std::mem::replace(&mut insn.times, 1));
    op.offset = op.offset.wrapping_mul(times);
    insn.set_operand(0, op);
    size.wrapping_mul(times)
}

/// The type of the data for debug information.
fn eops_type(eops: &[ExtOp]) -> u32 {
    let mut kind = 0;
    for eop in eops {
        kind |= match &eop.value {
            ExtValue::Nothing => 0,
            ExtValue::Group(group) => eops_type(group),
            ExtValue::Float(_) if eop.elem == 4 => typeinfo::FLOAT,
            _ => match eop.elem {
                1 => typeinfo::BYTE,
                2 => typeinfo::WORD,
                4 => typeinfo::DWORD,
                8 => typeinfo::QWORD,
                10 => typeinfo::TBYTE,
                // 16 bytes count as a `yword` here, and 32 as a `zword`.
                16 => typeinfo::YWORD,
                32 => typeinfo::ZWORD,
                _ => 0,
            },
        };
    }
    kind
}

fn insn_type(insn: &Insn) -> u32 {
    let kind = match element_bytes(insn.opcode) {
        1 => typeinfo::BYTE,
        2 => typeinfo::WORD,
        4 => typeinfo::DWORD,
        8 => typeinfo::QWORD,
        10 => typeinfo::TBYTE,
        16 => typeinfo::OWORD,
        32 => typeinfo::YWORD,
        64 => typeinfo::ZWORD,
        _ => return typeinfo::LABEL,
    };
    (insn.operand(0).offset as u32).wrapping_shl(8) | kind
}

impl Core<'_> {
    pub(crate) fn warn_overflow(
        &mut self,
        size: u64,
        prefix: &str,
        suffix: &str,
    ) -> Result<(), Halt> {
        let before = if prefix.is_empty() { "" } else { " " };
        let after = if suffix.is_empty() { "" } else { " " };
        let name = size_name(size);
        let msg = bfmt!(prefix, before, name, after, suffix, " exceeds bounds");
        self.warn(WARN_NUMBER_OVERFLOW | ERR_PASS2, msg)
    }

    pub(crate) fn warn_overflow_out(&mut self, value: i64, data: &OutData) -> Result<(), Halt> {
        let size = data.size;
        let (prefix, wrong) = if data.flags & OUT_NOWARN != 0 {
            return Ok(());
        } else if data.flags & OUT_SIGNED != 0 {
            ("signed", overflow_signed(value, size))
        } else if data.flags & OUT_UNSIGNED != 0 {
            ("unsigned", overflow_unsigned(value, size))
        } else {
            ("", overflow_general(value, size))
        };
        if wrong {
            self.warn_overflow(size, prefix, data.what.unwrap_or(""))?;
        }
        Ok(())
    }

    /// Sends data to the listing and to the output. Raw data comes in `bytes`.
    pub(crate) fn out(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        bytes: &[u8],
    ) -> Result<(), Halt> {
        if data.size == 0 {
            return Ok(());
        }
        self.meter.step(1);
        self.check_budget()?;
        let real_size = data.size;
        let mut bytes = bytes;
        let value;
        // The most bytes that an address may have.
        let mut amax = u64::MAX;
        match data.kind {
            OutKind::Address | OutKind::Relative => {
                let relative = data.kind == OutKind::Relative;
                let (address, fixed) = if relative {
                    (data.toffset.wrapping_sub(data.relbase), data.loc.segment)
                } else {
                    (data.toffset, NO_SEG)
                };
                let known = data.tsegment == fixed && data.twrt == NO_SEG;
                if known && !self.cmd.ofmt.traces {
                    if data.size >= u64::from(data.bits >> 3) {
                        // Addresses wrap around in modes with few bits.
                        data.flags &= !OUT_SIGNMASK;
                    }
                    self.warn_overflow_out(address, data)?;
                    value = address.to_le_bytes();
                    let size = usize::try_from(data.size).unwrap_or(usize::MAX);
                    bytes = value.get(..size).unwrap_or(&value);
                    data.kind = OutKind::Raw;
                } else if !known {
                    self.meter.add(RELOC_COST);
                    amax = u64::from(self.cmd.ofmt.maxbits >> 3);
                    let class = match (data.size, relative) {
                        (1, false) => WARN_RELOC_ABS_BYTE,
                        (2, false) => WARN_RELOC_ABS_WORD,
                        (4, false) => WARN_RELOC_ABS_DWORD,
                        (_, false) => WARN_RELOC_ABS_QWORD,
                        (1, true) => WARN_RELOC_REL_BYTE,
                        (2, true) => WARN_RELOC_REL_WORD,
                        (4, true) => WARN_RELOC_REL_DWORD,
                        (_, true) => WARN_RELOC_REL_QWORD,
                    };
                    let kind = if relative { "relative" } else { "absolute" };
                    let bits = data.size.wrapping_shl(3);
                    let msg = bfmt!(bits, "-bit ", kind, " section-crossing relocation");
                    self.warn(class, msg)?;
                }
            }
            OutKind::Segment => {
                self.meter.add(RELOC_COST);
                amax = 2;
            }
            OutKind::Raw | OutKind::Zero | OutKind::Reserve => {}
        }

        if self.debug.on {
            let place = self.src.place();
            let segment = data.loc.segment;
            if let Some(file) = place.filename {
                if place != self.debug.place || segment != self.debug.segment {
                    self.meter.add(LINE_COST);
                    self.debug.place = place;
                    self.debug.segment = segment;
                    be.linenum(self, file, place.lineno, segment)?;
                }
            }
        }

        let mut zeropad = 0;
        if data.size > amax {
            let bits = data.size.wrapping_shl(3);
            if data.kind == OutKind::Relative || data.flags & OUT_SIGNED != 0 {
                let format = self.cmd.ofmt.shortname;
                self.nonfatal(bfmt!(
                    bits,
                    "-bit signed relocation unsupported by output format ",
                    format
                ))?;
            } else {
                let kind = if data.kind == OutKind::Segment {
                    "segment"
                } else {
                    "unsigned"
                };
                let kept = amax.wrapping_shl(3);
                self.warn(
                    WARN_ZEXT_RELOC,
                    bfmt!(
                        bits,
                        "-bit ",
                        kind,
                        " relocation zero-extended from ",
                        kept,
                        " bits"
                    ),
                )?;
            }
            zeropad = data.size.wrapping_sub(amax);
            data.size = amax;
        }
        if data.kind == OutKind::Zero {
            bytes = usize::try_from(data.size)
                .ok()
                .and_then(|size| ZERO_BUFFER.get(..size))
                .unwrap_or(&ZERO_BUFFER);
        }
        self.list.output(data, Some(bytes));

        if data.loc.segment != NO_SEG {
            if self.debug.trace {
                self.trace_macro_data(data.loc.segment, data.loc.offset, data.size);
            }
            const CHUNK: u64 = ZERO_BUF_SIZE as u64;
            let mut size = data.size;
            while data.kind == OutKind::Zero && size > CHUNK {
                data.size = CHUNK;
                self.meter.step(1);
                self.check_budget()?;
                be.output_data(self, data, &ZERO_BUFFER)?;
                size = size.wrapping_sub(CHUNK);
                data.advance(CHUNK);
            }
            data.size = size;
            if data.kind == OutKind::Zero {
                bytes = bytes.get(..size as usize).unwrap_or(bytes);
            }
            be.output_data(self, data, bytes)?;
        } else if data.kind != OutKind::Reserve {
            self.nonfatal("attempt to assemble code in [ABSOLUTE] space")?;
        }
        data.advance(data.size);

        if let Some(zeros) = ZERO_BUFFER.get(..zeropad as usize) {
            if zeropad != 0 {
                data.kind = OutKind::Zero;
                data.size = zeropad;
                self.list.output(data, Some(zeros));
                be.output_data(self, data, zeros)?;
                data.advance(zeropad);
            }
        }
        data.size = real_size;
        data.what = None;
        Ok(())
    }

    pub(crate) fn out_raw(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        bytes: &[u8],
    ) -> Result<(), Halt> {
        data.kind = OutKind::Raw;
        data.size = bytes.len() as u64;
        self.out(be, data, bytes)
    }

    pub(crate) fn out_reserve(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        size: u64,
    ) -> Result<(), Halt> {
        data.kind = OutKind::Reserve;
        data.size = size;
        self.out(be, data, &[])
    }

    fn out_eops(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        eops: &[ExtOp],
    ) -> Result<(), Halt> {
        for eop in eops {
            let elem = u64::try_from(eop.elem).unwrap_or(0);
            match &eop.value {
                ExtValue::Nothing => {}
                // Repeating nothing would only take time.
                ExtValue::Group(group) if group.is_empty() => {}
                ExtValue::Group(group) => {
                    for _ in 0..eop.dup {
                        self.meter.step(1);
                        self.check_budget()?;
                        self.out_eops(be, data, group)?;
                    }
                }
                ExtValue::Number(_) if elem > 8 => {
                    let bits = eop.elem.wrapping_shl(3);
                    self.nonfatal(bfmt!("integer supplied as ", bits, "-bit data"))?;
                }
                ExtValue::Number(number) => {
                    for _ in 0..eop.dup {
                        data.insoffs = 0;
                        data.inslen = eop.elem;
                        data.size = elem;
                        data.tsegment = number.segment;
                        data.toffset = number.offset;
                        data.twrt = number.wrt;
                        data.relbase = 0;
                        data.flags = OUT_WRAP;
                        data.kind = if number.segment != NO_SEG && number.segment & 1 != 0 {
                            data.flags = OUT_UNSIGNED;
                            OutKind::Segment
                        } else if number.relative {
                            OutKind::Relative
                        } else {
                            OutKind::Address
                        };
                        self.out(be, data, &[])?;
                    }
                }
                ExtValue::Text(text) | ExtValue::Made(text) | ExtValue::Float(text) => {
                    let pad = pad_bytes(text.len(), eop.elem);
                    let zeros = ZERO_BUFFER.get(..pad).unwrap_or_default();
                    if text.is_empty() {
                        continue;
                    }
                    for _ in 0..eop.dup {
                        data.insoffs = 0;
                        data.inslen = text.len().wrapping_add(pad) as i32;
                        self.out_raw(be, data, text)?;
                        self.out_raw(be, data, zeros)?;
                    }
                }
                ExtValue::Reserve => {
                    // The size has 32 bits here.
                    let size = eop.dup.wrapping_mul(elem) as i32;
                    data.insoffs = 0;
                    data.inslen = size;
                    self.out_reserve(be, data, i64::from(size).unsigned())?;
                }
            }
        }
        Ok(())
    }

    /// Reads a file, unless it is the same one as the last time.
    fn incbin_file(&mut self, name: &[u8], size: u64) -> Result<Option<Arc<[u8]>>, Halt> {
        if let Some((last, contents)) = &self.incbin {
            if last == name {
                return Ok(Some(contents.clone()));
            }
            self.meter.release(contents.len() as u64);
        }
        self.incbin = None;
        self.meter.step((size >> 6) as usize);
        self.meter.add(size);
        self.check_budget()?;
        let Ok(contents) = self.host.read(name) else {
            self.meter.release(size);
            return Ok(None);
        };
        self.incbin = Some((name.to_vec(), contents.clone()));
        Ok(Some(contents))
    }

    fn out_incbin(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &mut Insn,
    ) -> Result<(), Halt> {
        let times = std::mem::replace(&mut insn.times, 1);
        if times == 0 {
            return Ok(());
        }
        let name = incbin_name(insn);
        let Ok(total) = self.host.size(&name) else {
            return self.nonfatal(bfmt!("`incbin': unable to open file `", name, "'"));
        };
        let (base, len) = incbin_part(insn, total);
        self.list.set_offset(data.loc.offset.unsigned());
        if len == 0 {
            return Ok(());
        }
        let Ok(size) = usize::try_from(len) else {
            // No buffer can have this size.
            return Err(self.out_of_memory());
        };
        let Some(contents) = self.incbin_file(&name, total)? else {
            return self.nonfatal(bfmt!("`incbin': unable to open file `", name, "'"));
        };
        let part = usize::try_from(base).ok();
        let part = part.and_then(|base| contents.get(base..)?.get(..size));
        for number in 0..times {
            self.meter.step(1);
            self.check_budget()?;
            data.insoffs = 0;
            data.inslen = 0;
            self.list.uplevel(ListType::Incbin, len);
            if let Some(part) = part {
                self.out_raw(be, data, part)?;
            } else {
                self.nonfatal(bfmt!("`incbin': unable to seek on file `", name, "'"))?;
            }
            self.list.downlevel(ListType::Incbin);
            if part.is_none() {
                break;
            }
            if number == 0 && times > 1 {
                self.list.uplevel(ListType::Times, i64::from(times));
            }
        }
        if part.is_some() && times > 1 {
            self.list.downlevel(ListType::Times);
        }
        Ok(())
    }

    /// Warns about an instruction that the target processor does not have.
    fn warn_obsolete(&mut self, temp: &Template) -> Result<(), Halt> {
        let never = temp.flags.has(IF_NEVER);
        let (class, validity) = if !never && temp.flags.cpu_level() == self.cpu.cpu_level() {
            (WARN_OBSOLETE_VALID, "but valid on")
        } else if temp.flags.has(IF_NOP) {
            (WARN_OBSOLETE_NOP, "and is a noop on")
        } else if never {
            (WARN_OBSOLETE_REMOVED, "and invalid on")
        } else {
            (WARN_OBSOLETE_REMOVED, "and removed from")
        };
        let what = if never {
            "never implemented"
        } else {
            "obsolete"
        };
        let msg = format!("instruction {what} {validity} the target CPU");
        self.warn(class, msg)
    }

    /// Writes an instruction of the processor, a `RESB` or the prefixes of an `EQU`. Returns false when it has no bytes.
    fn out_insn(
        &mut self,
        be: &mut dyn Backend,
        data: &mut OutData,
        insn: &mut Insn,
    ) -> Result<bool, Halt> {
        self.insn_early_setup(insn)?;
        let found = self.find_match(insn)?;
        let Some(temp) = insn.itemp.take() else {
            self.no_match_error(found, insn)?;
            insn.times = 1;
            return Ok(true);
        };
        data.bits = insn.bits;
        if self.list.option(b'X') {
            let (name, line) = (insn.opcode.name(), temp.xda_line);
            let number = insn.itempindex;
            let from = format!(":{number} from insns.xda:{line}");
            let text = bfmt!(" ;;; used template ", name, from);
            self.list.line(ListType::Info, -1, &text);
        }
        if temp.flags.has(IF_OBSOLETE) {
            self.warn_obsolete(&temp)?;
        }
        let start = data.loc.offset;
        data.inslen = self.calcsize(insn, &temp)? as i32;
        if data.inslen <= 0 {
            return Ok(false);
        }
        data.inslen = merge_resb(insn, i64::from(data.inslen)) as i32;
        data.insoffs = 0;
        data.template = Some((insn.opcode.name(), insn.itempindex, temp.operands));
        self.gencode(be, data, insn, &temp)?;
        if data.insoffs != data.inslen {
            let (is, was) = (data.insoffs as u32, data.inslen as u32);
            let msg = "instruction length changed during code generation";
            self.nonfatal(format!("{msg} ({is} -> {was})"))?;
        }
        if data.loc.offset.wrapping_sub(start) != i64::from(data.inslen) {
            return Err(self.panic(
                "assertion data.loc.offset - start == data.inslen failed in assemble \
                 at asm/assemble.c:1088",
            ));
        }
        let range = start..data.loc.offset;
        be.insn(self, insn, &temp, data.loc.segment, range);
        Ok(true)
    }

    /// Writes an instruction in the last pass and returns its size.
    fn assemble(&mut self, be: &mut dyn Backend, insn: &mut Insn) -> Result<i64, Halt> {
        let start = insn.loc.offset;
        let mut data = OutData::new(insn);
        if insn.opcode == I_NONE {
            return Ok(0);
        } else if insn.opcode.is_db() {
            self.out_eops(be, &mut data, &insn.eops)?;
        } else if insn.opcode == I_INCBIN {
            self.out_incbin(be, &mut data, insn)?;
        } else if !self.out_insn(be, &mut data, insn)? {
            return Ok(0);
        }
        Ok(data.loc.offset.wrapping_sub(start))
    }

    fn define_equ(&mut self, be: &mut dyn Backend, insn: &Insn) -> Result<(), Halt> {
        let Some(label) = &insn.label else {
            return self.nonfatal("EQU not preceded by label");
        };
        let (first, second) = (insn.operand(0), insn.operand(1));
        let absolute = |op: &crate::insn::Operand| {
            op.kind & IMMEDIATE != 0 && op.segment == NO_SEG && op.wrt == NO_SEG
        };
        if insn.operands == 1 && first.kind & IMMEDIATE != 0 && first.wrt == NO_SEG {
            self.define_label(be, label, first.segment, first.offset, false)
        } else if insn.operands == 2
            && first.kind & COLON != 0
            && absolute(&first)
            && absolute(&second)
        {
            let segment = first.offset as i32 | SEG_ABS;
            self.define_label(be, label, segment, second.offset, false)
        } else {
            self.nonfatal("bad syntax for EQU")
        }
    }

    fn eops_size(&mut self, eops: &[ExtOp]) -> Result<i64, Halt> {
        let mut size = 0i64;
        for eop in eops {
            let one = match &eop.value {
                ExtValue::Nothing => 0,
                ExtValue::Group(group) => self.eops_size(group)?,
                ExtValue::Text(text) | ExtValue::Made(text) | ExtValue::Float(text) => {
                    text.len().wrapping_add(pad_bytes(text.len(), eop.elem)) as i64
                }
                ExtValue::Number(number) => {
                    let elem = u64::try_from(eop.elem).unwrap_or(0);
                    if overflow_general(number.offset, elem) {
                        self.warn_overflow(elem, "", "")?;
                    }
                    i64::from(eop.elem)
                }
                ExtValue::Reserve => i64::from(eop.elem),
            };
            size = size.wrapping_add(eop.dup.signed().wrapping_mul(one));
        }
        Ok(size)
    }

    /// The size of an instruction before the last pass, negative for a wrong instruction.
    fn insn_size(&mut self, be: &mut dyn Backend, insn: &mut Insn) -> Result<i64, Halt> {
        if insn.opcode == I_NONE {
            Ok(0)
        } else if insn.opcode == I_EQU {
            self.define_equ(be, insn)?;
            Ok(0)
        } else if insn.opcode.is_db() {
            let size = self.eops_size(&insn.eops)?;
            if self.debug.on {
                let count = u32::from(insn.operands as u8).wrapping_shl(8);
                be.debug_typevalue(self, count | eops_type(&insn.eops));
            }
            Ok(size)
        } else if insn.opcode == I_INCBIN {
            let name = incbin_name(insn);
            let Ok(size) = self.host.size(&name) else {
                let msg = bfmt!("`incbin': unable to get length of file `", name, "'");
                self.nonfatal(msg)?;
                return Ok(0);
            };
            let (_, len) = incbin_part(insn, size);
            let times = std::mem::replace(&mut insn.times, 1);
            Ok(len.wrapping_mul(i64::from(times)))
        } else {
            self.insn_early_setup(insn)?;
            let found = self.find_match(insn)?;
            let Some(temp) = insn.itemp.take() else {
                self.no_match_error(found, insn)?;
                return Ok(-1);
            };
            let size = self.calcsize(insn, &temp)?;
            if self.debug.on {
                be.debug_typevalue(self, insn_type(insn));
            }
            Ok(merge_resb(insn, size))
        }
    }

    fn list_nonfinal_pass(&mut self, start: i64) {
        if !self.list.option(b'p') {
            return;
        }
        let mut data = OutData::new(&Insn::new(self.location, 0, 0));
        data.size = self.location.offset.wrapping_sub(start).unsigned();
        data.loc.offset = start;
        self.list.output(&data, None);
    }

    fn negative_size(&mut self, place: &str) -> Halt {
        self.panic(format!("assertion l >= 0 failed in {place}"))
    }

    fn process_times(&mut self, be: &mut dyn Backend, insn: &Insn) -> Result<(), Halt> {
        let start = self.location.offset;
        let last = self.pass == Pass::Final;
        let mut times = insn.times;
        let mut first = true;
        // Every repetition copies the instruction.
        let steps = eops_cost(&insn.eops).saturating_add(1);
        // Before the last pass, data has the same size each time.
        if !last && times > 0 && insn.opcode.is_db() && !self.debug.on && eops_fit(&insn.eops) {
            let count = usize::try_from(times).unwrap_or(usize::MAX);
            self.meter.step(steps.saturating_mul(count));
            self.check_budget()?;
            let size = self.eops_size(&insn.eops)?;
            if size >= 0 {
                self.increment_offset(size.wrapping_mul(i64::from(times)));
            }
            times = 0;
        }
        while times > 0 {
            self.meter.step(steps);
            self.check_budget()?;
            let mut copy = insn.clone();
            copy.loc = self.location;
            copy.times = times;
            let size = if last {
                self.assemble(be, &mut copy)?
            } else {
                self.insn_size(be, &mut copy)?
            };
            if size < 0 {
                if last {
                    return Err(self.negative_size(if first {
                        "process_times_insn at asm/assemble.c:4132"
                    } else {
                        "process_times_insn at asm/assemble.c:4146"
                    }));
                }
                break;
            }
            self.increment_offset(size);
            times = copy.times.wrapping_sub(1);
            if last && first && times > 0 {
                self.list.uplevel(ListType::Times, i64::from(copy.times));
                first = false;
            }
            if insn.opcode == I_NONE {
                // There is nothing to repeat.
                break;
            }
        }
        if !first {
            self.list.downlevel(ListType::Times);
        }
        if !last {
            self.list_nonfinal_pass(start);
        }
        Ok(())
    }

    pub(crate) fn process_insn(
        &mut self,
        be: &mut dyn Backend,
        mut insn: Insn,
    ) -> Result<(), Halt> {
        match insn.times {
            1 => {
                insn.loc = self.location;
                let start = insn.loc.offset;
                if self.pass == Pass::Final {
                    let size = self.assemble(be, &mut insn)?;
                    if size < 0 {
                        return Err(self.negative_size("process_one_insn at asm/assemble.c:4087"));
                    }
                    self.increment_offset(size);
                } else {
                    let size = self.insn_size(be, &mut insn)?;
                    if size >= 0 {
                        // The listing comes before the offset moves on, so the size is zero.
                        self.list_nonfinal_pass(start);
                        self.increment_offset(size);
                    }
                }
                Ok(())
            }
            0 => Ok(()),
            times if times > 0 => self.process_times(be, &insn),
            times => self.nonfatalf(ERR_PASS2, bfmt!("TIMES value ", times, " is negative")),
        }
    }
}
