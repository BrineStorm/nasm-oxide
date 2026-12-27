//! Quoted strings and names of files for makefiles.

use crate::bytes::{at, bfmt, upto};

/// Quotes a string in the way that changes it least.
pub(crate) fn quote(text: &[u8]) -> Vec<u8> {
    let plain = text.iter().all(|byte| matches!(byte, b' '..=b'~'));
    if plain && !text.contains(&b'\'') {
        return bfmt!("'", text, "'");
    }
    if plain && !text.contains(&b'"') {
        return bfmt!("\"", text, "\"");
    }
    let mut out = vec![b'`'];
    for (offset, &byte) in text.iter().enumerate() {
        let escape = match byte {
            b'`' | b'\\' => byte,
            0x07 => b'a',
            0x08 => b'b',
            0x09 => b't',
            0x0a => b'n',
            0x0b => b'v',
            0x0c => b'f',
            0x0d => b'r',
            0x1b => b'e',
            b' '..=b'~' => {
                out.push(byte);
                continue;
            }
            _ => {
                // A digit that follows needs the full form.
                let next = at(text, offset.wrapping_add(1));
                let octal = if matches!(next, b'0'..=b'7') {
                    format!("\\{byte:03o}")
                } else {
                    format!("\\{byte:o}")
                };
                out.extend(octal.bytes());
                continue;
            }
        };
        out.extend([b'\\', escape]);
    }
    out.push(b'`');
    out
}

/// Quotes the name of a file for `%line` when it needs that.
pub(crate) fn quote_filename(name: &[u8]) -> Vec<u8> {
    let (Some(&first), Some(&last)) = (name.first(), name.last()) else {
        return b"\"\"".to_vec();
    };
    let edge = |byte: u8| byte <= b' ' || matches!(byte, b'\'' | b'"' | b'`');
    let control = name.iter().any(|byte| *byte < b' ');
    if edge(first) || edge(last) || control || name.windows(2).any(|pair| pair == b"  ") {
        return quote(name);
    }
    name.to_vec()
}

/// Makes a name safe for the usual kinds of `make`.
pub(crate) fn quote_for_pmake(name: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    let mut backslashes = 0;
    for &byte in name {
        match byte {
            b' ' | b'\t' => {
                out.extend(std::iter::repeat_n(b'\\', backslashes));
                out.push(b'\\');
            }
            b'$' => out.push(b'$'),
            b'#' => out.push(b'\\'),
            _ => {}
        }
        out.push(byte);
        backslashes = match byte {
            b'\\' => backslashes.saturating_add(1),
            _ => 0,
        };
    }
    out.extend(std::iter::repeat_n(b'\\', backslashes));
    out
}

/// Makes a name safe for the `wmake` of Watcom.
pub(crate) fn quote_for_wmake(name: &[u8]) -> Vec<u8> {
    let quote = name
        .iter()
        .any(|byte| matches!(byte, b' ' | b'\t' | b'&' | b'"'));
    let mark = if quote { "\"" } else { "" };
    let mut out = Vec::new();
    for &byte in name {
        match byte {
            b'$' | b'#' => out.push(b'$'),
            b'"' => out.push(b'"'),
            _ => {}
        }
        out.push(byte);
    }
    bfmt!(mark, out, mark)
}

/// A string without its quotes.
pub(crate) struct Unquoted {
    pub(crate) text: Vec<u8>,
    /// The offset of the closing quote, or of the end if there is none.
    pub(crate) end: usize,
    /// Whether there were forbidden control characters. The text stops before the first one.
    pub(crate) bad_control: bool,
}

/// Control characters that do not fit into a C string.
pub(crate) const BADCTL: u32 = !(1 << 0x07 | 1 << 0x08 | 1 << 0x1b | 1 << 0x09);

struct Output {
    text: Vec<u8>,
    seen: u32,
    forbidden: u32,
}

impl Output {
    fn emit(&mut self, byte: u8) {
        if byte < 32 {
            self.seen |= 1u32.wrapping_shl(u32::from(byte));
        }
        if self.seen & self.forbidden == 0 {
            self.text.push(byte);
        }
    }

