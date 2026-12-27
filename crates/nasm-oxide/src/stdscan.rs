//! Splits a line into tokens.

use crate::bytes::{Char, at, bfmt, from, skip_spaces};
use crate::ctype::{is_brcchar, is_idchar, is_idstart, is_numchar, is_numstart, skip};
use crate::error::Halt;
use crate::generated::keywords::MAX_KEYWORD;
use crate::generated::warnings::{WARN_NUMBER_DEPRECATED_HEX, WARN_PTR};
use crate::preproc::PpScan;
use crate::quote::unquote;
use crate::session::Core;
use crate::token::*;
use crate::x86::opflags::OPMASKREG;
use crate::x86::tables::{Keyword, find_keyword, is_register_class};

/// Longer names are cut.
pub(crate) const IDLEN_MAX: usize = 4096;

#[derive(Clone, Debug)]
pub(crate) struct TokenVal {
    pub(crate) t_type: i32,
    pub(crate) t_integer: i64,
    pub(crate) t_inttwo: i64,
    pub(crate) t_flag: u32,
    /// The text of a name, a floating-point number, a string or a sequence in braces.
    pub(crate) t_charptr: Vec<u8>,
    /// The offset in the line.
    pub(crate) t_start: usize,
    pub(crate) t_len: usize,
}

impl TokenVal {
    /// Tells the evaluator to read the first token.
    pub(crate) fn invalid() -> TokenVal {
        TokenVal {
            t_type: TOKEN_INVALID,
            t_integer: 0,
            t_inttwo: 0,
            t_flag: 0,
            t_charptr: Vec::new(),
            t_start: 0,
            t_len: 0,
        }
    }

    fn clear(&mut self) {
        self.t_type = TOKEN_EOS;
        self.t_integer = 0;
        self.t_inttwo = 0;
        self.t_flag = 0;
        self.t_charptr.clear();
        self.t_start = 0;
        self.t_len = 0;
    }

    pub(crate) fn apply(&mut self, keyword: Keyword) {
        self.t_type = keyword.kind;
        self.t_integer = i64::from(keyword.number);
        self.t_inttwo = i64::from(keyword.second);
        self.t_flag = keyword.flags;
    }
}

/// Finds a word written in any case.
pub(crate) fn token_hash(word: &[u8]) -> Keyword {
    let mut buffer = [0; MAX_KEYWORD];
    match buffer.get_mut(..word.len()) {
        Some(lower) => {
            lower.copy_from_slice(word);
            lower.make_ascii_lowercase();
            find_keyword(lower)
        }
        None => Keyword {
            kind: TOKEN_ID,
            second: 0,
            flags: 0,
            number: 0,
        },
    }
}

#[derive(Default)]
pub(crate) struct Scan {
    /// The line. Strings lose their quotes here when they are read.
    buffer: Vec<u8>,
    pos: usize,
    pushback: Vec<TokenVal>,
    /// The length of the text of a size, when the scanner stays in it.
    pub(crate) size: Option<usize>,
    /// The label whose special text is read now, and where the buffer starts in this text.
    pub(crate) label: Option<(usize, usize)>,
    /// The tokens of the preprocessor, while it evaluates something.
    pub(crate) tokens: Option<PpScan>,
}

/// A place to return to.
pub(crate) struct ScanState {
    pos: usize,
    pushback: Vec<TokenVal>,
}

impl Scan {
    pub(crate) fn reset(&mut self, line: &[u8]) {
        self.buffer.clear();
        self.buffer.extend_from_slice(line);
        self.pos = 0;
        self.pushback.clear();
        self.size = None;
        self.label = None;
    }

    pub(crate) fn get(&self) -> ScanState {
        ScanState {
            pos: self.pos,
            pushback: self.pushback.clone(),
        }
    }

    pub(crate) fn set(&mut self, state: ScanState) {
        self.pos = state.pos;
        self.pushback = state.pushback;
    }

    /// The offset of the next character.
    pub(crate) fn tell(&self) -> usize {
        self.pos
    }

    pub(crate) fn pushback(&mut self, token: TokenVal) {
        self.pushback.push(token);
    }

    /// The text from an offset to the end of the line.
    pub(crate) fn text(&self, start: usize) -> &[u8] {
        let rest = from(&self.buffer, start);
        let end = rest.iter().position(|byte| *byte == 0);
        rest.get(..end.unwrap_or(rest.len())).unwrap_or_default()
    }

    fn at(&self, ahead: usize) -> u8 {
        at(&self.buffer, self.pos.wrapping_add(ahead))
    }

    fn advance(&mut self, count: usize) {
        self.pos = self.pos.wrapping_add(count);
    }

