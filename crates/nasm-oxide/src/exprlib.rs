//! Expressions as sums of terms, and questions about them.

use crate::generated::registers::REG_ENUM_LIMIT;

/// No segment, the value is absolute.
pub(crate) const NO_SEG: i32 = -1;
/// Marks a segment with a fixed address.
pub(crate) const SEG_ABS: i32 = 0x4000_0000;

// Types of terms. Smaller types are registers.

/// The place where a sum without terms ends. Only its value means something.
pub(crate) const EXPR_END: i32 = 0;
pub(crate) const EXPR_REG_END: i32 = REG_ENUM_LIMIT - 1;
/// A reference to something that is not defined yet.
pub(crate) const EXPR_UNKNOWN: i32 = EXPR_REG_END + 1;
pub(crate) const EXPR_SIMPLE: i32 = EXPR_REG_END + 2;
pub(crate) const EXPR_WRT: i32 = EXPR_REG_END + 3;
pub(crate) const EXPR_RDSAE: i32 = EXPR_REG_END + 4;
pub(crate) const EXPR_SEGBASE: i32 = EXPR_REG_END + 5;
/// The first type of a segment with a fixed address.
pub(crate) const EXPR_SEGABS: i32 = EXPR_SEGBASE + SEG_ABS;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct ExprTerm {
    pub(crate) kind: i32,
    /// How many times the term is taken.
    pub(crate) value: i64,
}

/// The terms in the order of their types. A sum without terms may have one [`EXPR_END`].
pub(crate) type Expr = Vec<ExprTerm>;

pub(crate) fn term(kind: i32, value: i64) -> ExprTerm {
    ExprTerm { kind, value }
}

pub(crate) fn scalarvect(value: i64) -> Expr {
    vec![term(EXPR_SIMPLE, value)]
}

pub(crate) fn unknown_expr() -> Expr {
    vec![term(EXPR_UNKNOWN, 1)]
}

pub(crate) fn nonzero(expr: &[ExprTerm]) -> impl Iterator<Item = &ExprTerm> {
    expr.iter()
        .filter(|term| term.value != 0 && term.kind != EXPR_END)
}

/// Whether this is a number. A segment with a fixed address may follow it.
pub(crate) fn is_simple(expr: &[ExprTerm]) -> bool {
    let mut terms = nonzero(expr);
    terms.next().is_none_or(|term| term.kind == EXPR_SIMPLE)
        && terms.next().is_none_or(|term| term.kind >= EXPR_SEGABS)
}

/// Whether this is a number and nothing else.
pub(crate) fn is_really_simple(expr: &[ExprTerm]) -> bool {
    let mut terms = nonzero(expr);
    terms.next().is_none_or(|term| term.kind == EXPR_SIMPLE) && terms.next().is_none()
}

// Parts that an expression has.

pub(crate) const EC_CONST: u32 = 1;
pub(crate) const EC_SEGABS: u32 = 2;
/// Minus the current segment.
pub(crate) const EC_SELFREL: u32 = 4;
pub(crate) const EC_SEG: u32 = 8;
pub(crate) const EC_WRT: u32 = 16;
pub(crate) const EC_SIMPLE: u32 = EC_CONST | EC_SEGABS;
pub(crate) const EC_RELOC: u32 = EC_SIMPLE | EC_SELFREL | EC_SEG | EC_WRT;
pub(crate) const EC_UNKNOWN: u32 = 32;
/// One register, taken once.
pub(crate) const EC_REGISTER: u32 = 64;
pub(crate) const EC_REGEXPR: u32 = 128;
pub(crate) const EC_COMPLEX: u32 = 256;

/// The parts of an expression. The second argument is the current segment.
pub(crate) fn expr_class(expr: &[ExprTerm], segment: i32) -> u32 {
    let mut class = 0;
    let complex_if = |bad: bool| if bad { EC_COMPLEX } else { 0 };
    for &ExprTerm { kind, value } in nonzero(expr) {
        class |= if kind < EXPR_UNKNOWN {
            if class & EC_REGISTER != 0 || value != 1 {
                EC_REGEXPR
            } else {
                EC_REGISTER
            }
        } else if kind == EXPR_UNKNOWN {
            EC_UNKNOWN
        } else if kind == EXPR_SIMPLE {
            EC_CONST
        } else if kind == EXPR_WRT {
            EC_WRT
        } else if kind < EXPR_SEGBASE {
            EC_COMPLEX
        } else if kind >= EXPR_SEGABS {
            EC_SEGABS | complex_if(class & (EC_SEG | EC_SEGABS) != 0)
        } else if value == 1 {
            EC_SEG | complex_if(class & (EC_SEG | EC_SEGABS) != 0)
        } else if value == -1 {
            let other = kind != segment.wrapping_add(EXPR_SEGBASE);
            EC_SELFREL | complex_if(other || class & EC_SELFREL != 0)
        } else {
            EC_COMPLEX
        };
    }
    class
}

/// Whether the output can store this. It is a number with at most one segment, possibly
/// relative to the current segment.
pub(crate) fn is_reloc(expr: &[ExprTerm], segment: i32) -> bool {
    expr_class(expr, segment) & !EC_RELOC == 0
}

pub(crate) fn is_unknown(expr: &[ExprTerm]) -> bool {
    nonzero(expr).any(|term| term.kind == EXPR_UNKNOWN)
}

pub(crate) fn is_just_unknown(expr: &[ExprTerm]) -> bool {
    is_unknown(expr) && nonzero(expr).all(|term| term.kind == EXPR_UNKNOWN)
}

/// The number in the expression.
pub(crate) fn reloc_value(expr: &[ExprTerm]) -> i64 {
    match nonzero(expr).next() {
        Some(term) if term.kind == EXPR_SIMPLE => term.value,
        _ => 0,
    }
}

/// The segment in the expression.
pub(crate) fn reloc_seg(expr: &[ExprTerm]) -> i32 {
    expr.iter()
        .find(|term| term.kind >= EXPR_SEGBASE && term.value == 1)
        .map_or(NO_SEG, |term| term.kind.wrapping_sub(EXPR_SEGBASE))
}

/// The segment that the expression is relative to.
pub(crate) fn reloc_wrt(expr: &[ExprTerm]) -> i32 {
    expr.iter()
        .find(|term| term.kind >= EXPR_WRT)
        .filter(|term| term.kind == EXPR_WRT)
        .map_or(NO_SEG, |term| term.value as i32)
}
