//! Lines of the source after the preprocessor.

use crate::bytes::{bfmt, upto};
use crate::cmdline::{
    OPTIM_NO_JCC_RELAX, OPTIM_NO_JMP_RELAX, OPTIM_STRICT_INSTR, OPTIM_STRICT_OPER,
};
use crate::error::{ERR_PASS2, Halt};
use crate::eval::{
    EvalHints, Hint, OPFLAG_FORWARD, OPFLAG_RELATIVE, OPFLAG_SIMPLE, OPFLAG_UNKNOWN,
};
use crate::exprlib::{
    EC_RELOC, EC_SELFREL, EC_SIMPLE, EC_UNKNOWN, EXPR_RDSAE, EXPR_REG_END, EXPR_SEGBASE,
    EXPR_SIMPLE, EXPR_UNKNOWN, EXPR_WRT, Expr, ExprTerm, NO_SEG, expr_class, is_simple, reloc_seg,
    reloc_value, reloc_wrt,
};
use crate::floats::float_deffmt;
use crate::generated::opcodes::{I_CALL, I_EQU, I_INCBIN, I_JMP, I_RESB};
use crate::generated::warnings::{
    WARN_DB_EMPTY, WARN_IMPLICIT_ABS_DEPRECATED, WARN_LABEL_ORPHAN, WARN_OTHER, WARN_REGSIZE,
};
use crate::insn::{ExtNum, ExtOp, ExtValue, Insn, Operand, element_bytes};
use crate::output::Backend;
use crate::session::{Core, Pass};
use crate::sign::Sign;
use crate::stdscan::TokenVal;
use crate::strfunc::string_transform;
use crate::token::*;
use crate::x86::opflags::*;
use crate::x86::tables::{
    I_NONE, MAX_OPERANDS, Opcode, is_register, is_register_class, register_flags, register_value,
};

/// The deepest nesting of groups in a data declaration.
const GROUP_DEPTH_MAX: u32 = 8192;

const COMMA: i32 = b',' as i32;
const COLON_SIGN: i32 = b':' as i32;
const OPEN: i32 = b'(' as i32;
const CLOSE: i32 = b')' as i32;
const OPEN_BRACKET: i32 = b'[' as i32;
const CLOSE_BRACKET: i32 = b']' as i32;

/// A part of a line that is wrong. The message is already out.
struct Failed;

type Parsed<T> = Result<Result<T, Failed>, Halt>;

/// Takes the value out of [`Parsed`], or returns.
macro_rules! parsed {
    ($value:expr) => {
        match $value? {
            Ok(value) => value,
            Err(failed) => return Ok(Err(failed)),
        }
    };
}

/// Takes the expression out of an evaluation, or returns.
macro_rules! expression {
    ($value:expr) => {
        match $value? {
            Some(value) => value,
            None => return Ok(Err(Failed)),
        }
    };
}

#[derive(Default)]
pub(crate) struct ParserState {
    /// The last pass with a warning about absolute addresses.
    abs_warned: i64,
}

fn is_sreg(number: i32) -> bool {
    is_register_class(REG_SREG, number)
}

fn first_term(expr: &[ExprTerm]) -> (i32, i64) {
    expr.first().map_or((0, 0), |term| (term.kind, term.value))
}

/// Sets the flags of an immediate that depend on its value.
pub(crate) fn set_imm_flags(op: &mut Operand, opt: u32) {
    let strict = op.kind & STRICT != 0 || opt & OPTIM_STRICT_OPER != 0;
    let sized = op.kind & SIZE_MASK != 0;
    let n = op.offset;
    if op.kind & IMMEDIATE == 0 {
        return;
    }
    if op.opflags & OPFLAG_UNKNOWN != 0 {
        if !strict || !sized {
            op.kind |= UNITY | FOURBITS;
        }
        if !strict {
            op.kind |= SBYTEDWORD | SBYTEWORD | UDWORD | SDWORD;
        }
        op.kind |= IMM_KNOWN;
        return;
    }
    if op.opflags & OPFLAG_SIMPLE == 0 {
        return;
    }
    op.kind |= IMM_KNOWN;
    if !strict || !sized {
        if n == 1 {
            op.kind |= UNITY;
        }
        if (-16..=15).contains(&n) {
            op.kind |= FOURBITS;
        }
    }
    if strict {
        return;
    }
    if n as i32 == i32::from(n as i8) {
        op.kind |= SBYTEDWORD;
    }
    if n as i16 == i16::from(n as i8) {
        op.kind |= SBYTEWORD;
    }
    if u32::try_from(n).is_ok() {
        op.kind |= UDWORD;
    }
    if i32::try_from(n).is_ok() {
        op.kind |= SDWORD;
    }
}

/// Turns an expression into the number of a data item, or returns `false`.
fn expr_to_number(expr: &[ExprTerm], num: &mut ExtNum, segment: i32) -> bool {
    for term in expr.iter().filter(|term| term.value != 0) {
        if term.kind <= EXPR_REG_END {
            return false;
        } else if term.kind == EXPR_UNKNOWN {
            return true;
        } else if term.kind == EXPR_SIMPLE {
            num.offset = num.offset.wrapping_add(term.value);
        } else if num.wrt == NO_SEG && !num.relative && term.kind == EXPR_WRT {
            num.wrt = term.value as i32;
        } else if !num.relative
            && term.kind == EXPR_SEGBASE.wrapping_add(segment)
            && term.value == -1
        {
            num.relative = true;
        } else if num.segment == NO_SEG && term.kind >= EXPR_SEGBASE && term.value == 1 {
            num.segment = term.kind.wrapping_sub(EXPR_SEGBASE);
        } else {
            return false;
        }
    }
    true
}