    fn skip_spaces(&mut self) {
        let rest = from(&self.buffer, self.pos);
        self.advance(rest.len().wrapping_sub(skip_spaces(rest).len()));
    }

    fn skip(&mut self, class: fn(u8) -> bool) {
        self.pos = skip(&self.buffer, self.pos, class);
    }

    fn slice(&self, start: usize, end: usize) -> &[u8] {
        self.buffer.get(start..end).unwrap_or_default()
    }

    /// Reads a name. The first character is already checked.
    fn symbol(&mut self, tv: &mut TokenVal) {
        let start = self.pos;
        self.advance(1);
        self.skip(is_idchar);
        let end = self.pos.min(start.wrapping_add(IDLEN_MAX - 1));
        tv.t_charptr.extend_from_slice(self.slice(start, end));
        tv.t_type = TOKEN_ID;
    }

    fn string(&mut self, tv: &mut TokenVal) {
        let start = self.pos;
        let quote = self.at(0);
        let string = unquote(from(&self.buffer, start), 0);
        self.advance(string.end);
        tv.t_type = if self.at(0) == quote {
            self.advance(1);
            TOKEN_STR
        } else {
            TOKEN_ERRSTR
        };
        tv.t_inttwo = string.text.len() as i64;
        // A later scan from the same place sees the text without the quotes.
        let place = self.buffer.iter_mut().skip(start);
        for (to, byte) in place.zip(string.text.iter().chain(&[0])) {
            *to = *byte;
        }
        tv.t_charptr = string.text;
    }

    fn operator(&mut self) -> i32 {
        let (kind, length) = match (self.at(0), self.at(1), self.at(2)) {
            (b'>', b'>', b'>') => (TOKEN_SAR, 3),
            (b'>', b'>', _) => (TOKEN_SHR, 2),
            (b'<', b'<', b'<') => (TOKEN_SHL, 3),
            (b'<', b'<', _) => (TOKEN_SHL, 2),
            (b'/', b'/', _) => (TOKEN_SDIV, 2),
            (b'%', b'%', _) => (TOKEN_SMOD, 2),
            (b'=', b'=', _) => (TOKEN_EQ, 2),
            (b'<', b'>', _) | (b'!', b'=', _) => (TOKEN_NE, 2),
            (b'<', b'=', b'>') => (TOKEN_LEG, 3),
            (b'<', b'=', _) => (TOKEN_LE, 2),
            (b'>', b'=', _) => (TOKEN_GE, 2),
            (b'&', b'&', _) => (TOKEN_DBL_AND, 2),
            (b'^', b'^', _) => (TOKEN_DBL_XOR, 2),
            (b'|', b'|', _) => (TOKEN_DBL_OR, 2),
            (byte, ..) => (i32::from(byte), 1),
        };
        self.advance(length);
        kind
    }
}