    /// Values above the range of Unicode take up to six bytes.
    fn emit_utf8(&mut self, value: u32) {
        let part = |shift: u32| (value.wrapping_shr(shift) & 0x3f) as u8 | 0x80;
        let top = |shift: u32| value.wrapping_shr(shift) as u8;
        match value {
            0..=0x7f => self.emit(top(0)),
            0x80..=0x7ff => {
                self.emit(0xc0 | top(6));
                self.emit(part(0));
            }
            0x800..=0xffff => {
                self.emit(0xe0 | top(12));
                self.emit(part(6));
                self.emit(part(0));
            }
            0x1_0000..=0x1f_ffff => {
                self.emit(0xf0 | top(18));
                self.emit(part(12));
                self.emit(part(6));
                self.emit(part(0));
            }
            0x20_0000..=0x3ff_ffff => {
                self.emit(0xf8 | top(24));
                self.emit(part(18));
                self.emit(part(12));
                self.emit(part(6));
                self.emit(part(0));
            }
            _ => {
                self.emit(0xfcu8.wrapping_add(top(30)));
                self.emit(part(24));
                self.emit(part(18));
                self.emit(part(12));
                self.emit(part(6));
                self.emit(part(0));
            }
        }
    }
}

/// Reads the string at the start of a text. A text without a quote stays as it is. The mask has
/// a bit for every control character that is forbidden.
pub(crate) fn unquote(text: &[u8], forbidden: u32) -> Unquoted {
    unquote_with(text, forbidden, b'`')
}

/// Reads a string where only the quote `start` has escapes. A string in backquotes stays as it
/// is with another one.
pub(crate) fn unquote_with(text: &[u8], forbidden: u32, start: u8) -> Unquoted {
    let mut out = Output {
        text: Vec::new(),
        seen: 0,
        forbidden,
    };
    let quote = at(text, 0);
    let end = match quote {
        quote if quote == start => unescape(text, start, &mut out),
        b'\'' | b'"' => {
            let end = skip_string(text).unwrap_or(text.len());
            for &byte in text.get(1..end).unwrap_or_default() {
                out.emit(byte);
            }
            end
        }
        _ => {
            let end = text.iter().position(|byte| *byte == 0);
            let end = end.unwrap_or(text.len());
            for &byte in upto(text, end) {
                out.emit(byte);
            }
            end
        }
    };
    Unquoted {
        text: out.text,
        end,
        bad_control: out.seen & forbidden != 0,
    }
}

/// Reads a string with escapes and returns the offset of its end.
fn unescape(text: &[u8], quote: u8, out: &mut Output) -> usize {
    let mut pos = 1usize;
    loop {
        let byte = at(text, pos);
        match byte {
            b'\\' => pos = escape(text, pos.wrapping_add(1), out),
            0 => return pos,
            _ if byte == quote => return pos,
            _ => {
                out.emit(byte);
                pos = pos.wrapping_add(1);
            }
        }
    }
}

/// Reads what follows a backslash and returns the offset after it. After a bad sequence only the
/// backslash is skipped.
fn escape(text: &[u8], start: usize, out: &mut Output) -> usize {
    let letter = at(text, start);
    let next = start.wrapping_add(1);
    let (base, digits, first) = match letter {
        b'^' => {
            let byte = match at(text, next) {
                0 => return start,
                b'?' => 0x7f,
                byte => byte & 0x9f,
            };
            out.emit(byte);
            return next.wrapping_add(1);
        }
        b'u' => (16, 4, next),
        b'U' => (16, 8, next),
        b'x' | b'X' => (16, 2, next),
        b'd' => (10, 3, next),
        b'0'..=b'7' => (8, 3, start),
        b'o' => (8, 3, next),
        0 => {
            out.emit(b'\\');
            return start;
        }
        _ => {
            out.emit(match letter {
                b'a' => 0x07,
                b'b' => 0x08,
                b'e' => 0x1b,
                b'f' => 0x0c,
                b'n' => 0x0a,
                b'r' => 0x0d,
                b't' => 0x09,
                b'v' => 0x0b,
                letter => letter,
            });
            return next;
        }
    };
    let braced = at(text, first) == b'{';
    let (first, limit) = if braced {
        (first.wrapping_add(1), usize::MAX)
    } else {
        (first, digits)
    };
    let mut value = 0u64;
    let mut pos = first;
    while pos.wrapping_sub(first) < limit {
        let Some(digit) = char::from(at(text, pos)).to_digit(base) else {
            break;
        };
        value = value
            .wrapping_mul(u64::from(base))
            .wrapping_add(u64::from(digit));
        pos = pos.wrapping_add(1);
    }
    if braced {
        if at(text, pos) != b'}' {
            return start;
        }
        pos = pos.wrapping_add(1);
    } else if pos == first {
        return start;
    }
    if letter.eq_ignore_ascii_case(&b'u') {
        out.emit_utf8(value as u32);
    } else {
        out.emit(value as u8);
    }
    pos
}

