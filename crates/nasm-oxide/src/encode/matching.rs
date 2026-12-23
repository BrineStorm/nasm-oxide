//! Chooses the template of an instruction.

use super::{prefix_name, sext};
use crate::cmdline::{OPTIM_NO_JCC_RELAX, OPTIM_NO_JMP_RELAX, OPTIM_STRICT_INSTR};
use crate::error::{ERR_HOLD, Halt};
use crate::eval::OPFLAG_UNKNOWN;
use crate::generated::iflags::*;
use crate::insn::Insn;
use crate::session::Core;
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{MAX_OPERANDS, Template, register_flags};

/// How well a template fits. The later variants fit better.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum Match {
    InvalidOp,
    OpSizeInvalid,
    OpSizeMissing,
    OpSizeMismatch,
    MaskNotHere,
    BroadcastNotHere,
    BroadcastNumber,
    DecoratorNotHere,
    BadZu,
    MemoryZu,
    BadNf,
    NeedsNf,
    BadCpu,
    BadMode,
    BadHle,
    Encoding,
    BadBnd,
    BadRepne,
    RegsetSize,
    Regset,
    WrongImmediate,
    Good,
}

/// The words about jumps are more like types than sizes.
const JUMP_SIZES: u64 = NEAR | FAR | SHORT | ABS;
const DATA_SIZES: u64 = SIZE_MASK & !JUMP_SIZES;

/// Turns 8 to 64 bits into the flag of an operand.
fn mode_to_op(bits: u8) -> u64 {
    u64::from(bits) << (SIZE_SHIFT - 3)
}

/// How many elements of this size an operand with broadcasting has.
fn broadcast_number(opflags: u64, element: u64) -> u32 {
    const QWORD: u32 = (BITS64 >> SIZE_SHIFT) as u32;
    let size = ((opflags & SIZE_MASK) >> SIZE_SHIFT) as u32;
    let elements = BITS64.checked_div(element).unwrap_or(0) as u32;
    // The flag of 80 bits is between those of 64 and 128 bits.
    let number = (size / QWORD).wrapping_mul(elements) >> u32::from(size > QWORD);
    number & 0xff
}

/// The operands of an instruction and a template side by side.
struct Fit<'a> {
    insn: &'a Insn,
    temp: &'a Template,
    count: usize,
    /// The sizes in the instruction and in the template.
    isize: [u64; MAX_OPERANDS],
    tsize: [u64; MAX_OPERANDS],
    itype: [u64; MAX_OPERANDS],
}

/// The parts of one operand.
struct Pair<'a> {
    isize: &'a mut u64,
    tsize: &'a mut u64,
    itype: &'a mut u64,
    ttype: u64,
    /// The decorators in the instruction and in the template.
    deco: u16,
    ideco: u16,
}

