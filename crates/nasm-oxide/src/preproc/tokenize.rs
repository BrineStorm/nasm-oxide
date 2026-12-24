//! Splits a line into tokens and puts it together again.

use super::tok::{List, TokId};
use crate::bytes::{Char, at, bfmt, from, is_space, upto};
use crate::ctype::{is_idchar, is_idstart, is_numchar, is_numstart, skip};
use crate::error::Halt;
use crate::exprlib::Expr;
use crate::generated::warnings::*;
use crate::quote::{BADCTL, quote, skip_string, unquote};
use crate::session::Core;
use crate::stdscan::{TokenVal, token_hash};
use crate::token::*;

/// The tokens that the evaluator reads.
#[derive(Clone, Copy, Debug)]
pub(crate) struct PpScan {
    list: List,
    count: usize,
}

fn is_digit(byte: u8) -> bool {
    byte.is_ascii_digit()
}

fn is_quote(byte: u8) -> bool {
    matches!(byte, b'\'' | b'"' | b'`')
}

/// The offset of the closing quote, or of the end of the line.
fn string_end(line: &[u8], start: usize) -> usize {
    start.wrapping_add(skip_string(from(line, start)).unwrap_or(0))
}

/// Tells what a construct with a percent sign is. The text has its first character replaced
/// when it was in braces.
fn classify(text: &[u8]) -> i32 {
    let len = text.len();
    match at(text, 1) {
        b'+' if len == 2 => TOKEN_PASTE,
        b'+' | b'-' | b':' => TOKEN_MMACRO_PARAM,
        b'?' if len == 2 => TOKEN_PREPROC_Q,
        b'?' if len == 3 && at(text, 2) == b'?' => TOKEN_PREPROC_QQ,
        b'?' => TOKEN_PREPROC_ID,
        b'*' if len == 3 && at(text, 2) == b'?' => TOKEN_PREPROC_SQ,
        b'*' if len == 4 && from(text, 2) == b"??" => TOKEN_PREPROC_SQQ,
        b'*' => TOKEN_OTHER,
        b'!' if len > 2 => TOKEN_ENVIRON,
        b'%' if len == 2 => TOKEN_SMOD,
        b'%' => TOKEN_LOCAL_SYMBOL,
        b'$' if len > 2 => TOKEN_LOCAL_MACRO,
        b'!' | b'$' => TOKEN_OTHER,
        b',' if len == 2 => TOKEN_COND_COMMA,
        b',' | b'\'' | b'"' | b'`' => TOKEN_PREPROC_ID,
        c if is_digit(c) => TOKEN_MMACRO_PARAM,
        c if is_idchar(c) || len > 2 => TOKEN_PREPROC_ID,
        _ => TOKEN_OTHER,
    }
}

/// The end of a number and whether it is a floating-point one.
fn number_end(line: &[u8], start: usize) -> (usize, bool) {
    let mut p = start;
    let mut is_hex = false;
    let mut is_float = false;
    let mut has_e = false;
    if at(line, p) == b'$' {
        p = p.wrapping_add(1);
        is_hex = true;
    }
    loop {
        let c = at(line, p);
        let next = p.wrapping_add(1);
        let sign = usize::from(matches!(at(line, next), b'+' | b'-'));
        match c {
            b'e' | b'E' if !is_hex => {
                has_e = true;
                is_float |= sign != 0;
                p = next.wrapping_add(sign);
            }
            b'H' | b'h' | b'X' | b'x' => {
                is_hex = true;
                p = next;
            }
            b'P' | b'p' => {
                is_float = true;
                p = next.wrapping_add(sign);
            }
            c if is_numchar(c) => p = next,
            b'.' => {
                let after = skip(line, next, |c| c == b'_');
                let r = at(line, after);
                if is_digit(r)
                    || (is_hex && r.is_ascii_hexdigit())
                    || (!is_hex && matches!(r, b'e' | b'E'))
                    || matches!(r, b'p' | b'P')
                {
                    p = after;
                    is_float = true;
                } else {
                    break;
                }
            }
            _ => break,
        }
    }
    (p, is_float || (has_e && !is_hex))
}

