//! Evaluates expressions.

use crate::bytes::bfmt;
use crate::error::{ERR_NONFATAL, ERR_WARNING, Halt};
use crate::exprlib::*;
use crate::floats::float_format;
use crate::generated::warnings::WARN_OTHER;
use crate::labels::LabelType;
use crate::limits::LIMIT_EVAL;
use crate::output::Backend;
use crate::session::{Core, Pass};
use crate::stdscan::TokenVal;
use crate::strfunc::{readstrnum, string_transform};
use crate::token::*;

// What an expression refers to.

pub(crate) const OPFLAG_FORWARD: u32 = 1;
pub(crate) const OPFLAG_EXTERN: u32 = 2;
pub(crate) const OPFLAG_UNKNOWN: u32 = 4;
pub(crate) const OPFLAG_RELATIVE: u32 = 8;
pub(crate) const OPFLAG_SIMPLE: u32 = 16;

/// How many calls of `nest` may be inside each other, so that the stack is always enough. An
/// operand needs at most three, so the default limit of 8192 operands always comes first.
const DEPTH_MAX: u32 = 3 * 8192;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) enum Hint {
    #[default]
    None,
    /// The register should be the base of the address.
    MakeBase,
    /// The register should be the index.
    NotBase,
    /// Equal terms were added.
    Summed,
}

/// A hint on the choice between the base and the index of an address.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct EvalHints {
    pub(crate) base: i64,
    pub(crate) kind: Hint,
}

/// Nothing means that the error is already reported.
type Value = Result<Option<Expr>, Halt>;

/// Takes the expression out of a [`Value`], or returns.
macro_rules! value {
    ($value:expr) => {
        match $value? {
            Some(expr) => expr,
            None => return Ok(None),
        }
    };
}

struct Eval<'a, 'h> {
    cx: &'a mut Core<'h>,
    /// Without an assembly there is none.
    be: Option<&'a mut dyn Backend>,
    tv: &'a mut TokenVal,
    opflags: &'a mut u32,
    /// Whether every symbol must be known.
    critical: bool,
    hint: Option<&'a mut EvalHints>,
    deadman: i64,
    depth: u32,
}

impl Core<'_> {
    /// Reads an expression from the scanner. The first token may already be in `tv`, and the
    /// token after the expression is left there.
    pub(crate) fn evaluate(
        &mut self,
        be: &mut dyn Backend,
        tv: &mut TokenVal,
        opflags: &mut u32,
        critical: bool,
        hint: Option<&mut EvalHints>,
    ) -> Value {
        self.evaluate_with(Some(be), tv, opflags, critical, hint)
    }

    /// Evaluates an expression of the preprocessor, where every symbol must be known.
    pub(crate) fn evaluate_plain(&mut self, tv: &mut TokenVal) -> Value {
        let mut be = self.lent.take();
        let value = match &mut be {
            Some(be) => self.evaluate_with(Some(be.as_mut()), tv, &mut 0, true, None),
            None => self.evaluate_with(None, tv, &mut 0, true, None),
        };
        self.lent = be;
        value
    }

    fn evaluate_with<'a>(
        &'a mut self,
        be: Option<&'a mut dyn Backend>,
        tv: &'a mut TokenVal,
        opflags: &'a mut u32,
        critical: bool,
        mut hint: Option<&'a mut EvalHints>,
    ) -> Value {
        if let Some(hint) = &mut hint {
            hint.kind = Hint::None;
        }
        let mut eval = Eval {
            cx: self,
            be,
            tv,
            opflags,
            critical,
            hint,
            deadman: 0,
            depth: 0,
        };
        eval.evaluate()
    }

    pub(crate) fn is_reloc(&self, expr: &[ExprTerm]) -> bool {
        is_reloc(expr, self.location.segment)
    }

    fn eval_ifunc(&mut self, value: u64, function: i32) -> Result<i64, Halt> {
        let ilog2 = |value: u64| i64::from(value.checked_ilog2().unwrap_or(0));
        if function == IFUNC_ILOG2C {
            return Ok(match value {
                0 | 1 => 0,
                _ => ilog2(value.wrapping_sub(1)).wrapping_add(1),
            });
        }
        if function != IFUNC_ILOG2F && !value.is_power_of_two() {
            let severity = if function == IFUNC_ILOG2E {
                ERR_NONFATAL
            } else {
                ERR_WARNING | WARN_OTHER
            };
            self.error(severity, "ilog2 argument is not a power of two")?;
        }
        Ok(ilog2(value))
    }
}

