//! Classes of characters in a source.

pub(crate) fn is_idstart(byte: u8) -> bool {
    byte.is_ascii_alphabetic() || matches!(byte, b'_' | b'.' | b'@' | b'?') || byte >= 0x80
}

pub(crate) fn is_idchar(byte: u8) -> bool {
    is_idstart(byte) || byte.is_ascii_digit() || matches!(byte, b'$' | b'#' | b'~')
}

/// The words in braces can have a minus.
pub(crate) fn is_brcchar(byte: u8) -> bool {
    is_idchar(byte) || byte == b'-'
}

pub(crate) fn is_numstart(byte: u8) -> bool {
    byte.is_ascii_digit() || byte == b'$'
}

pub(crate) fn is_numchar(byte: u8) -> bool {
    byte.is_ascii_alphanumeric() || byte == b'_'
}

/// The offset of the first byte from the start that is not of a class.
pub(crate) fn skip(text: &[u8], start: usize, class: fn(u8) -> bool) -> usize {
    let rest = crate::bytes::from(text, start);
    let count = rest.iter().take_while(|byte| class(**byte)).count();
    start.wrapping_add(count)
}