impl Fit<'_> {
    fn pairs(&mut self) -> impl Iterator<Item = Pair<'_>> {
        let sizes = self.isize.iter_mut().zip(&mut self.tsize);
        let types = self.itype.iter_mut().zip(&self.temp.opd);
        let decos = self.insn.oprs.iter().zip(&self.temp.deco);
        sizes.zip(types).zip(decos).take(self.count).map(
            |(((isize, tsize), (itype, ttype)), (operand, ideco))| Pair {
                isize,
                tsize,
                itype,
                ttype: *ttype,
                deco: operand.decoflags,
                ideco: *ideco,
            },
        )
    }

    /// Splits the types and checks what needs no sizes.
    fn split(&mut self) -> Result<(), Match> {
        let (insn, temp) = (self.insn, self.temp);
        let wrong_number = |op: &crate::insn::Operand| {
            op.iflag != 0 && !u32::try_from(op.iflag).is_ok_and(|flag| temp.flags.has(flag))
        };
        for (pair, op) in self.pairs().zip(&insn.oprs) {
            *pair.isize = op.kind & DATA_SIZES;
            *pair.itype = op.kind & !DATA_SIZES;
            if op.kind & !pair.ttype & (COLON | TO) != 0 {
                return Err(Match::InvalidOp);
            }
            if wrong_number(op) {
                return Err(Match::WrongImmediate);
            }
        }
        Ok(())
    }

    /// Compares the types and finds the sizes in the template.
    fn types(&mut self) -> Result<(), Match> {
        let sdword = self.temp.flags.has(IF_SDWORD);
        for pair in self.pairs() {
            let Pair {
                isize,
                tsize,
                itype,
                ttype,
                deco,
                ideco,
            } = pair;
            if deco & BRDCAST_MASK == 0 {
                *tsize = ttype & DATA_SIZES;
            } else if ideco & BRDCAST_MASK == 0 {
                return Err(Match::BroadcastNotHere);
            } else {
                *tsize = match ideco & BRSIZE_MASK {
                    0 => 0,
                    size => brsize_to_size(size),
                };
            }

            if ttype & (NEAR | SHORT) != 0 {
                // `BYTE` is another word for `SHORT` here.
                if *isize == BITS8 {
                    *itype |= SHORT;
                    *isize = 0;
                }
                if *itype & SHORT != 0 {
                    *itype &= !NEAR;
                }
                if *itype & (FAR | SHORT) == 0 {
                    *itype |= ttype & NEAR;
                }
                // Both flags mean that only a short form exists.
                if ttype & (NEAR | SHORT) == NEAR | SHORT && *itype & (FAR | ABS) == 0 {
                    *itype |= NEAR | SHORT;
                }
            }

            if *itype & ttype & IMMEDIATE != 0 {
                // An immediate with an explicit size may still match an extending form.
                if *isize == BITS8 {
                    if ttype & BYTEEXTMASK != 0 {
                        *isize = *tsize;
                        *itype |= BYTEEXTMASK;
                    }
                } else if *isize == BITS32 && ttype & DWORDEXTMASK != 0 {
                    *isize = *tsize;
                }
                if !sdword {
                    *itype |= SDWORD;
                }
            }

            if ttype & !*itype & !(DATA_SIZES | REGSET_MASK) != 0 {
                return Err(Match::InvalidOp);
            }
            if !ideco & deco & OPMASK_MASK != 0 {
                return Err(Match::MaskNotHere);
            }
            if !ideco & deco & (Z_MASK | STATICRND_MASK | SAE_MASK) != 0 {
                return Err(Match::DecoratorNotHere);
            }
            if !ttype & *itype & REGSET_MASK != 0 {
                return Err(if ttype & REGSET_MASK != 0 {
                    Match::RegsetSize
                } else {
                    Match::Regset
                });
            }
        }
        Ok(())
    }

    fn sizes(&mut self) -> Result<(), Match> {
        let flags = self.temp.flags;
        let any_size = flags.has(IF_ANYSIZE);
        let strict = flags.has(IF_SX);
        let high_ok = self.insn.prefix(PPS_REX) == 0;

        // The size without a word in the operands.
        let mut op_size = self.insn.op_size;
        if self.insn.bits == 64 && flags.has(IF_NWSIZE) && op_size == 32 {
            op_size = 64;
        }
        let field = flags.0.first().copied().unwrap_or(0);
        let size = if flags.has(IF_OSIZE) {
            mode_to_op(op_size)
        } else if flags.has(IF_ASIZE) {
            mode_to_op(self.insn.addr_size)
        } else {
            // `SB` to `SZ` set no size here.
            0
        };
        // The operands that have this size, and those that must have equal sizes.
        let sized = field >> IF_AR0 & 0x1f;
        let same = field >> IF_SM0 & 0x1f;

        if !strict {
            for (number, pair) in (0u32..).zip(self.pairs()) {
                if *pair.isize == 0 {
                    if is_class(REGISTER, *pair.itype) && *pair.tsize != 0 {
                        *pair.isize = *pair.tsize;
                    } else if sized >> number & 1 != 0 {
                        *pair.isize = size;
                    }
                }
            }
        }

        let mut common = DATA_SIZES;
        let mut missing = false;
        if same != 0 {
            let mut unsized_ones = 0;
            for (number, pair) in (0u32..).zip(self.pairs()) {
                if *pair.isize != 0 {
                    if same >> number & 1 != 0 {
                        common &= *pair.isize;
                    }
                } else if *pair.tsize != 0 && !is_class(REGISTER, *pair.itype) {
                    unsized_ones |= 1u32 << (number & 31);
                }
            }
            missing = same & !unsized_ones == 0;
        }

        for (number, pair) in (0u32..).zip(self.pairs()) {
            let has_size = sized >> number & 1 != 0;
            let is_reg = is_class(REGISTER, *pair.itype);
            if *pair.tsize != 0 {
                if *pair.isize != *pair.tsize && !(has_size && any_size) {
                    if has_size && strict && !is_reg {
                        return Err(Match::OpSizeInvalid);
                    }
                    if *pair.isize != 0 {
                        return Err(if is_reg {
                            Match::InvalidOp
                        } else {
                            Match::OpSizeInvalid
                        });
                    }
                }
                if same >> number & 1 != 0 {
                    common &= *pair.tsize;
                }
            } else if strict && has_size && *pair.isize != 0 {
                return Err(Match::OpSizeInvalid);
            }

            // AH and the like cannot be used with a REX prefix.
            if is_class(REG_HIGH, *pair.itype) && !high_ok {
                return Err(Match::InvalidOp);
            }

            if pair.deco & BRDCAST_MASK != 0 {
                let number = if pair.ideco & BRSIZE_MASK != 0 {
                    broadcast_number(pair.ttype, *pair.tsize)
                } else {
                    0
                };
                if number != 2u32 << ((pair.deco & BRNUM_MASK) >> BRNUM_SHIFT) {
                    return Err(Match::BroadcastNumber);
                }
            }
        }

        if same != 0 {
            if common == 0 {
                return Err(Match::OpSizeMismatch);
            } else if !common.is_power_of_two() || strict && missing {
                return Err(Match::OpSizeMissing);
            }
        }
        Ok(())
    }

    /// Checks the mode and the prefixes.
    fn prefixes(&self) -> Result<(), Match> {
        let flags = &self.temp.flags;
        if flags.has(if self.insn.bits == 64 {
            IF_NOLONG
        } else {
            IF_LONG
        }) {
            return Err(Match::BadMode);
        }
        let rep = self.insn.prefix(PPS_REP);
        if flags.has(IF_NOHLE) && matches!(rep, P_XACQUIRE | P_XRELEASE) {
            return Err(Match::BadHle);
        }
        if self.insn.prefix(PPS_NF) == P_NF {
            let strict = self.insn.opt & OPTIM_STRICT_INSTR != 0;
            if !flags.has(IF_NF) && (flags.has(IF_FL) || strict) {
                return Err(Match::BadNf);
            }
        } else if flags.has(IF_NF_R) {
            return Err(Match::NeedsNf);
        }
        if self.insn.prefix(PPS_ZU) == P_ZU {
            if !flags.has(IF_ZU) {
                return Err(Match::BadZu);
            } else if self.insn.operand(0).kind & REGISTER == 0 {
                return Err(Match::MemoryZu);
            }
        }
        match rep {
            P_BND | P_NOBND if !flags.has(IF_BND) => Err(Match::BadBnd),
            P_REPNE | P_REPNZ if flags.has(IF_BND) => Err(Match::BadRepne),
            _ => Ok(()),
        }
    }
}