impl Core<'_> {
    fn next_token(&mut self, tv: &mut TokenVal) -> Result<i32, Halt> {
        self.stdscan(tv)?;
        Ok(tv.t_type)
    }

    fn token_text(&self, tv: &TokenVal) -> Vec<u8> {
        upto(self.scan.text(tv.t_start), tv.t_len).to_vec()
    }

    /// The text from the token to the end of the line.
    fn token_rest(&self, tv: &TokenVal) -> Vec<u8> {
        let rest = self.scan.text(tv.t_start);
        let mut text = vec![b' '; tv.t_len.saturating_sub(rest.len())];
        text.extend_from_slice(rest);
        text
    }

    fn describe_token(&self, tv: &TokenVal) -> Vec<u8> {
        if tv.t_type == TOKEN_EOS {
            b"end of line".to_vec()
        } else if tv.t_len != 0 {
            bfmt!("`", self.token_text(tv), "'")
        } else {
            b"invalid token".to_vec()
        }
    }

    fn size_override(
        &mut self,
        insn: &mut Insn,
        op: &mut Operand,
        tv: &TokenVal,
    ) -> Result<(), Halt> {
        let word = i32::try_from(tv.t_integer).unwrap_or(0);
        if self.cmd.tasm {
            op.kind |= match word {
                S_BYTE => BITS8,
                S_WORD => BITS16,
                S_DWORD | S_LONG => BITS32,
                S_QWORD => BITS64,
                S_TWORD => BITS80,
                S_OWORD => BITS128,
                _ => return self.nonfatal("invalid operand size specification"),
            };
            return Ok(());
        }
        match word {
            S_NOSPLIT => op.eaflags |= EAF_TIMESTWO,
            S_REL => op.eaflags |= EAF_REL,
            S_ABS => op.eaflags |= EAF_ABS,
            S_BYTE => {
                op.disp_size = 8;
                op.eaflags |= EAF_BYTEOFFS;
            }
            P_A16 | P_A32 | P_A64 => {
                let old = insn.prefix(PPS_ASIZE);
                if old != 0 && old != word {
                    return self.nonfatal("conflicting address size specifications");
                }
                insn.set_prefix(PPS_ASIZE, word);
            }
            S_WORD => {
                op.disp_size = 16;
                op.eaflags |= EAF_WORDOFFS;
            }
            S_DWORD | S_LONG => {
                op.disp_size = 32;
                op.eaflags |= EAF_WORDOFFS;
            }
            S_QWORD => {
                op.disp_size = 64;
                op.eaflags |= EAF_WORDOFFS;
            }
            _ => return self.nonfatal("invalid size specification in effective address"),
        }
        Ok(())
    }

    /// Reads the decorators after an operand and returns whether the rest of it has to be skipped.
    fn parse_decorators(&mut self, tv: &mut TokenVal, flags: &mut u16) -> Result<bool, Halt> {
        loop {
            match tv.t_type {
                TOKEN_OPMASK => {
                    if *flags & OPMASK_MASK != 0 {
                        let old = u32::from(*flags & OPMASK_MASK);
                        self.nonfatal(bfmt!("opmask k", old, " is already set"))?;
                        *flags &= !OPMASK_MASK;
                    }
                    let register = i32::try_from(tv.t_integer).unwrap_or(0);
                    *flags |= u16::from(register_value(register).unwrap_or(0)) & OPMASK_MASK;
                }
                TOKEN_DECORATOR => match i32::try_from(tv.t_integer).unwrap_or(0) {
                    BRC_Z => *flags |= Z_MASK,
                    BRC_1TO2 => *flags |= BRDCAST_MASK | BR_1TO2,
                    BRC_1TO4 => *flags |= BRDCAST_MASK | BR_1TO4,
                    BRC_1TO8 => *flags |= BRDCAST_MASK | BR_1TO8,
                    BRC_1TO16 => *flags |= BRDCAST_MASK | BR_1TO16,
                    BRC_1TO32 => *flags |= BRDCAST_MASK | BR_1TO32,
                    _ => {
                        let msg = bfmt!("{", tv.t_charptr, "} is not an expected decorator");
                        self.nonfatal(msg)?;
                    }
                },
                COMMA | TOKEN_EOS => return Ok(false),
                _ => {
                    self.nonfatal("only a series of valid decorators expected")?;
                    return Ok(true);
                }
            }
            self.stdscan(tv)?;
        }
    }

    /// Adds an expression to an address.
    fn parse_mref(&mut self, op: &mut Operand, expr: &[ExprTerm]) -> Parsed<()> {
        let (mut base, mut index, mut scale) = (op.basereg, op.indexreg, op.scale);
        let mut offset = op.offset;
        for term in expr.iter().filter(|term| term.value != 0) {
            let problem = if term.kind <= EXPR_REG_END {
                let is_gpr = is_register_class(REG_GPR, term.kind);
                if is_gpr && term.value == 1 && base == -1 {
                    base = term.kind;
                    continue;
                } else if index == -1 {
                    index = term.kind;
                    scale = term.value as i32;
                    continue;
                } else if base == -1 {
                    "two index registers"
                } else if !is_gpr {
                    "impossible register"
                } else {
                    "too many registers"
                }
            } else if term.kind == EXPR_UNKNOWN {
                op.opflags |= OPFLAG_UNKNOWN;
                continue;
            } else if term.kind == EXPR_SIMPLE {
                offset = offset.wrapping_add(term.value);
                continue;
            } else if term.kind == EXPR_WRT {
                op.wrt = term.value as i32;
                continue;
            } else if term.kind < EXPR_SEGBASE {
                "bad subexpression type"
            } else if term.value == 1 {
                if op.segment == NO_SEG {
                    op.segment = term.kind.wrapping_sub(EXPR_SEGBASE);
                    continue;
                }
                "multiple base segments"
            } else if term.value == -1
                && term.kind == self.location.segment.wrapping_add(EXPR_SEGBASE)
                && op.opflags & OPFLAG_RELATIVE == 0
            {
                op.opflags |= OPFLAG_RELATIVE;
                continue;
            } else {
                "impossible segment base multiplier"
            };
            self.nonfatal(bfmt!("invalid effective address: ", problem))?;
            return Ok(Err(Failed));
        }
        op.basereg = base;
        op.indexreg = index;
        op.scale = scale;
        op.offset = offset;
        Ok(Ok(()))
    }

    fn set_mref_type(&mut self, op: &mut Operand) -> Result<(), Halt> {
        op.kind |= MEMORY_ANY;
        if op.indexreg != -1 && op.scale <= 0 {
            return Err(self.panic(
                "assertion i == -1 || s > 0 failed in mref_set_optype at asm/parser.c:283",
            ));
        }
        if op.eaflags & (EAF_FS | EAF_GS) == 0 {
            op.eaflags |= EAF_NOTFSGS;
        }
        if op.basereg != -1 {
            op.kind &= register_flags(op.basereg) | !RN_L16;
        } else if op.indexreg == -1 {
            let mut flag = MEM_OFFS;
            if self.globl.bits == 64 && op.eaflags & EAF_ABS == 0 {
                if op.eaflags & EAF_REL != 0 {
                    flag = IP_REL;
                } else {
                    if self.globl.rel & op.eaflags != 0 {
                        flag = IP_REL;
                    }
                    let pass = self.pass_count();
                    if self.globl.reldef & op.eaflags == 0 && pass != self.parser.abs_warned {
                        let msg = "implicit DEFAULT ABS is deprecated";
                        self.warn(WARN_IMPLICIT_ABS_DEPRECATED, msg)?;
                        self.parser.abs_warned = pass;
                    }
                }
            }
            op.kind |= flag;
        }
        if op.indexreg != -1 {
            let class = register_flags(op.indexreg);
            op.kind &= class | !RN_L16;
            if is_class(XMMREG, class) {
                op.kind |= XMEM;
            } else if is_class(YMMREG, class) {
                op.kind |= YMEM;
            } else if is_class(ZMMREG, class) {
                op.kind |= ZMEM;
            }
        }
        let size = op.kind & SIZE_MASK;
        if size == 0 || size == BITS16 {
            op.kind |= RM_SEL;
        }
        Ok(())
    }

    /// Whether the token after a string ends the item.
    fn end_expression_next(&mut self) -> Result<bool, Halt> {
        let state = self.scan.get();
        let mut tv = TokenVal::invalid();
        let i = self.next_token(&mut tv)?;
        self.scan.set(state);
        Ok(matches!(i, COMMA | CLOSE | TOKEN_EOS) || i == i32::from(b';'))
    }

    /// Reads the items of a data declaration and returns their count. `elem` is the size of an
    /// element unless the source says otherwise.
    fn parse_eops(
        &mut self,
        be: &mut dyn Backend,
        tv: &mut TokenVal,
        result: &mut Vec<ExtOp>,
        critical: bool,
        elem: i32,
        depth: u32,
    ) -> Parsed<usize> {
        if depth > GROUP_DEPTH_MAX {
            self.nonfatal("data declaration nested too deeply")?;
            return Ok(Err(Failed));
        }
        let mut count = 0usize;
        let mut started: Option<ExtOp> = None;
        let mut do_subexpr = false;
        let mut i = tv.t_type;
        while i != TOKEN_EOS && i != CLOSE {
            let mut parens_end_list = true;
            let mut eop = started.take().unwrap_or_else(|| {
                do_subexpr = false;
                ExtOp {
                    dup: 1,
                    elem,
                    value: ExtValue::Nothing,
                }
            });
            let mut minus = false;
            let mut is_float = i == TOKEN_FLOAT;
            let mut skip = true;

            if i == TOKEN_MINUS || i == TOKEN_PLUS {
                let state = self.scan.get();
                let mut next = TokenVal::invalid();
                minus = i == TOKEN_MINUS;
                if self.next_token(&mut next)? == TOKEN_FLOAT {
                    *tv = next;
                    is_float = true;
                } else {
                    self.scan.set(state);
                }
            }

            if i == TOKEN_QMARK {
                eop.value = ExtValue::Reserve;
            } else if do_subexpr && i == OPEN {
                self.stdscan(tv)?;
                let mut group = Vec::new();
                let deeper = depth.wrapping_add(1);
                parsed!(self.parse_eops(be, tv, &mut group, critical, eop.elem, deeper));
                if group.len() > 1 {
                    eop.value = ExtValue::Group(group);
                } else if let Some(mut single) = group.pop() {
                    if single.elem == 0 {
                        single.elem = eop.elem;
                    }
                    single.dup = single.dup.wrapping_mul(eop.dup);
                    eop = single;
                } else {
                    eop.value = ExtValue::Nothing;
                }
                if tv.t_type != CLOSE {
                    let got = self.describe_token(tv);
                    self.nonfatal(bfmt!("expected `)' after subexpression, got ", got))?;
                    return Ok(Err(Failed));
                }
                parens_end_list = false;
            } else if i == TOKEN_MOD {
                do_subexpr = true;
                started = Some(eop);
                i = self.next_token(tv)?;
                continue;
            } else if i == TOKEN_SIZE {
                eop.elem = tv.t_inttwo as i32;
                do_subexpr = true;
                started = Some(eop);
                i = self.next_token(tv)?;
                continue;
            } else if i == TOKEN_STR && self.end_expression_next()? {
                eop.value = ExtValue::Text(std::mem::take(&mut tv.t_charptr));
            } else if i == TOKEN_STRFUNC {
                let mut parens = false;
                let name = tv.t_charptr.clone();
                let function = i32::try_from(tv.t_integer).unwrap_or(0);
                i = self.next_token(tv)?;
                if i == OPEN {
                    parens = true;
                    parens_end_list = false;
                    i = self.next_token(tv)?;
                }
                eop.value = ExtValue::Nothing;
                if i != TOKEN_STR {
                    let got = self.describe_token(tv);
                    self.nonfatal(bfmt!(
                        name,
                        " must be followed by a string constant, got ",
                        got
                    ))?;
                } else if let Some(text) = string_transform(&tv.t_charptr, function) {
                    eop.value = ExtValue::Made(text);
                } else {
                    self.nonfatal(bfmt!("invalid input string to ", name))?;
                }
                if parens && i != TOKEN_EOS && i != CLOSE {
                    i = self.next_token(tv)?;
                    if i != CLOSE {
                        self.nonfatal(bfmt!("unterminated ", name, " function"))?;
                    }
                }
                skip = i != COMMA;
            } else if is_float {
                eop.value = ExtValue::Nothing;
                let format = float_deffmt(i64::from(eop.elem));
                if format == FLOAT_ERR {
                    let bits = eop.elem.wrapping_shl(3);
                    self.nonfatal(bfmt!("no ", bits, "-bit floating-point format supported"))?;
                } else if let Some(bytes) = self.float_const(&tv.t_charptr, minus, format)? {
                    eop.value = ExtValue::Float(bytes);
                }
            } else {
                let value = expression!(self.evaluate(be, tv, &mut 0, critical, None));
                i = tv.t_type;
                if tv.t_flag & TFLAG_DUP != 0 {
                    let (_, dup) = first_term(&value);
                    if !is_simple(&value) {
                        self.nonfatal("non-constant argument supplied to DUP")?;
                        return Ok(Err(Failed));
                    } else if dup < 0 {
                        self.nonfatal("negative argument supplied to DUP")?;
                        return Ok(Err(Failed));
                    }
                    eop.dup = eop.dup.wrapping_mul(dup.unsigned());
                    do_subexpr = true;
                    started = Some(eop);
                    i = self.next_token(tv)?;
                    continue;
                }
                let mut num = ExtNum {
                    offset: 0,
                    segment: NO_SEG,
                    wrt: NO_SEG,
                    relative: false,
                };
                if !expr_to_number(&value, &mut num, self.location.segment) {
                    self.nonfatal("expression is not simple or relocatable")?;
                }
                eop.value = ExtValue::Number(num);
                skip = false;
            }

            if eop.dup != 0 && eop.value != ExtValue::Nothing {
                match result.last_mut() {
                    Some(last)
                        if eop.value == ExtValue::Reserve
                            && last.value == ExtValue::Reserve
                            && last.elem == eop.elem =>
                    {
                        last.dup = last.dup.wrapping_add(eop.dup);
                    }
                    _ => result.push(eop),
                }
            }
            count = count.wrapping_add(1);

            if skip {
                i = self.next_token(tv)?;
            }
            if i == TOKEN_EOS || (i == CLOSE && parens_end_list) {
                break;
            }
            if i != COMMA {
                let got = self.describe_token(tv);
                self.nonfatal(bfmt!("comma expected after operand, got ", got))?;
                return Ok(Err(Failed));
            }
            i = self.next_token(tv)?;
        }
        Ok(Ok(count))
    }

    /// Adds a prefix, or returns `false` for another token.
    fn add_prefix(&mut self, insn: &mut Insn, tv: &TokenVal) -> Result<bool, Halt> {
        let value = i32::try_from(tv.t_integer).unwrap_or(0);
        let slot = match tv.t_type {
            TOKEN_SPECIAL if value == S_STRICT => {
                insn.opt |= OPTIM_STRICT_INSTR;
                return Ok(true);
            }
            TOKEN_PREFIX => u32::try_from(tv.t_inttwo).unwrap_or(0),
            TOKEN_REG if is_sreg(value) => PPS_SEG,
            _ => return Ok(false),
        };
        let old = insn.prefix(slot);
        if old == value {
            self.warn(WARN_OTHER, "instruction has redundant prefixes")?;
        } else if old != 0 {
            self.nonfatal("instruction has conflicting prefixes")?;
        }
        insn.set_prefix(slot, value);
        Ok(true)
    }

    /// Parses a line. After an error the instruction has no opcode.
    pub(crate) fn parse_line(
        &mut self,
        be: &mut dyn Backend,
        line: &[u8],
        bits: u8,
    ) -> Result<Insn, Halt> {
        let mut insn = Insn::new(self.location, bits, self.cmd.optimizing);
        let mut again = false;
        if self
            .parse_insn(be, line, &mut insn, false, &mut again)?
            .is_err()
        {
            insn.opcode = I_NONE;
        }
        if again {
            insn = Insn::new(self.location, bits, self.cmd.optimizing);
            if self
                .parse_insn(be, line, &mut insn, true, &mut again)?
                .is_err()
            {
                insn.opcode = I_NONE;
            }
        }
        Ok(insn)
    }

    /// Sets `again` when the first word is a label with the name of an instruction.
    fn parse_insn(
        &mut self,
        be: &mut dyn Backend,
        line: &[u8],
        insn: &mut Insn,
        insn_is_label: bool,
        again: &mut bool,
    ) -> Parsed<()> {
        let mut first = true;
        let mut colonless_label = false;
        let mut token = TokenVal::invalid();
        let tv = &mut token;
        self.scan.reset(line);
        let mut i = self.next_token(tv)?;
        if i == TOKEN_EOS {
            return Ok(Err(Failed));
        }

        if i == TOKEN_ID || (insn_is_label && i == TOKEN_INSN) {
            let label = tv.clone();
            first = false;
            i = self.next_token(tv)?;
            colonless_label = i != COLON_SIGN;
            if !colonless_label {
                i = self.next_token(tv)?;
            } else if i == TOKEN_EOS {
                let text = self.token_rest(&label);
                self.warn(
                    WARN_LABEL_ORPHAN,
                    bfmt!(
                        "label `",
                        text,
                        "' alone on a line without a colon might be in error"
                    ),
                )?;
            }
            if i != TOKEN_INSN || tv.t_integer != i64::from(I_EQU.0) {
                let place = if self.in_absolute {
                    self.absolute
                } else {
                    self.location
                };
                let offset = self.location.offset;
                self.define_label(be, &label.t_charptr, place.segment, offset, true)?;
            }
            insn.label = Some(label.t_charptr);
        }

        let mut have_prefixes = false;
        while i != TOKEN_EOS {
            if i == TOKEN_TIMES {
                self.stdscan(tv)?;
                let critical = self.pass >= Pass::Stab;
                let value = expression!(self.evaluate(be, tv, &mut 0, critical, None));
                i = tv.t_type;
                if is_simple(&value) {
                    insn.times = first_term(&value).1 as i32;
                } else {
                    self.nonfatal("non-constant argument supplied to TIMES")?;
                    insn.times = 1;
                }
            } else {
                if !self.add_prefix(insn, tv)? {
                    break;
                }
                have_prefixes = true;
                i = self.next_token(tv)?;
            }
            first = false;
        }

        if i != TOKEN_INSN {
            if i == TOKEN_EOS {
                if have_prefixes {
                    // Prefixes alone go before `RESB 0`.
                    let mut op = Operand::new();
                    op.kind = IMM_NORMAL;
                    op.opflags = OPFLAG_SIMPLE;
                    set_imm_flags(&mut op, insn.opt);
                    insn.opcode = I_RESB;
                    insn.operands = 1;
                    insn.set_operand(0, op);
                }
            } else if !first {
                let mut found = Vec::new();
                if colonless_label {
                    if let Some(label) = &insn.label {
                        found = bfmt!(label, " ");
                    }
                }
                found.extend_from_slice(&self.token_text(tv));
                self.nonfatal(bfmt!("instruction expected, found `", found, "'"))?;
            } else if insn.label.is_none() {
                self.nonfatal(bfmt!(
                    "label, instruction or prefix expected at start of line, found `",
                    self.token_text(tv),
                    "'"
                ))?;
            }
            return Ok(Ok(()));
        }

        insn.opcode = u16::try_from(tv.t_integer).map_or(I_NONE, Opcode);
        let critical = self.pass == Pass::Final || insn.opcode == I_INCBIN;
        if !insn.opcode.is_db() && insn.opcode != I_INCBIN {
            return self.parse_operands(be, tv, insn, critical, first, again);
        }

        i = self.next_token(tv)?;
        if first && i == COLON_SIGN {
            *again = true;
            return Ok(Err(Failed));
        }
        let elem = element_bytes(insn.opcode);
        let mut eops = Vec::new();
        let count = parsed!(self.parse_eops(be, tv, &mut eops, critical, elem, 0));
        insn.eops = eops;
        if insn.opcode != I_INCBIN {
            insn.operands = count;
            if count == 0 {
                self.warn(WARN_DB_EMPTY, "no operand for data declaration")?;
            }
            return Ok(Ok(()));
        }

        let is_number = |number: usize| {
            insn.eops
                .get(number)
                .is_none_or(|eop| matches!(eop.value, ExtValue::Number(_)))
        };
        let problem = if !matches!(
            insn.eops.first(),
            Some(ExtOp {
                value: ExtValue::Text(_),
                ..
            })
        ) {
            "`incbin' expects a file name"
        } else if !is_number(1) {
            "`incbin': second parameter is non-numeric"
        } else if !is_number(2) {
            "`incbin': third parameter is non-numeric"
        } else if insn.eops.len() > 3 {
            "`incbin': more than three parameters"
        } else {
            return Ok(Ok(()));
        };
        self.nonfatal(problem)?;
        Ok(Err(Failed))
    }

    fn parse_operands(
        &mut self,
        be: &mut dyn Backend,
        tv: &mut TokenVal,
        insn: &mut Insn,
        critical: bool,
        mut first: bool,
        again: &mut bool,
    ) -> Parsed<()> {
        let mut opnum = 0usize;
        while opnum < MAX_OPERANDS {
            let mut op = insn.operand(opnum);
            let mut i = self.next_token(tv)?;
            if first && i == COLON_SIGN {
                *again = true;
                return Ok(Err(Failed));
            }
            first = false;
            if opnum == 0 {
                while tv.t_flag & TFLAG_BRC != 0 && self.add_prefix(insn, tv)? {
                    i = self.next_token(tv)?;
                }
            }
            if i == TOKEN_EOS {
                break;
            }

            op.kind = 0;
            if i == TOKEN_BRCCONST {
                op.kind = IMMEDIATE;
                op.opflags = OPFLAG_SIMPLE;
                op.offset = tv.t_integer;
                op.segment = NO_SEG;
                op.wrt = NO_SEG;
                op.iflag = tv.t_inttwo;
                set_imm_flags(&mut op, insn.opt);
                insn.set_operand(opnum, op);
                if self.next_token(tv)? != COMMA {
                    self.scan.pushback(tv.clone());
                }
                opnum = opnum.wrapping_add(1);
                continue;
            }

            opnum = parsed!(self.parse_operand(be, tv, insn, op, opnum, critical));
        }
        insn.operands = opnum;
        Ok(Ok(()))
    }

    fn size_specifiers(
        &mut self,
        tv: &mut TokenVal,
        insn: &mut Insn,
        op: &mut Operand,
    ) -> Result<(), Halt> {
        const NO_RELAX: u32 = OPTIM_NO_JCC_RELAX | OPTIM_NO_JMP_RELAX;
        let mut sized = false;
        while tv.t_type == TOKEN_SPECIAL || tv.t_type == TOKEN_SIZE {
            let word = i32::try_from(tv.t_integer).unwrap_or(0);
            let size = match word {
                S_BYTE => BITS8,
                S_WORD => BITS16,
                S_DWORD | S_LONG => BITS32,
                S_QWORD => BITS64,
                S_TWORD => BITS80,
                S_OWORD => BITS128,
                S_YWORD => BITS256,
                S_ZWORD => BITS512,
                _ => 0,
            };
            match word {
                _ if size != 0 => {
                    // Only the first size counts.
                    if !sized {
                        op.kind |= size;
                        if word == S_BYTE {
                            insn.opt |= NO_RELAX;
                        }
                    }
                    sized = true;
                }
                S_TO => op.kind |= TO,
                S_STRICT => op.kind |= STRICT,
                S_FAR => op.kind |= FAR,
                S_NEAR => {
                    insn.opt |= NO_RELAX;
                    op.kind |= NEAR;
                }
                S_SHORT => {
                    insn.opt |= NO_RELAX;
                    op.kind |= SHORT;
                }
                S_ABS => op.kind |= ABS,
                _ => self.nonfatal("invalid operand size specification")?,
            }
            self.stdscan(tv)?;
        }
        Ok(())
    }

    /// The words and brackets at the start of an address.
    fn mref_start(
        &mut self,
        tv: &mut TokenVal,
        insn: &mut Insn,
        op: &mut Operand,
        bracket: &mut i32,
    ) -> Result<(), Halt> {
        loop {
            match tv.t_type {
                TOKEN_SPECIAL | TOKEN_SIZE | TOKEN_PREFIX => self.size_override(insn, op, tv)?,
                OPEN_BRACKET => *bracket = bracket.wrapping_add(1),
                COMMA => {
                    self.scan.pushback(tv.clone());
                    tv.t_type = TOKEN_NUM;
                    tv.t_integer = 0;
                    return Ok(());
                }
                TOKEN_MASM_FLAT => {
                    if self.next_token(tv)? == COLON_SIGN {
                        self.stdscan(tv)?;
                    } else {
                        self.nonfatal("unknown use of FLAT in MASM emulation")?;
                    }
                    return Ok(());
                }
                _ => return Ok(()),
            }
            self.stdscan(tv)?;
        }
    }

    /// Reads the second part of `[base+offset,index*scale]`.
    fn parse_mib(
        &mut self,
        be: &mut dyn Backend,
        tv: &mut TokenVal,
        op: &mut Operand,
        value: &[ExprTerm],
        critical: bool,
    ) -> Parsed<()> {
        parsed!(self.parse_mref(op, value));
        self.stdscan(tv)?;
        let mut hints = EvalHints::default();
        let value = expression!(self.evaluate(be, tv, &mut op.opflags, critical, Some(&mut hints)));
        let mut index = Operand::new();
        parsed!(self.parse_mref(&mut index, &value));
        if index.basereg != -1 && index.indexreg == -1 {
            index.indexreg = index.basereg;
            index.scale = 1;
            index.basereg = -1;
        }
        if op.indexreg != -1
            || index.basereg != -1
            || index.offset != 0
            || index.segment != NO_SEG
            || index.wrt != NO_SEG
        {
            self.nonfatal("invalid mib expression")?;
            return Ok(Err(Failed));
        }
        op.indexreg = index.indexreg;
        op.scale = index.scale;
        let (base, kind) = if op.basereg != -1 {
            (op.basereg, Hint::MakeBase)
        } else if op.indexreg != -1 {
            (op.indexreg, Hint::NotBase)
        } else {
            (-1, Hint::None)
        };
        op.hint = EvalHints {
            base: i64::from(base),
            kind,
        };
        Ok(Ok(()))
    }

    /// Reads an operand and returns the number of the next one. A rounding decorator belongs to
    /// the operand before it and has no number.
    fn parse_operand(
        &mut self,
        be: &mut dyn Backend,
        tv: &mut TokenVal,
        insn: &mut Insn,
        mut op: Operand,
        opnum: usize,
        critical: bool,
    ) -> Parsed<usize> {
        let mut mref = false;
        let mut bracket = 0i32;
        let mut brace_flags = 0u16;
        let mut hints = EvalHints::default();
        self.size_specifiers(tv, insn, &mut op)?;
        if matches!(tv.t_type, OPEN_BRACKET | TOKEN_MASM_PTR | TOKEN_AND) {
            mref = true;
            bracket = i32::from(tv.t_type == OPEN_BRACKET);
            self.stdscan(tv)?;
        }

        let value = loop {
            if mref {
                self.mref_start(tv, insn, &mut op, &mut bracket)?;
            }
            let value =
                expression!(self.evaluate(be, tv, &mut op.opflags, critical, Some(&mut hints)));
            if tv.t_type == OPEN_BRACKET && bracket == 0 {
                // The syntax `displacement[registers]`.
                mref = true;
                let _ = self.parse_mref(&mut op, &value)?;
                continue;
            }
            let (kind, factor) = first_term(&value);
            let ok_reg = is_register(kind) && factor == 1 && value.len() == 1;
            if tv.t_type != COLON_SIGN || !(mref || (ok_reg && is_sreg(kind))) {
                break value;
            }
            // A segment override.
            mref = true;
            if !ok_reg || !is_sreg(kind) {
                self.nonfatal("invalid segment override")?;
            } else if insn.prefix(PPS_SEG) != 0 {
                self.nonfatal("instruction has conflicting segment overrides")?;
            } else {
                insn.set_prefix(PPS_SEG, kind);
                if is_register_class(REG_FS, kind) {
                    op.eaflags |= EAF_FS;
                } else if is_register_class(REG_GS, kind) {
                    op.eaflags |= EAF_GS;
                }
            }
            self.stdscan(tv)?;
        };

        let mib = mref && bracket != 0 && tv.t_type == COMMA;
        if mib {
            parsed!(self.parse_mib(be, tv, &mut op, &value, critical));
        }
        self.operand_end(tv, &mut op, mref, bracket, &mut brace_flags)?;
        op.decoflags |= brace_flags;

        let mut number = opnum;
        let mut next = opnum.wrapping_add(1);
        if mref {
            if !mib {
                parsed!(self.parse_mref(&mut op, &value));
                op.hint = hints;
            }
            self.set_mref_type(&mut op)?;
        } else if op.kind & FAR != 0 && insn.opcode != I_JMP && insn.opcode != I_CALL {
            self.nonfatal("invalid use of FAR operand specifier")?;
        } else {
            let class = expr_class(&value, self.location.segment);
            if class & !(EC_RELOC | EC_UNKNOWN) == 0 {
                self.immediate(insn, &mut op, opnum, &value, class)?;
            } else if first_term(&value).0 == EXPR_RDSAE {
                insn.set_operand(opnum, op);
                let decorator = first_term(&value).1;
                // There may be no operand before.
                let Some(previous) = opnum.checked_sub(1) else {
                    if !matches!(
                        i32::try_from(decorator).unwrap_or(0),
                        BRC_SAE | BRC_RN | BRC_RU | BRC_RD | BRC_RZ
                    ) {
                        self.nonfatal("invalid decorator")?;
                    }
                    insn.evex_rm = decorator;
                    return Ok(Ok(opnum));
                };
                number = previous;
                next = opnum;
                op = insn.operand(previous);
                match i32::try_from(decorator).unwrap_or(0) {
                    BRC_SAE => op.decoflags |= SAE,
                    BRC_RN | BRC_RU | BRC_RD | BRC_RZ => op.decoflags |= ER,
                    _ => self.nonfatal("invalid decorator")?,
                }
                insn.evex_rm = decorator;
            } else {
                parsed!(self.register(&mut op, &value));
                op.decoflags |= brace_flags;
            }
        }

        op.bcast = op.decoflags & (BRDCAST_MASK | ER | SAE) != 0;
        if op.bcast {
            insn.evex_brerop = Some(number);
            op.xsize = u64::from(op.decoflags & BRSIZE_MASK);
        } else {
            op.xsize = op.kind & SIZE_MASK;
        }
        insn.set_operand(number, op);
        Ok(Ok(next))
    }

    /// Checks what follows an operand and skips the rest after an error.
    fn operand_end(
        &mut self,
        tv: &mut TokenVal,
        op: &mut Operand,
        mref: bool,
        bracket: i32,
        brace_flags: &mut u16,
    ) -> Result<(), Halt> {
        let mut recover = false;
        if mref {
            if bracket == 1 {
                if tv.t_type == CLOSE_BRACKET {
                    self.stdscan(tv)?;
                } else {
                    self.nonfatal("expecting ] at end of memory operand")?;
                    recover = true;
                }
            } else if bracket > 1 {
                self.nonfatal("excess brackets in memory operand")?;
                recover = true;
            }
            if matches!(tv.t_type, TOKEN_DECORATOR | TOKEN_OPMASK) {
                recover = self.parse_decorators(tv, brace_flags)?;
            }
            if !recover && tv.t_type != TOKEN_EOS && tv.t_type != COMMA {
                self.nonfatal(bfmt!(
                    "comma, decorator or end of line expected, got `",
                    self.token_rest(tv),
                    "'"
                ))?;
                recover = true;
            }
        } else {
            match tv.t_type {
                TOKEN_EOS | COMMA => {}
                COLON_SIGN => op.kind |= COLON,
                TOKEN_DECORATOR | TOKEN_OPMASK => {
                    recover = self.parse_decorators(tv, brace_flags)?;
                }
                _ => {
                    self.nonfatal("comma, colon, decorator or end of line expected after operand")?;
                    recover = true;
                }
            }
        }
        while recover {
            self.stdscan(tv)?;
            recover = tv.t_type != TOKEN_EOS && tv.t_type != COMMA;
        }
        Ok(())
    }

    fn immediate(
        &mut self,
        insn: &mut Insn,
        op: &mut Operand,
        opnum: usize,
        value: &Expr,
        class: u32,
    ) -> Result<(), Halt> {
        op.offset = reloc_value(value);
        op.segment = reloc_seg(value);
        op.wrt = reloc_wrt(value);
        if class & EC_SELFREL != 0 {
            op.opflags |= OPFLAG_RELATIVE;
        }
        if class & !EC_SIMPLE == 0 {
            op.opflags |= OPFLAG_SIMPLE;
        }
        if class & EC_UNKNOWN != 0 {
            op.opflags |= OPFLAG_UNKNOWN;
        }
        op.kind |= IMM_NORMAL;
        set_imm_flags(op, insn.opt);

        let before = insn.oprs.get(..opnum).unwrap_or_default();
        let sized = op.xsize & SIZE_MASK != 0 || before.iter().any(|op| op.xsize & SIZE_MASK != 0);
        if !sized
            && op.opflags & OPFLAG_FORWARD != 0
            && before.iter().any(|op| op.kind & OPTYPE_MASK == MEMORY)
        {
            return Err(self.fatal("size wasn't specified, some data may be omitted"));
        }

        // In `jmp dword foo:bar` the size belongs to the second part.
        if let Some(number) = opnum.checked_sub(1) {
            let mut previous = insn.operand(number);
            let size = previous.kind & SIZE_MASK;
            if is_class(previous.kind, IMM_NORMAL | COLON) && size != 0 && op.kind & SIZE_MASK == 0
            {
                op.kind ^= size;
                previous.kind ^= size;
                insn.set_operand(number, previous);
            }
        }
        Ok(())
    }

    fn register(&mut self, op: &mut Operand, value: &Expr) -> Parsed<()> {
        const SIZES: u64 = SIZE_MASK & !NEAR;
        let (kind, factor) = first_term(value);
        let mut valid = kind < EXPR_SIMPLE && factor == 1;
        let mut set_size = 0u64;
        for term in value.iter().skip(1).filter(|term| term.value != 0) {
            valid &= term.kind == EXPR_SIMPLE && set_size == 0;
            set_size = term.value.wrapping_add(1).unsigned();
        }
        if !valid {
            self.nonfatal("invalid operand type")?;
            return Ok(Err(Failed));
        }
        if set_size & set_size.wrapping_sub(1) != 0 || set_size >= 1 << REGSET_BITS {
            self.nonfatalf(ERR_PASS2, "invalid register set size")?;
            set_size = 0;
        }
        let size = if op.kind & !(TO | COLON) != 0 {
            op.kind & SIZES
        } else {
            0
        };
        if !is_register(kind) {
            self.nonfatal("invalid operand type")?;
            return Ok(Err(Failed));
        }
        op.kind &= TO | COLON;
        op.kind |= REGISTER | register_flags(kind) | (set_size >> 1) << REGSET_SHIFT;
        op.basereg = kind;
        if size != 0 {
            let own = register_flags(kind) & SIZES;
            if own == 0 {
                op.kind |= size;
            } else if own != size {
                self.warn(WARN_REGSIZE, "invalid register size specification ignored")?;
            }
        }
        Ok(Ok(()))
    }
}