/// How tightly an operator binds. The other tokens are not binary operators.
fn level(operator: i32) -> Option<u8> {
    Some(match operator {
        TOKEN_DBL_OR => 0,
        TOKEN_DBL_XOR => 1,
        TOKEN_DBL_AND => 2,
        TOKEN_EQ | TOKEN_LT | TOKEN_GT | TOKEN_NE | TOKEN_LE | TOKEN_GE | TOKEN_LEG => 3,
        TOKEN_OR => 4,
        TOKEN_XOR => 5,
        TOKEN_AND => 6,
        TOKEN_SHL | TOKEN_SHR | TOKEN_SAR => 7,
        TOKEN_PLUS | TOKEN_MINUS => 8,
        TOKEN_MULT | TOKEN_DIV | TOKEN_MOD | TOKEN_SDIV | TOKEN_SMOD => 9,
        _ => return None,
    })
}

/// Whether logic and shifts can take this.
fn is_scalar(expr: &[ExprTerm]) -> bool {
    is_simple(expr) || is_just_unknown(expr)
}

/// The result of a comparison of a difference with zero.
fn ordering(operator: i32, difference: i64) -> i64 {
    i64::from(match operator {
        TOKEN_LEG => return difference.signum(),
        TOKEN_LE => difference <= 0,
        TOKEN_LT => difference < 0,
        TOKEN_GE => difference >= 0,
        _ => difference > 0,
    })
}

impl Eval<'_, '_> {
    fn evaluate(&mut self) -> Value {
        if self.tv.t_type == TOKEN_INVALID {
            self.scan()?;
        }
        let expr = value!(self.cexpr());
        let wrt = if self.tv.t_type == TOKEN_WRT {
            self.scan()?;
            Some(value!(self.expr6()))
        } else {
            None
        };
        // This removes the segments with fixed addresses.
        let expr = self.scalar_mult(expr, 1, false)?;
        let Some(wrt) = wrt else {
            return Ok(Some(expr));
        };
        let base = if is_just_unknown(&wrt) {
            unknown_expr()
        } else {
            let mut segment = i64::from(reloc_seg(&wrt));
            let mut good = self.cx.is_reloc(&wrt);
            if segment == i64::from(NO_SEG) {
                segment = reloc_value(&wrt) | i64::from(SEG_ABS);
            } else if segment & i64::from(SEG_ABS) == 0 && segment & 1 == 0 && self.critical {
                good = false;
            }
            if !good {
                return self.fail("invalid right-hand operand to WRT");
            }
            vec![term(EXPR_WRT, segment)]
        };
        Ok(Some(self.add_vectors(&expr, &base)?))
    }

    fn scan(&mut self) -> Result<(), Halt> {
        self.cx.stdscan(self.tv)
    }

    fn fail<M: AsRef<[u8]>>(&mut self, msg: M) -> Value {
        self.cx.nonfatal(msg)?;
        Ok(None)
    }

    /// Checks the token and reads the next one.
    fn expect(&mut self, token: i32, msg: &str) -> Result<bool, Halt> {
        if self.tv.t_type != token {
            self.cx.nonfatal(msg)?;
            return Ok(false);
        }
        self.scan()?;
        Ok(true)
    }

    /// Counts the steps for sums with this many terms.
    fn count(&mut self, terms: usize) -> Result<(), Halt> {
        self.cx.meter.step(terms >> 2);
        if terms > 64 {
            self.cx.check_budget()?;
        }
        Ok(())
    }