impl Core<'_> {
    /// Prepares an instruction for the search.
    pub(crate) fn insn_early_setup(&mut self, insn: &mut Insn) -> Result<(), Halt> {
        self.add_asp(insn)?;
        insn.op_size = match (insn.prefix(PPS_OSIZE), insn.bits) {
            (P_OSP, 16) | (P_O32, _) => 32,
            (P_OSP | P_O16, _) => 16,
            (P_O64, _) => 64,
            (_, 16) => 16,
            _ => 32,
        };
        Ok(())
    }

    /// Finds the address size and adds a prefix if the size needs one.
    fn add_asp(&mut self, insn: &mut Insn) -> Result<(), Halt> {
        let bits = insn.bits;
        let other = if bits == 32 { 16 } else { 32 };
        let mut valid = if bits == 64 { 64 | 32 } else { 32 | 16 };
        valid &= match insn.prefix(PPS_ASIZE) {
            P_A16 => 16,
            P_A32 => 32,
            P_A64 => 64,
            P_ASP => other,
            _ => u8::MAX,
        };
        for op in insn.oprs.iter().take(insn.operands) {
            if !is_class(MEMORY, op.kind) {
                continue;
            }
            let index = match op.scale {
                0 => 0,
                _ => register_flags(op.indexreg),
            };
            let base = register_flags(op.basereg);
            if index == 0 && base == 0 {
                let size = op.disp_size;
                if bits != 64 && size > 8 || bits == 64 && size == 16 {
                    valid &= size;
                }
            } else {
                for flags in [base, index] {
                    for (class, size) in [(REG16, 16), (REG32, 32), (REG64, 64)] {
                        if is_class(class, flags) {
                            valid &= size;
                        }
                    }
                }
            }
        }

        insn.addr_size = if valid & bits != 0 {
            bits
        } else if valid & other != 0 {
            insn.set_prefix(PPS_ASIZE, if bits == 32 { P_A16 } else { P_A32 });
            other
        } else {
            self.nonfatal("impossible combination of address sizes")?;
            bits
        };

        let default = if insn.addr_size == 16 { 16 } else { 32 };
        let addr_size = insn.addr_size;
        for op in insn.oprs.iter_mut().take(insn.operands) {
            let size = match op.disp_size {
                0 => default,
                size => size,
            };
            // Otherwise only forms with a normal address fit.
            if is_class(MEM_OFFS, op.kind) && size != addr_size {
                op.kind &= !(MEM_OFFS & !MEMORY);
            }
        }
        Ok(())
    }

    /// Finds the template that fits best and writes it to the instruction.
    pub(crate) fn find_match(&mut self, insn: &mut Insn) -> Result<Match, Halt> {
        insn.itemp = None;
        if insn.bits != 64 && matches!(insn.prefix(PPS_REX), P_REX | P_REX2) {
            return Ok(Match::Encoding);
        }
        let mut best = Match::InvalidOp;
        for (number, temp) in insn.opcode.templates().enumerate() {
            let result = self.matches(&temp, insn)?;
            if result == Match::Good {
                insn.itemp = Some(temp);
                insn.itempindex = number;
                return Ok(result);
            }
            best = best.max(result);
        }
        Ok(best)
    }

    fn matches(&mut self, temp: &Template, insn: &Insn) -> Result<Match, Halt> {
        if usize::from(temp.operands) != insn.operands {
            return Ok(Match::InvalidOp);
        }
        if insn.opt & OPTIM_STRICT_INSTR != 0 && temp.flags.has(IF_OPT) {
            return Ok(Match::InvalidOp);
        }
        if let Some(wrong) = self.encoding_error(temp, insn) {
            return Ok(wrong);
        }
        let mut fit = Fit {
            insn,
            temp,
            count: insn.operands,
            isize: [0; MAX_OPERANDS],
            tsize: [0; MAX_OPERANDS],
            itype: [0; MAX_OPERANDS],
        };
        let fits = fit
            .split()
            .and_then(|()| fit.types())
            .and_then(|()| fit.sizes());
        if let Err(wrong) = fits {
            return Ok(wrong);
        }
        if temp.flags.cpu_level() > self.cpu.cpu_level() {
            return Ok(Match::BadCpu);
        }
        if let Err(wrong) = fit.prefixes() {
            return Ok(wrong);
        }
        if temp.flags.has(IF_JMP_RELAX) {
            return self.jmp_match(insn, temp);
        }
        Ok(Match::Good)
    }

    /// Checks the kind of encoding that a prefix asks for or that the processor has.
    fn encoding_error(&self, temp: &Template, insn: &Insn) -> Option<Match> {
        let has = |flag| temp.flags.has(flag);
        let cpu = |flag| self.cpu.has(flag);
        let long = insn.bits == 64;
        let wrong = match insn.prefix(PPS_REX) {
            P_EVEX => !has(IF_EVEX),
            P_VEX | P_VEX3 | P_VEX2 => !has(IF_VEX),
            P_REX => !long || has(IF_NOREX) || has(IF_VEX) || has(IF_EVEX) || has(IF_REX2),
            P_REX2 => !long || has(IF_NOAPX) || has(IF_EVEX),
            _ => {
                let missing = if has(IF_EVEX) {
                    !cpu(IF_EVEX)
                } else if !has(IF_VEX) {
                    false
                } else if !cpu(IF_VEX) {
                    true
                } else if has(IF_LATEVEX) {
                    !cpu(IF_LATEVEX) && cpu(IF_EVEX)
                } else {
                    has(IF_REX2) && (!long || !cpu(IF_APX))
                };
                return missing.then_some(Match::BadCpu);
            }
        };
        wrong.then_some(Match::Encoding)
    }

    /// Decides whether a jump is short.
    fn jmp_match(&mut self, insn: &Insn, temp: &Template) -> Result<Match, Halt> {
        let op = insn.operand(0);
        if op.kind & STRICT != 0 {
            return Ok(Match::InvalidOp);
        }
        if insn.opt & (OPTIM_NO_JCC_RELAX | OPTIM_NO_JMP_RELAX) != 0 {
            let off = match temp.code.first() {
                Some(0o370) => OPTIM_NO_JCC_RELAX,
                Some(0o371) => OPTIM_NO_JMP_RELAX,
                _ => return Ok(Match::InvalidOp),
            };
            if insn.opt & off != 0 {
                return Ok(Match::InvalidOp);
            }
        }
        if op.opflags & OPFLAG_UNKNOWN != 0 {
            return Ok(Match::Good);
        }
        if op.segment != insn.loc.segment {
            return Ok(Match::InvalidOp);
        }
        // The instruction has 2 to 15 bytes, so its exact size is only needed near the limits.
        let delta = op.offset.wrapping_sub(insn.loc.offset);
        let short = match delta {
            -113..=129 => true,
            -126..=142 => {
                let size = self.calcsize_speculative(insn, temp)?;
                let delta = delta.wrapping_sub(size);
                size >= 0 && sext(delta, 8) == delta
            }
            _ => false,
        };
        Ok(if short { Match::Good } else { Match::InvalidOp })
    }

    pub(crate) fn no_match_error(&mut self, wrong: Match, insn: &Insn) -> Result<(), Halt> {
        let rex = insn.prefix(PPS_REX);
        let msg = match wrong {
            Match::InvalidOp => "invalid combination of opcode and operands",
            Match::OpSizeInvalid => "invalid operand sizes for instruction",
            Match::OpSizeMissing => "operation size not specified",
            Match::OpSizeMismatch => "mismatch in operand sizes",
            Match::BroadcastNotHere => "broadcast not permitted on this operand",
            Match::BroadcastNumber => "mismatch in the number of broadcasting elements",
            Match::MaskNotHere => "mask not permitted on this operand",
            Match::DecoratorNotHere => "unsupported mode decorator for instruction",
            Match::BadCpu => "no instruction for this cpu level",
            Match::BadMode => {
                let bits = insn.bits;
                let msg = format!("instruction not supported in {bits}-bit mode");
                return self.nonfatalf(ERR_HOLD, msg);
            }
            Match::Encoding if rex == 0 => "instruction not encodable without explicit prefix",
            Match::Encoding => {
                let name = prefix_name(rex);
                let msg = format!("instruction not encodable with {name} prefix");
                return self.nonfatalf(ERR_HOLD, msg);
            }
            Match::BadBnd | Match::BadRepne => {
                let name = prefix_name(insn.prefix(PPS_REP));
                return self.nonfatalf(ERR_HOLD, format!("{name} prefix is not allowed"));
            }
            Match::RegsetSize => "invalid register set size",
            Match::Regset => "register set not valid for operand",
            Match::WrongImmediate => "operand/operator invalid for this instruction",
            Match::BadZu => "{zu} not applicable to this instruction",
            Match::MemoryZu => "{zu} invalid for non-register destination",
            Match::BadNf => "{nf} not available for this instruction",
            Match::NeedsNf => "{nf} required for this instruction",
            Match::BadHle => "invalid use of instruction",
            Match::Good => return Ok(()),
        };
        self.nonfatalf(ERR_HOLD, msg)
    }
}
