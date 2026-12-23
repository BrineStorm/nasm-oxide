//! Quoted strings and names of files for makefiles.

use crate::bytes::{at, bfmt};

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
}