    /// Adds two sums. Segments with fixed addresses stay only if the other side is a number.
    fn add_vectors(&mut self, left: &[ExprTerm], right: &[ExprTerm]) -> Result<Expr, Halt> {
        self.count(left.len().saturating_add(right.len()))?;
        let preserve = is_really_simple(left) || is_really_simple(right);
        let near = |term: &ExprTerm| term.kind < EXPR_SEGABS;
        let there = |term: &ExprTerm| term.kind != EXPR_END;
        let mut out = Vec::with_capacity(left.len().saturating_add(right.len()));
        let (mut left, mut right) = (
            left.iter().copied().filter(there),
            right.iter().copied().filter(there),
        );
        let (mut p, mut q) = (left.next(), right.next());
        while let (Some(a), Some(b)) = (p.filter(near), q.filter(near)) {
            if a.kind > b.kind {
                out.push(b);
                q = right.next();
            } else if a.kind < b.kind {
                out.push(a);
                p = left.next();
            } else {
                let sum = a.value.wrapping_add(b.value);
                if sum != 0 {
                    out.push(term(a.kind, sum));
                    if let Some(hint) = &mut self.hint {
                        hint.kind = Hint::Summed;
                    }
                }
                p = left.next();
                q = right.next();
            }
            if a.kind.min(b.kind) == EXPR_UNKNOWN {
                return Ok(out);
            }
        }
        let keep = |term: &ExprTerm| preserve || near(term);
        out.extend(p.into_iter().chain(left).take_while(keep));
        out.extend(q.into_iter().chain(right).take_while(keep));
        Ok(out)
    }

    /// Multiplies a sum and removes the segments with fixed addresses. With `affect_hints`, a
    /// register that is multiplied stops being the likely base.
    fn scalar_mult(
        &mut self,
        mut expr: Expr,
        scalar: i64,
        affect_hints: bool,
    ) -> Result<Expr, Halt> {
        self.count(expr.len())?;
        let near = |term: &&ExprTerm| term.kind != EXPR_END && term.kind < EXPR_SEGABS;
        let near = expr.iter().take_while(near).count();
        // The first value stays for those who read it without its type.
        expr.truncate(near.max(1));
        if near == 0 {
            if let Some(first) = expr.first_mut() {
                first.kind = EXPR_END;
            }
            return Ok(expr);
        }
        for term in &mut expr {
            term.value = term.value.wrapping_mul(scalar);
            if affect_hints {
                if let Some(hint) = &mut self.hint {
                    if hint.kind == Hint::MakeBase && i64::from(term.kind) == hint.base {
                        hint.kind = Hint::NotBase;
                    }
                }
            }
        }
        Ok(expr)
    }

    /// The operator `SEG`.
    fn segment_part(&mut self, expr: &[ExprTerm]) -> Value {
        if is_unknown(expr) {
            return Ok(Some(unknown_expr()));
        }
        let segment = reloc_seg(expr);
        if !self.cx.is_reloc(expr) || segment == NO_SEG {
            return self.fail("cannot apply SEG to a non-relocatable value");
        }
        if segment & SEG_ABS != 0 {
            return Ok(Some(scalarvect(i64::from(segment & !SEG_ABS))));
        }
        if segment & 1 != 0 {
            return self.fail("SEG applied to something which is already a segment base");
        }
        let base = segment.wrapping_add(1);
        let base = match self.be.as_mut() {
            Some(be) => be.segbase(self.cx, base)?,
            None => base,
        };
        Ok(Some(if base == NO_SEG {
            unknown_expr()
        } else {
            vec![term(EXPR_SEGBASE.wrapping_add(base), 1)]
        }))
    }

    /// Calls a function that may lead to itself.
    fn nest(&mut self, inner: impl FnOnce(&mut Self) -> Value) -> Value {
        if self.depth >= DEPTH_MAX {
            return self.fail("expression too long");
        }
        self.depth = self.depth.saturating_add(1);
        let value = inner(self);
        self.depth = self.depth.saturating_sub(1);
        value
    }

    /// Any expression without `WRT`.
    fn cexpr(&mut self) -> Value {
        self.nest(Self::conditional)
    }

    fn conditional(&mut self) -> Value {
        let expr = value!(self.binary(0));
        if self.tv.t_type != TOKEN_QMARK {
            return Ok(Some(expr));
        }
        self.scan()?;
        let yes = value!(self.cexpr());
        if !self.expect(TOKEN_COLON, "`?' without matching `:'")? {
            return Ok(None);
        }
        let no = value!(self.cexpr());
        Ok(Some(if is_simple(&expr) {
            if reloc_value(&expr) != 0 { yes } else { no }
        } else if is_just_unknown(&expr) {
            unknown_expr()
        } else {
            let msg = "the left-hand side of `?' must be a scalar value";
            self.cx.nonfatal(msg)?;
            expr
        }))
    }

