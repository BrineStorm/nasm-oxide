//! Text as bytes. Names and messages have no fixed encoding, so `format!` does not fit them.

/// Something that goes into a message.
pub(crate) trait Put {
    fn put(&self, out: &mut Vec<u8>);
}

impl Put for str {
    fn put(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(self.as_bytes());
    }
}

impl Put for String {
    fn put(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(self.as_bytes());
    }
}

impl Put for [u8] {
    fn put(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(self);
    }
}

impl Put for Vec<u8> {
    fn put(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(self);
    }
}

impl<T: Put + ?Sized> Put for &T {
    fn put(&self, out: &mut Vec<u8>) {
        (**self).put(out);
    }
}

/// One character, the `%c` of C.
pub(crate) struct Char(pub(crate) u8);

impl Put for Char {
    fn put(&self, out: &mut Vec<u8>) {
        out.push(self.0);
    }
}

macro_rules! put_number {
    ($($number:ty)*) => {$(
        impl Put for $number {
            fn put(&self, out: &mut Vec<u8>) {
                out.extend_from_slice(self.to_string().as_bytes());
            }
        }
    )*};
}

put_number!(i32 u32 i64 u64 usize);

/// Joins the pieces of a message.
macro_rules! bfmt {
    ($($piece:expr),* $(,)?) => {{
        let mut out: Vec<u8> = Vec::new();
        $($crate::bytes::Put::put(&$piece, &mut out);)*
        out
    }};
}
pub(crate) use bfmt;

/// The byte at an offset. The end of the text reads as zero, as in C.
pub(crate) fn at(text: &[u8], offset: usize) -> u8 {
    text.get(offset).copied().unwrap_or(0)
}

/// The text from an offset on.
pub(crate) fn from(text: &[u8], offset: usize) -> &[u8] {
    text.get(offset..).unwrap_or_default()
}

/// The text before an offset.
pub(crate) fn upto(text: &[u8], offset: usize) -> &[u8] {
    text.get(..offset).unwrap_or(text)
}

/// The space characters of the `C` locale, which the functions of C skip before a number.
pub(crate) fn is_c_space(byte: u8) -> bool {
    is_space(byte) || byte == b'\n'
}

/// The characters that separate words. The end of a line is not one of them.
pub(crate) fn is_space(byte: u8) -> bool {
    matches!(byte, b' ' | b'\t' | 0x0b | 0x0c | b'\r')
}

/// The value of a hexadecimal digit. `@` and the backquote count as a nine.
pub(crate) fn hex_value(byte: u8) -> Option<u8> {
    match byte {
        b'@' | b'`' => Some(9),
        _ => char::from(byte).to_digit(16).map(|digit| digit as u8),
    }
}

/// Skips the spaces that separate words.
pub(crate) fn skip_spaces(text: &[u8]) -> &[u8] {
    let start = text.iter().position(|&byte| !is_space(byte));
    from(text, start.unwrap_or(text.len()))
}

/// Whether the text starts with a word, in any case.
pub(crate) fn starts_with_nocase(text: &[u8], word: &str) -> bool {
    text.get(..word.len())
        .is_some_and(|start| start.eq_ignore_ascii_case(word.as_bytes()))
}

/// The decimal number at the start as `atoi` of Linux reads it. A number beyond 64 bits becomes
/// the nearest one before the upper half is cut off.
pub(crate) fn atoi(text: &[u8]) -> i32 {
    let start = text.iter().take_while(|byte| is_c_space(**byte)).count();
    let negative = at(text, start) == b'-';
    let signed = negative || at(text, start) == b'+';
    let mut value = 0i64;
    for digit in from(text, start.wrapping_add(usize::from(signed))) {
        if !digit.is_ascii_digit() {
            break;
        }
        let digit = i64::from(digit.wrapping_sub(b'0'));
        value = value.saturating_mul(10);
        value = value.saturating_add(if negative {
            digit.wrapping_neg()
        } else {
            digit
        });
    }
    value as i32
}

/// The decimal number at the start and the count of bytes read, as `strtoul` does it.
pub(crate) fn strtoul(text: &[u8]) -> (u64, usize) {
    let mut offset = text.iter().take_while(|byte| is_c_space(**byte)).count();
    let negative = at(text, offset) == b'-';
    if negative || at(text, offset) == b'+' {
        offset = offset.wrapping_add(1);
    }
    let digits = from(text, offset)
        .iter()
        .take_while(|byte| byte.is_ascii_digit())
        .count();
    if digits == 0 {
        return (0, 0);
    }
    let mut value = Some(0u64);
    for &digit in upto(from(text, offset), digits) {
        value = value
            .and_then(|value| value.checked_mul(10))
            .and_then(|value| value.checked_add(u64::from(digit.wrapping_sub(b'0'))));
    }
    let value = match value {
        Some(value) if negative => value.wrapping_neg(),
        Some(value) => value,
        None => u64::MAX,
    };
    (value, offset.wrapping_add(digits))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn messages() {
        let name: &[u8] = b"\xff";
        assert_eq!(bfmt!("a ", name, Char(b'x'), -5i64), b"a \xffx-5");
    }

    #[test]
    fn numbers() {
        assert_eq!(strtoul(b"12x"), (12, 2));
        assert_eq!(strtoul(b" -1"), (u64::MAX, 3));
        assert_eq!(strtoul(b"99999999999999999999"), (u64::MAX, 20));
        assert_eq!(strtoul(b"x"), (0, 0));
        assert_eq!(atoi(b" -16x"), -16);
        assert_eq!(atoi(b"4294967312"), 16);
        assert_eq!(atoi(b"9223372036854775824"), -1);
        assert_eq!(atoi(b"-9223372036854775824"), 0);
    }
}
