//! Numbers in the text of a source.

use crate::bytes::{at, bfmt, from, skip_spaces};
use crate::error::Halt;
use crate::generated::warnings::WARN_NUMBER_OVERFLOW;
use crate::session::Core;

pub(crate) fn radix_letter(letter: u8) -> u32 {
    match letter.to_ascii_lowercase() {
        b'b' | b'y' => 2,
        b'o' | b'q' => 8,
        b'h' | b'x' => 16,
        b'd' | b't' => 10,
        _ => 0,
    }
}

/// The value of the digits and whether it fits in 64 bits.
pub(crate) fn parse(text: &[u8], dollarhex: bool) -> Option<(i64, bool)> {
    let mut text = skip_spaces(text);
    let negative = at(text, 0) == b'-';
    if negative {
        text = from(text, 1);
    }
    let end = text
        .iter()
        .position(|byte| !byte.is_ascii_alphanumeric() && !matches!(byte, b'$' | b'_'));
    let mut text = text.get(..end.unwrap_or(text.len()))?;
    let last = *text.last()?;

    let (mut prefix, mut length) = (0, 2);
    if text.len() > 2 && at(text, 0) == b'0' {
        prefix = radix_letter(at(text, 1));
    }
    if prefix == 0 && text.len() > 1 && at(text, 0) == b'$' && dollarhex {
        (prefix, length) = (16, 1);
    }
    let suffix = if text.len() > 1 {
        radix_letter(last)
    } else {
        0
    };
    // Equal ones are an error, which the digits below find.
    let radix = if prefix > suffix {
        text = from(text, length);
        prefix
    } else if suffix > prefix {
        text = text.split_last()?.1;
        suffix
    } else {
        10
    };

    let mut result = 0u64;
    let mut fits = true;
    for &byte in text.iter().filter(|byte| **byte != b'_') {
        let digit = u64::from(
            char::from(byte)
                .to_digit(36)
                .filter(|digit| *digit < radix)?,
        );
        let next = result
            .checked_mul(u64::from(radix))
            .and_then(|result| result.checked_add(digit));
        fits &= next.is_some();
        result = result.wrapping_mul(u64::from(radix)).wrapping_add(digit);
    }
    let result = result as i64;
    let result = if negative {
        result.wrapping_neg()
    } else {
        result
    };
    Some((result, fits))
}

const DIGITS: &[u8; 64] = b"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ@_";
pub(crate) const NUMSTR_MAXBASE: u64 = 64;

/// Writes a number in any base up to [`NUMSTR_MAXBASE`]. A positive `digits` is the exact number
/// of digits, and a negative one the least number.
pub(crate) fn numstr(value: u64, digits: i64, base: u64) -> Vec<u8> {
    let least = usize::try_from(digits.unsigned_abs()).unwrap_or(usize::MAX);
    let mut value = value;
    let mut text = Vec::new();
    // A number has at most 255 digits.
    while text.len() < 255 && (text.len() < least || (digits <= 0 && value != 0)) {
        let digit = value.checked_rem(base).unwrap_or(0);
        text.push(at(DIGITS, digit as usize));
        value = value.checked_div(base).unwrap_or(0);
    }
    text.reverse();
    text
}

impl Core<'_> {
    /// Reads a number in any of the notations of NASM.
    pub(crate) fn readnum(&mut self, text: &[u8]) -> Result<Option<i64>, Halt> {
        let Some((value, fits)) = parse(text, self.globl.dollarhex) else {
            return Ok(None);
        };
        if !fits {
            let msg = bfmt!("numeric constant ", text, " does not fit in 64 bits");
            self.warn(WARN_NUMBER_OVERFLOW, msg)?;
        }
        Ok(Some(value))
    }
}

#[cfg(test)]
mod tests {
    use super::parse;

    #[test]
    fn radixes() {
        let value = |text: &[u8]| parse(text, true).map(|(value, _)| value);
        assert_eq!(value(b"12"), Some(12));
        assert_eq!(value(b" -12"), Some(-12));
        assert_eq!(value(b"0x1f"), Some(31));
        assert_eq!(value(b"$1f"), Some(31));
        assert_eq!(value(b"1fh"), Some(31));
        assert_eq!(value(b"0b1h"), Some(0xb1));
        assert_eq!(value(b"0d16"), Some(16));
        assert_eq!(value(b"1_000"), Some(1000));
        assert_eq!(value(b"777q"), Some(511));
        assert_eq!(value(b"0x1h"), None);
        assert_eq!(value(b"12a"), None);
        assert_eq!(value(b""), None);
        assert_eq!(parse(b"$1f", false), None);
    }

    #[test]
    fn overflow() {
        assert_eq!(parse(b"18446744073709551615", true), Some((-1, true)));
        assert_eq!(parse(b"18446744073709551616", true), Some((0, false)));
        assert_eq!(parse(b"0x10000000000000000", true), Some((0, false)));
    }
}