impl Core<'_> {
    /// Reads the next token.
    pub(crate) fn stdscan(&mut self, tv: &mut TokenVal) -> Result<(), Halt> {
        if let Some(token) = self.scan.pushback.pop() {
            *tv = token;
            return Ok(());
        }
        tv.clear();
        if let Some(scan) = self.scan.tokens {
            return self.ppscan(scan, tv);
        }
        self.scan.skip_spaces();
        let start = self.scan.pos;
        tv.t_start = start;
        if self.scan.at(0) != 0 {
            self.stdscan_token(tv)?;
            tv.t_len = self.scan.pos.wrapping_sub(start);
        }
        Ok(())
    }

    fn stdscan_token(&mut self, tv: &mut TokenVal) -> Result<(), Halt> {
        let first = self.scan.at(0);
        let next = self.scan.at(1);
        if is_idstart(first) {
            self.scan.symbol(tv);
            if tv.t_charptr.len() <= MAX_KEYWORD {
                tv.apply(token_hash(&tv.t_charptr));
                if tv.t_flag & TFLAG_WARN != 0 {
                    let msg = bfmt!("`", tv.t_charptr, "' is not a NASM keyword");
                    self.warn(WARN_PTR, msg)?;
                }
                if tv.t_flag & TFLAG_BRC != 0 {
                    // It means something only in braces.
                    tv.t_type = TOKEN_ID;
                }
            }
        } else if first == b'$' && (!self.globl.dollarhex || !next.is_ascii_digit()) {
            self.scan.advance(1);
            if next == b'$' && !is_idchar(self.scan.at(1)) {
                self.scan.advance(1);
                tv.t_type = TOKEN_BASE;
            } else if is_idchar(next) {
                self.scan.symbol(tv);
            } else {
                tv.t_type = TOKEN_HERE;
            }
        } else if is_numstart(first) {
            self.number(tv)?;
        } else {
            match first {
                b'\'' | b'"' | b'`' => {
                    self.scan.string(tv);
                    self.update_label_text(tv.t_start);
                }
                b'{' => self.braces(tv)?,
                // A comment ends the line.
                b';' => tv.t_type = TOKEN_EOS,
                _ => tv.t_type = self.scan.operator(),
            }
        }
        Ok(())
    }

    fn number(&mut self, tv: &mut TokenVal) -> Result<(), Halt> {
        let start = self.scan.pos;
        let (mut is_hex, mut is_float, mut has_e) = (false, false, false);
        if self.scan.at(0) == b'$' {
            self.scan.advance(1);
            is_hex = true;
            self.warn_dollar_hex()?;
        }
        loop {
            let signed = matches!(self.scan.at(1), b'+' | b'-');
            match self.scan.at(0) {
                b'e' | b'E' if !is_hex => {
                    has_e = true;
                    if signed {
                        is_float = true;
                        self.scan.advance(1);
                    }
                }
                b'h' | b'H' | b'x' | b'X' => is_hex = true,
                b'p' | b'P' => {
                    is_float = true;
                    if signed {
                        self.scan.advance(1);
                    }
                }
                b'.' => is_float = true,
                byte if is_numchar(byte) => {}
                _ => break,
            }
            self.scan.advance(1);
        }
        let text = self.scan.slice(start, self.scan.pos).to_vec();
        if is_float || has_e && !is_hex {
            tv.t_charptr = text;
            tv.t_type = TOKEN_FLOAT;
            return Ok(());
        }
        tv.t_type = match self.readnum(&text)? {
            Some(value) => {
                tv.t_integer = value;
                TOKEN_NUM
            }
            None => TOKEN_ERRNUM,
        };
        Ok(())
    }

    pub(crate) fn warn_dollar_hex(&mut self) -> Result<(), Halt> {
        self.warn(
            WARN_NUMBER_DEPRECATED_HEX,
            "$ prefix for hexadecimal is deprecated",
        )
    }

    /// Reads a word in braces, or a list like `{dfv=of,cf}`.
    fn braces(&mut self, tv: &mut TokenVal) -> Result<(), Halt> {
        let start = self.scan.pos;
        self.scan.advance(1);
        self.scan.skip_spaces();
        let mut word = self.scan.pos;
        self.scan.skip(is_brcchar);
        let mut end = self.scan.pos;
        self.scan.skip_spaces();
        let mut prefix = Vec::new();
        if word != end && self.scan.at(0) == b'=' {
            prefix = bfmt!(self.scan.slice(word, end), "=");
            self.scan.advance(1);
            // The first word after the prefix is empty.
            word = self.scan.pos;
            end = word;
        }
        // The search stops at the brace, a long line may have thousands of them.
        let rest = from(&self.scan.buffer, self.scan.pos);
        let close = rest.iter().position(|byte| matches!(byte, b'}' | 0));
        let Some(close) = close.filter(|close| at(rest, *close) == b'}') else {
            tv.t_type = TOKEN_INVALID;
            return self.nonfatal("unterminated braces at end of line");
        };
        let close = self.scan.pos.wrapping_add(close).wrapping_add(1);

        let (mut integer, mut inttwo) = (0, 0);
        let mut first = true;
        loop {
            let name = bfmt!(prefix, self.scan.slice(word, end));
            tv.apply(token_hash(&name));
            if tv.t_flag & TFLAG_BRC_ANY == 0 {
                tv.t_type = TOKEN_INVALID;
                self.nonfatal(bfmt!("`{", name, "}' is not a valid brace token"))?;
                break;
            }
            if tv.t_type == TOKEN_REG && is_register_class(OPMASKREG, tv.t_integer as i32) {
                tv.t_type = TOKEN_OPMASK;
            }
            if tv.t_flag & TFLAG_ORBIT != 0 {
                integer |= tv.t_integer;
                inttwo |= tv.t_inttwo;
            } else {
                integer = tv.t_integer;
                inttwo = tv.t_inttwo;
            }
            self.scan.skip_spaces();
            let next = self.scan.at(0);
            if next == b'}' {
                break;
            }
            if prefix.is_empty() || !(next == b',' || first && is_brcchar(next)) {
                tv.t_type = TOKEN_INVALID;
                let msg = bfmt!("invalid character `", Char(next), "' in brace sequence");
                self.nonfatal(msg)?;
                break;
            }
            if next == b',' {
                self.scan.advance(1);
                self.scan.skip_spaces();
            }
            word = self.scan.pos;
            self.scan.skip(is_brcchar);
            end = self.scan.pos;
            first = false;
        }
        tv.t_charptr = self.scan.slice(start, close).to_vec();
        self.scan.pos = close;
        tv.t_integer = integer;
        tv.t_inttwo = inttwo;
        Ok(())
    }
}