    /// A chain of operators that bind at least this tightly.
    fn binary(&mut self, lowest: u8) -> Value {
        self.nest(|eval| eval.operators(lowest))
    }

    fn operators(&mut self, lowest: u8) -> Value {
        let mut expr = value!(self.expr6());
        loop {
            let operator = self.tv.t_type;
            let Some(level) = level(operator).filter(|level| *level >= lowest) else {
                return Ok(Some(expr));
            };
            self.scan()?;
            let right = value!(self.binary(level.saturating_add(1)));
            expr = value!(self.apply(operator, expr, right));
        }
    }

    fn apply(&mut self, operator: i32, left: Expr, right: Expr) -> Value {
        match operator {
            TOKEN_PLUS => return Ok(Some(self.add_vectors(&left, &right)?)),
            TOKEN_MINUS => {
                let right = self.scalar_mult(right, -1, false)?;
                return Ok(Some(self.add_vectors(&left, &right)?));
            }
            TOKEN_EQ | TOKEN_NE | TOKEN_LE | TOKEN_LT | TOKEN_GE | TOKEN_GT | TOKEN_LEG => {
                return self.compare(operator, &left, right);
            }
            TOKEN_MULT => return self.multiply(left, right),
            _ => {}
        }

        let scalar = is_scalar(&left) && is_scalar(&right);
        let unknown = is_just_unknown(&left) || is_just_unknown(&right);
        let (a, b) = (reloc_value(&left), reloc_value(&right));
        let logic = match operator {
            TOKEN_DBL_OR | TOKEN_OR => '|',
            TOKEN_DBL_XOR | TOKEN_XOR => '^',
            TOKEN_DBL_AND | TOKEN_AND => '&',
            TOKEN_SHL | TOKEN_SHR | TOKEN_SAR => {
                if !scalar {
                    let msg = "shift operator may only be applied to scalar values";
                    self.cx.nonfatal(msg)?;
                    return Ok(Some(left));
                }
                ' '
            }
            _ => {
                if !scalar {
                    return self.fail("division operator may only be applied to scalar values");
                }
                if !is_just_unknown(&right) && b == 0 {
                    return self.fail("division by zero");
                }
                ' '
            }
        };
        if !scalar && logic != ' ' {
            let msg = format!("`{logic}' operator may only be applied to scalar values");
            self.cx.nonfatal(msg)?;
        }
        if unknown {
            return Ok(Some(unknown_expr()));
        }
        // The processor takes only the low bits of the count.
        let count = b as u32;
        let (ua, ub) = (a as u64, b as u64);
        Ok(Some(scalarvect(match operator {
            TOKEN_DBL_OR => i64::from(a != 0 || b != 0),
            TOKEN_DBL_XOR => i64::from((a != 0) != (b != 0)),
            TOKEN_DBL_AND => i64::from(a != 0 && b != 0),
            TOKEN_OR => a | b,
            TOKEN_XOR => a ^ b,
            TOKEN_AND => a & b,
            TOKEN_SHL => a.wrapping_shl(count),
            TOKEN_SHR => ua.wrapping_shr(count) as i64,
            TOKEN_SAR => a.wrapping_shr(count),
            TOKEN_DIV => ua.checked_div(ub).unwrap_or(0) as i64,
            TOKEN_MOD => ua.checked_rem(ub).unwrap_or(0) as i64,
            // The smallest number divided by -1 stays the same.
            TOKEN_SDIV => a.checked_div(b).unwrap_or(a),
            _ => a.checked_rem(b).unwrap_or(0),
        })))
    }

    fn compare(&mut self, operator: i32, left: &[ExprTerm], right: Expr) -> Value {
        let right = self.scalar_mult(right, -1, false)?;
        let difference = self.add_vectors(left, &right)?;
        let simple = is_really_simple(&difference);
        let value = reloc_value(&difference);
        let equality = matches!(operator, TOKEN_EQ | TOKEN_NE);
        let result = if is_unknown(&difference) {
            -1
        } else if equality {
            i64::from((simple && value == 0) == (operator == TOKEN_EQ))
        } else if simple {
            ordering(operator, value)
        } else {
            let sign = match operator {
                TOKEN_LE => "<=",
                TOKEN_LT => "<",
                TOKEN_GE => ">=",
                TOKEN_GT => ">",
                _ => "<=>",
            };
            let msg = format!("`{sign}': operands differ by a non-scalar");
            self.cx.nonfatal(msg)?;
            0
        };
        // `<=>` that gives -1 is unknown too.
        Ok(Some(if result == -1 {
            unknown_expr()
        } else {
            scalarvect(result)
        }))
    }

