//! Strings as numbers and in other encodings.

use crate::token::{STRFUNC_UTF16BE, STRFUNC_UTF32, STRFUNC_UTF32BE};

/// The characters of a text in UTF-8. The old forms of five and six bytes are fine too.
fn decode(text: &[u8]) -> Option<Vec<u32>> {
    let mut out = Vec::new();
    let (mut expect, mut value, mut least) = (0u32, 0u32, 0u32);
    for &byte in text {
        if expect != 0 {
            if byte & 0xc0 != 0x80 {
                return None;
            }
            value = value.wrapping_shl(6) | u32::from(byte & 0x3f);
            expect = expect.wrapping_sub(1);
            if expect == 0 {
                if value < least || (0xd800..=0xdfff).contains(&value) {
                    return None;
                }
                out.push(value);
            }
            continue;
        }
        let mask;
        (mask, expect, least) = match byte {
            0..=0x7f => {
                out.push(u32::from(byte));
                continue;
            }
            0xc0..=0xdf => (0x1f, 1, 0x80),
            0xe0..=0xef => (0x0f, 2, 0x800),
            0xf0..=0xf7 => (0x07, 3, 0x1_0000),
            0xf8..=0xfb => (0x03, 4, 0x20_0000),
            0xfc..=0xfd => (0x01, 5, 0x400_0000),
            _ => return None,
        };
        value = u32::from(byte & mask);
    }
    (expect == 0).then_some(out)
}

/// Applies one of the `STRFUNC_` functions. A text that is not good UTF-8 gives nothing.
pub(crate) fn string_transform(text: &[u8], function: i32) -> Option<Vec<u8>> {
    let mut out = Vec::new();
    for value in decode(text)? {
        if function >= STRFUNC_UTF32 {
            out.extend(match function {
                STRFUNC_UTF32BE => value.to_be_bytes(),
                _ => value.to_le_bytes(),
            });
            continue;
        }
        let big = function == STRFUNC_UTF16BE;
        let mut emit = |unit: u32| {
            let unit = unit as u16;
            out.extend(if big {
                unit.to_be_bytes()
            } else {
                unit.to_le_bytes()
            });
        };
        if value > 0x10_ffff {
            return None;
        }
        if value <= 0xffff {
            emit(value);
            continue;
        }
        let value = value.wrapping_sub(0x1_0000);
        let high = 0xd800 | value.wrapping_shr(10);
        let low = 0xdc00 | value & 0x3ff;
        // The order of the halves depends on the encoding.
        if big {
            emit(low);
            emit(high);
        } else {
            emit(high);
            emit(low);
        }
    }
    Some(out)
}

/// The value of a character constant and whether it was too long.
pub(crate) fn readstrnum(text: &[u8]) -> (i64, bool) {
    let mut bytes = [0; 8];
    for (to, from) in bytes.iter_mut().zip(text) {
        *to = *from;
    }
    (i64::from_le_bytes(bytes), text.len() > 8)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::token::*;

    #[test]
    fn encodings() {
        let text = "a€😀".as_bytes();
        let transform = |function| string_transform(text, function).unwrap();
        assert_eq!(transform(STRFUNC_UTF16), b"a\0\xac\x20\x3d\xd8\0\xde");
        assert_eq!(transform(STRFUNC_UTF16LE), transform(STRFUNC_UTF16));
        assert_eq!(transform(STRFUNC_UTF16BE), b"\0a\x20\xac\xde\0\xd8\x3d");
        assert_eq!(transform(STRFUNC_UTF32), b"a\0\0\0\xac\x20\0\0\0\xf6\x01\0");
        assert_eq!(
            transform(STRFUNC_UTF32BE),
            b"\0\0\0a\0\0\x20\xac\0\x01\xf6\0"
        );
    }

    #[test]
    fn bad_text() {
        for text in [
            &b"\x80"[..],
            b"\xc1\x81",
            b"\xe2\x82",
            b"\xed\xa0\x80",
            b"\xfe",
            b"\xc3a",
        ] {
            assert_eq!(string_transform(text, STRFUNC_UTF32), None);
        }
        let large = b"\xf8\x88\x80\x80\x80";
        assert_eq!(string_transform(large, STRFUNC_UTF16), None);
        assert_eq!(
            string_transform(large, STRFUNC_UTF32BE),
            Some(vec![0, 0x20, 0, 0])
        );
    }

    #[test]
    fn numbers() {
        assert_eq!(readstrnum(b"ab"), (0x6261, false));
        assert_eq!(readstrnum(b"\0\0\0\0\0\0\0\xffx"), (0xff << 56, true));
    }
}