/// The offset of the closing quote, or of the end if there is none. A text that does not start
/// with a quote gives nothing.
pub(crate) fn skip_string(text: &[u8]) -> Option<usize> {
    let quote = at(text, 0);
    if !matches!(quote, b'\'' | b'"' | b'`') {
        return None;
    }
    let mut pos = 1usize;
    loop {
        let byte = at(text, pos);
        if byte == 0 || byte == quote {
            return Some(pos);
        }
        pos = pos.wrapping_add(1);
        if quote == b'`' && byte == b'\\' {
            if at(text, pos) == b'^' {
                pos = pos.wrapping_add(1);
            }
            if at(text, pos) != 0 {
                pos = pos.wrapping_add(1);
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn quotes() {
        assert_eq!(quote(b"a"), b"'a'");
        assert_eq!(quote(b"it's"), b"\"it's\"");
        assert_eq!(quote(b"'\"`\\"), b"`'\"\\`\\\\`");
        assert_eq!(quote(b"\n\x011\x01x\xff"), b"`\\n\\0011\\1x\\377`");
    }

    #[test]
    fn names() {
        assert_eq!(quote_filename(b"a b"), b"a b");
        assert_eq!(quote_filename(b"a  b"), b"'a  b'");
        assert_eq!(quote_filename(b""), b"\"\"");
        assert_eq!(quote_for_pmake(b"a\\ $#b\\"), b"a\\\\\\ $$\\#b\\\\");
        assert_eq!(quote_for_wmake(b"a b$"), b"\"a b$$\"");
    }

    fn plain(text: &[u8]) -> (Vec<u8>, usize) {
        let result = unquote(text, 0);
        assert_eq!(skip_string(text).unwrap_or(result.end), result.end);
        (result.text, result.end)
    }

    #[test]
    fn unquoting() {
        assert_eq!(plain(b"'a\\n'b"), (b"a\\n".to_vec(), 4));
        assert_eq!(plain(b"\"it's\""), (b"it's".to_vec(), 5));
        assert_eq!(plain(b"'open"), (b"open".to_vec(), 5));
        assert_eq!(plain(b"word"), (b"word".to_vec(), 4));
        assert_eq!(
            plain(b"`\\a\\b\\t\\n\\v\\f\\r\\e\\`\\\\\\'`").0,
            b"\x07\x08\t\n\x0b\x0c\r\x1b`\\'"
        );
        assert_eq!(plain(b"`\\x41\\x4g\\1019\\o101\\d0651`").0, b"A\x04gA9AA1");
        assert_eq!(plain(b"`\\x{0041}\\d{65}\\x{}\\x{41`").0, b"AA\0x{41");
        assert_eq!(plain(b"`\\xg\\u\\8\\^a\\^?`").0, b"xgu8\x01\x7f");
        assert_eq!(
            plain("`\\u00e9\\u20ac\\U0001f600`".as_bytes()).0,
            "é€😀".as_bytes()
        );
        assert_eq!(plain(b"`\\U7fffffff`").0, b"\xfd\xbf\xbf\xbf\xbf\xbf");
        assert_eq!(plain(b"`a\\"), (b"a\\".to_vec(), 3));
    }

    #[test]
    fn unquoting_like_c() {
        let plain = |text: &[u8]| unquote_with(text, 0, b'"').text;
        assert_eq!(plain(b"\"a\\x41`\\\"b\""), b"aA`\"b");
        assert_eq!(plain(b"\"a\\\""), b"a\"");
        assert_eq!(plain(b"`a\\n`"), b"`a\\n`");
        assert_eq!(plain(b"'a\\n'"), b"a\\n");
    }

    #[test]
    fn forbidden_control_characters() {
        let result = unquote(b"`a\\nb`", BADCTL);
        assert_eq!(
            (result.text, result.end, result.bad_control),
            (b"a".to_vec(), 5, true)
        );
        assert!(!unquote(b"`a\\tb`", BADCTL).bad_control);
    }
}