    fn multiply(&mut self, left: Expr, right: Expr) -> Value {
        if is_simple(&left) {
            let scalar = reloc_value(&left);
            Ok(Some(self.scalar_mult(right, scalar, true)?))
        } else if is_simple(&right) {
            let scalar = reloc_value(&right);
            Ok(Some(self.scalar_mult(left, scalar, true)?))
        } else if is_just_unknown(&left) && is_just_unknown(&right) {
            Ok(Some(unknown_expr()))
        } else {
            self.fail("unable to multiply two non-scalar objects")
        }
    }

    /// The operand of a unary operator that takes only numbers.
    fn scalar_operand(&mut self, what: &str, apply: fn(i64) -> i64) -> Value {
        self.scan()?;
        let expr = value!(self.expr6());
        if is_just_unknown(&expr) {
            Ok(Some(unknown_expr()))
        } else if is_simple(&expr) {
            Ok(Some(scalarvect(apply(reloc_value(&expr)))))
        } else {
            self.fail(bfmt!(what, " may only be applied to scalar values"))
        }
    }

    fn expr6(&mut self) -> Value {
        self.deadman = self.deadman.saturating_add(1);
        if self.deadman > self.cx.limit(LIMIT_EVAL) {
            return self.fail("expression too long");
        }
        self.nest(Self::unary)
    }

    fn unary(&mut self) -> Value {
        match self.tv.t_type {
            TOKEN_MINUS => {
                self.scan()?;
                let expr = value!(self.expr6());
                Ok(Some(self.scalar_mult(expr, -1, false)?))
            }
            TOKEN_PLUS => {
                self.scan()?;
                self.expr6()
            }
            TOKEN_NOT => self.scalar_operand("`~' operator", |value| !value),
            TOKEN_BOOL_NOT => self.scalar_operand("`!' operator", |value| i64::from(value == 0)),
            TOKEN_IFUNC => {
                let function = self.tv.t_integer as i32;
                let expr = value!(self.scalar_operand("function", |value| value));
                if is_just_unknown(&expr) {
                    return Ok(Some(expr));
                }
                let value = reloc_value(&expr) as u64;
                Ok(Some(scalarvect(self.cx.eval_ifunc(value, function)?)))
            }
            TOKEN_SEG => {
                self.scan()?;
                let expr = value!(self.expr6());
                let expr = value!(self.segment_part(&expr));
                if is_unknown(&expr) && self.critical {
                    return self.fail("unable to determine segment base");
                }
                Ok(Some(expr))
            }
            TOKEN_FLOATIZE => self.floatize(),
            TOKEN_STRFUNC => self.strfunc(),
            TOKEN_LPAR => {
                self.scan()?;
                let expr = value!(self.cexpr());
                Ok(self.expect(TOKEN_RPAR, "expecting `)'")?.then_some(expr))
            }
            TOKEN_NUM | TOKEN_BRCCONST | TOKEN_STR | TOKEN_REG | TOKEN_ID | TOKEN_INSN
            | TOKEN_HERE | TOKEN_BASE | TOKEN_DECORATOR => {
                let expr = value!(self.operand());
                self.scan()?;
                Ok(Some(expr))
            }
            _ => self.fail("expression syntax error"),
        }
    }

    /// The bits of a floating-point number, at most 64 of them.
    fn floatize(&mut self) -> Value {
        let ffmt = self.tv.t_integer as i32;
        self.scan()?;
        if !self.expect(TOKEN_LPAR, "expecting `('")? {
            return Ok(None);
        }
        let minus = self.tv.t_type == TOKEN_MINUS;
        if minus || self.tv.t_type == TOKEN_PLUS {
            self.scan()?;
        }
        if self.tv.t_type != TOKEN_FLOAT {
            return self.fail("expecting floating-point number");
        }
        let bytes = value!(self.cx.float_const(&self.tv.t_charptr, minus, ffmt));
        self.scan()?;
        if !self.expect(TOKEN_RPAR, "expecting `)'")? {
            return Ok(None);
        }
        let offset = float_format(ffmt).map_or(0, |format| format.offset);
        let value = bytes
            .iter()
            .skip(offset)
            .take(8)
            .rev()
            .fold(0i64, |value, &byte| value << 8 | i64::from(byte));
        Ok(Some(scalarvect(value)))
    }