/// The type and the length of an operator.
fn operator(rest: &[u8]) -> (i32, usize) {
    match (at(rest, 0), at(rest, 1), at(rest, 2)) {
        (b'>', b'>', b'>') => (TOKEN_SAR, 3),
        (b'>', b'>', _) => (TOKEN_SHR, 2),
        (b'>', b'=', _) => (TOKEN_GE, 2),
        (b'<', b'<', b'<') => (TOKEN_SHL, 3),
        (b'<', b'<', _) => (TOKEN_SHL, 2),
        (b'<', b'=', b'>') => (TOKEN_LEG, 3),
        (b'<', b'=', _) => (TOKEN_LE, 2),
        (b'<', b'>', _) | (b'!', b'=', _) => (TOKEN_NE, 2),
        (b'/', b'/', _) => (TOKEN_SDIV, 2),
        (b'=', b'=', _) => (TOKEN_EQ, 2),
        (b'&', b'&', _) => (TOKEN_DBL_AND, 2),
        (b'|', b'|', _) => (TOKEN_DBL_OR, 2),
        (b'^', b'^', _) => (TOKEN_DBL_XOR, 2),
        (c, _, _) => (i32::from(c), 1),
    }
}

impl Core<'_> {
    pub(crate) fn tokenize(&mut self, line: &[u8]) -> Result<List, Halt> {
        let head = self.tk.anchor(None);
        let mut tail = head;
        let mut pos = 0usize;
        while at(line, pos) != 0 {
            let first = at(line, pos);
            let second = at(line, pos.wrapping_add(1));
            let kind;
            let next;
            let mut text = None;
            if first == b'%' {
                let (end, token, body) = self.percent(line, pos)?;
                if !body.is_empty() {
                    let token = self.tk.new_token(None, token, &body);
                    self.tk.set_next(tail, Some(token));
                    tail = token;
                }
                pos = end;
                continue;
            } else if first == b'?' && !is_idchar(second) {
                kind = TOKEN_QMARK;
                next = pos.wrapping_add(1);
            } else if is_idstart(first)
                || (first == b'$'
                    && is_idchar(second)
                    && (second != b'$' || is_idchar(at(line, pos.wrapping_add(2))))
                    && (!self.globl.dollarhex || !is_digit(second)))
            {
                kind = TOKEN_ID;
                next = skip(line, pos.wrapping_add(1), is_idchar);
            } else if is_quote(first) {
                let end = string_end(line, pos);
                if at(line, end) != 0 {
                    kind = TOKEN_STR;
                    next = end.wrapping_add(1);
                } else {
                    let msg = bfmt!("unterminated string (missing `", Char(first), "')");
                    self.warn(WARN_PP_OPEN_STRING, msg)?;
                    kind = TOKEN_ERRSTR;
                    next = end;
                }
            } else if first == b'$' && second == b'$' {
                kind = TOKEN_BASE;
                next = pos.wrapping_add(2);
            } else if is_numstart(first) {
                let (end, is_float) = number_end(line, pos);
                next = end;
                kind = if first == b'$' && end == pos.wrapping_add(1) {
                    TOKEN_HERE
                } else if is_float {
                    TOKEN_FLOAT
                } else {
                    TOKEN_NUM
                };
            } else if is_space(first) {
                next = skip(line, pos, is_space);
                if matches!(at(line, next), 0 | b';') {
                    break;
                }
                kind = TOKEN_WHITESPACE;
                text = Some(b" ".as_slice());
            } else if first == b';' {
                break;
            } else {
                let (token, len) = operator(from(line, pos));
                kind = token;
                next = pos.wrapping_add(len);
            }
            let text = text.unwrap_or_else(|| line.get(pos..next).unwrap_or_default());
            let token = self.tk.new_token(None, kind, text);
            self.tk.set_next(tail, Some(token));
            tail = token;
            pos = next;
        }
        Ok(self.tk.unanchor(head))
    }

    /// Reads a construct that starts with a percent sign. Returns its end, type and text.
    fn percent(&mut self, line: &[u8], start: usize) -> Result<(usize, i32, Vec<u8>), Halt> {
        let mut p = start.wrapping_add(1);
        let c = at(line, p);
        let next = at(line, p.wrapping_add(1));
        // Where the text ends, if that is not where the construct ends.
        let mut end = None;
        let mut begin = start;
        if c == b'+' && !is_digit(next) {
            p = p.wrapping_add(1);
        } else if is_digit(c) || (matches!(c, b'-' | b'+') && is_digit(next)) {
            p = skip(line, p.wrapping_add(1), is_digit);
        } else if matches!(c, b'{' | b'[') {
            let close = c.wrapping_add(2);
            begin = begin.wrapping_add(usize::from(c == b'{'));
            p = p.wrapping_add(1);
            let mut level = 1u32;
            while level != 0 {
                let byte = at(line, p);
                if byte == c {
                    level = level.wrapping_add(1);
                } else if byte == close {
                    level = level.wrapping_sub(1);
                } else if is_quote(byte) {
                    p = string_end(line, p);
                }
                if at(line, p) == 0 {
                    #[rustfmt::skip]
                    let msg = bfmt!(
                        "unterminated %", Char(c), "...", Char(close),
                        " construct (missing `", Char(close), "')",
                    );
                    self.warn(WARN_PP_OPEN_BRACKETS, msg)?;
                    break;
                }
                p = p.wrapping_add(1);
            }
            end = Some(p.wrapping_sub(usize::from(level == 0)));
        } else if c == b'?' {
            p = p.wrapping_add(if next == b'?' { 2 } else { 1 });
        } else if c == b'*' && next == b'?' {
            p = p.wrapping_add(2);
            if at(line, p) == b'?' {
                p = p.wrapping_add(1);
            }
        } else if c == b'!' {
            p = p.wrapping_add(1);
            if is_idchar(next) {
                p = skip(line, p, is_idchar);
            } else if is_quote(next) {
                p = string_end(line, p);
                if at(line, p) != 0 {
                    p = p.wrapping_add(1);
                } else {
                    self.nonfatal("unterminated %! string")?;
                }
            }
        } else if c == b',' {
            p = p.wrapping_add(1);
        } else if is_idchar(c) || (c == b'%' && is_idchar(next)) {
            p = skip(line, p.wrapping_add(1), is_idchar);
        } else if c == b'%' {
            p = p.wrapping_add(1);
        }
        let body = line.get(begin..end.unwrap_or(p)).unwrap_or_default();
        if body.len() < 2 {
            if at(line, begin) == b'{' {
                let msg = "empty %{} construct expands to the % operator";
                self.warn(WARN_PP_EMPTY_BRACES, msg)?;
            }
            return Ok((p, TOKEN_MOD, b"%".to_vec()));
        }
        // Braces around brackets, as in `%{[name]}`, mean the same.
        if at(body, 1) == b'[' {
            return Ok((p, TOKEN_INDIRECT, from(body, 2).to_vec()));
        }
        let mut body = body.to_vec();
        if let Some(first) = body.first_mut() {
            *first = b'%';
        }
        Ok((p, classify(&body), body))
    }

    /// Puts tokens together. This also replaces environment variables, and names of local macros
    /// if `locals` is set.
    pub(crate) fn detoken(&mut self, list: List, locals: bool) -> Result<Vec<u8>, Halt> {
        let mut line = Vec::new();
        let mut next = list;
        while let Some(token) = next {
            next = self.tk.next(token);
            match self.tk.kind(token) {
                TOKEN_ENVIRON => {
                    let value = self.pp_getenv(token, true)?.unwrap_or_default();
                    self.tk.set_text(token, &value);
                    self.tk.set_kind(token, TOKEN_NAKED_STR);
                }
                TOKEN_LOCAL_MACRO | TOKEN_LOCAL_SYMBOL if locals => {
                    let name = self.tk.text(token).to_vec();
                    if let Some((context, tail)) = self.get_ctx(&name)? {
                        let number = self.pp.contexts.get(context).map_or(0, |c| c.number);
                        let text = bfmt!("..@", number, ".", tail);
                        self.tk.set_text(token, &text);
                        self.tk.set_kind(token, TOKEN_ID);
                    }
                }
                TOKEN_INDIRECT => {
                    line.extend_from_slice(b"%[");
                    line.extend_from_slice(self.tk.text(token));
                    line.push(b']');
                    continue;
                }
                _ => {}
            }
            line.extend_from_slice(self.tk.text(token));
        }
        // The text ends at a null byte.
        let end = line.iter().position(|&byte| byte == 0);
        line.truncate(end.unwrap_or(line.len()));
        Ok(line)
    }

    /// The value of the environment variable that a token names.
    pub(crate) fn pp_getenv(&mut self, token: TokId, warn: bool) -> Result<Option<Vec<u8>>, Halt> {
        let text = self.tk.text(token);
        let (name, quoted) = match self.tk.kind(token) {
            TOKEN_ENVIRON => {
                let name = from(text, 2);
                (name.to_vec(), is_quote(at(name, 0)))
            }
            TOKEN_STR => (text.to_vec(), true),
            TOKEN_INTERNAL_STR | TOKEN_NAKED_STR | TOKEN_ID => (text.to_vec(), false),
            _ => return Ok(None),
        };
        let name = if quoted {
            self.unquote_cstr(&name)?
        } else {
            name
        };
        let value = self.host.getenv(&name);
        if warn && value.is_none() {
            let msg = bfmt!("nonexistent environment variable `", name, "'");
            self.warn(WARN_PP_ENVIRONMENT, msg)?;
        }
        Ok(value)
    }

    fn unquote_cstr(&mut self, text: &[u8]) -> Result<Vec<u8>, Halt> {
        let string = unquote(text, BADCTL);
        if string.bad_control {
            self.nonfatal("control character in string not allowed here")?;
        }
        Ok(string.text)
    }

    /// Removes the quotes of a string.
    pub(crate) fn unquote_token(&mut self, token: TokId) {
        if self.tk.is(token, TOKEN_STR) {
            let text = unquote(self.tk.text(token), 0).text;
            self.tk.set_text(token, &text);
            self.tk.set_kind(token, TOKEN_INTERNAL_STR);
        }
    }

    /// Like [`Core::unquote_token`] for places where control characters are an error.
    pub(crate) fn unquote_token_cstr(&mut self, token: TokId) -> Result<(), Halt> {
        if self.tk.is(token, TOKEN_STR) {
            let text = self.tk.text(token).to_vec();
            let text = self.unquote_cstr(&text)?;
            self.tk.set_text(token, &text);
            self.tk.set_kind(token, TOKEN_INTERNAL_STR);
        }
        Ok(())
    }

    pub(crate) fn quote_any_token(&mut self, token: TokId) {
        let text = quote(self.tk.text(token));
        self.tk.set_text(token, &text);
        self.tk.set_kind(token, TOKEN_STR);
    }

    pub(crate) fn quote_token(&mut self, token: TokId) {
        if self.tk.is(token, TOKEN_INTERNAL_STR) {
            self.quote_any_token(token);
        }
    }

    /// Reads an expression from tokens. Returns it with the first token after it.
    pub(crate) fn pp_evaluate(
        &mut self,
        list: List,
        count: usize,
        tv: &mut TokenVal,
    ) -> Result<(Option<Expr>, List), Halt> {
        self.scan.tokens = Some(PpScan { list, count });
        let result = self.evaluate_plain(tv);
        let rest = self.scan.tokens.take().and_then(|scan| scan.list);
        Ok((result?, rest))
    }

    pub(crate) fn ppscan(&mut self, mut scan: PpScan, tv: &mut TokenVal) -> Result<(), Halt> {
        let token = loop {
            match scan.list {
                Some(token) if scan.count > 0 => {
                    scan.count = scan.count.wrapping_sub(1);
                    scan.list = self.tk.next(token);
                    if !self.tk.white(token) {
                        break Some(token);
                    }
                }
                _ => break None,
            }
        };
        let Some(token) = token else {
            self.scan.tokens = Some(PpScan {
                list: None,
                count: 0,
            });
            tv.t_type = TOKEN_EOS;
            return Ok(());
        };
        self.scan.tokens = Some(scan);
        let text = self.tk.text(token);
        tv.t_start = 0;
        tv.t_len = text.len();
        tv.t_charptr.clear();
        tv.t_charptr.extend_from_slice(text);
        tv.t_type = self.tk.kind(token);
        match tv.t_type {
            TOKEN_ID if at(text, 0) == b'$' => {
                tv.t_charptr.remove(0);
            }
            TOKEN_ID => tv.apply(token_hash(text)),
            TOKEN_NUM => {
                let text = text.to_vec();
                if at(&text, 0) == b'$' {
                    self.warn_dollar_hex()?;
                }
                match self.readnum(&text)? {
                    Some(value) => tv.t_integer = value,
                    None => tv.t_type = TOKEN_ERRNUM,
                }
            }
            TOKEN_STR | TOKEN_INTERNAL_STR | TOKEN_NAKED_STR => {
                self.unquote_token(token);
                tv.t_charptr = self.tk.text(token).to_vec();
                tv.t_inttwo = i64::try_from(tv.t_charptr.len()).unwrap_or(i64::MAX);
                tv.t_type = TOKEN_STR;
            }
            _ => {}
        }
        Ok(())
    }
}

/// The part of a name before the first zero byte, as C sees it.
pub(crate) fn c_str(text: &[u8]) -> &[u8] {
    let end = text.iter().position(|&byte| byte == 0);
    upto(text, end.unwrap_or(text.len()))
}