    fn operand(&mut self) -> Value {
        let number = self.tv.t_integer;
        Ok(Some(match self.tv.t_type {
            TOKEN_NUM | TOKEN_BRCCONST => scalarvect(number),
            TOKEN_STR => {
                let (value, too_long) = readstrnum(&self.tv.t_charptr);
                self.warn_length(too_long)?;
                scalarvect(value)
            }
            TOKEN_REG => {
                if let Some(hint) = &mut self.hint {
                    if hint.kind == Hint::None {
                        hint.base = number;
                        hint.kind = Hint::MakeBase;
                    }
                }
                vec![term(number as i32, 1)]
            }
            TOKEN_DECORATOR => vec![term(EXPR_RDSAE, number)],
            _ => return self.place(),
        }))
    }

    /// A symbol, `$` or `$$`.
    fn place(&mut self) -> Value {
        let token = self.tv.t_type;
        if !self.cx.location.known {
            let what = match token {
                TOKEN_HERE => "`$'",
                TOKEN_BASE => "`$$'",
                _ => "symbol references",
            };
            let msg = bfmt!(what, " not supported in preprocess-only mode");
            self.cx.nonfatal(msg)?;
            return Ok(Some(unknown_expr()));
        }
        let mut kind = EXPR_SIMPLE;
        let (segment, offset) = if matches!(token, TOKEN_HERE | TOKEN_BASE) {
            let here = if self.cx.in_absolute {
                &self.cx.absolute
            } else {
                &self.cx.location
            };
            let offset = if token == TOKEN_HERE { here.offset } else { 0 };
            (here.segment, offset)
        } else if let Some(found) = self.cx.lookup_label(&self.tv.t_charptr) {
            let (label, segment, offset) = found;
            if matches!(label, LabelType::Extern | LabelType::Required) {
                *self.opflags |= OPFLAG_EXTERN;
            }
            (segment, offset)
        } else {
            if self.critical {
                let name = &self.tv.t_charptr;
                let first = self.cx.pass <= Pass::First;
                let msg = bfmt!(
                    "symbol `",
                    self.cx.labels.local_scope(name, self.cx.cmd.tasm),
                    name,
                    "' not defined",
                    if first { " before use" } else { "" }
                );
                return self.fail(msg);
            }
            *self.opflags |= OPFLAG_FORWARD;
            kind = EXPR_UNKNOWN;
            (NO_SEG, 1)
        };
        let mut expr = vec![term(kind, offset)];
        if segment != NO_SEG {
            expr.push(term(EXPR_SEGBASE.wrapping_add(segment), 1));
        }
        Ok(Some(expr))
    }

    fn warn_length(&mut self, too_long: bool) -> Result<(), Halt> {
        if too_long {
            self.cx.warn(WARN_OTHER, "character constant too long")?;
        }
        Ok(())
    }

    /// Functions that convert strings, such as `__?utf16?__`.
    fn strfunc(&mut self) -> Value {
        let function = self.tv.t_integer as i32;
        let name = std::mem::take(&mut self.tv.t_charptr);
        self.scan()?;
        let parens = self.tv.t_type == TOKEN_LPAR;
        if parens {
            self.scan()?;
        }
        if self.tv.t_type != TOKEN_STR {
            return self.fail(bfmt!("expecting string as argument to ", name));
        }
        let Some(text) = string_transform(&self.tv.t_charptr, function) else {
            return self.fail(bfmt!("invalid input string to ", name));
        };
        let (value, too_long) = readstrnum(&text);
        if parens {
            self.scan()?;
            if self.tv.t_type != TOKEN_RPAR {
                return self.fail("expecting `)'");
            }
        }
        self.warn_length(too_long)?;
        self.scan()?;
        Ok(Some(scalarvect(value)))
    }
}
