//! Names of files.

use crate::bytes::{bfmt, from, upto};

fn separators(windows: bool) -> &'static [u8] {
    if windows { b"/\\:" } else { b"/" }
}

/// The offset of the last part of a path.
fn first_filename_char(path: &[u8], windows: bool) -> usize {
    path.iter()
        .rposition(|byte| separators(windows).contains(byte))
        .map_or(0, |offset| offset.wrapping_add(1))
}

pub(crate) fn basename(path: &[u8], windows: bool) -> &[u8] {
    from(path, first_filename_char(path, windows))
}

pub(crate) fn dirname(path: &[u8], windows: bool) -> &[u8] {
    let mut end = first_filename_char(path, windows);
    if end == 0 {
        return b".";
    }
    let (keep, clean): (usize, &[u8]) = if windows { (2, b"/\\") } else { (1, b"/") };
    // The first separator ends this, so separators at the end stay.
    while end > keep {
        let last = path.get(end.wrapping_sub(1));
        if last.is_some_and(|byte| clean.contains(byte)) {
            break;
        }
        end = end.wrapping_sub(1);
    }
    upto(path, end)
}

pub(crate) fn catfile(dir: &[u8], file: &[u8], windows: bool) -> Vec<u8> {
    let joined = dir
        .last()
        .is_none_or(|last| separators(windows).contains(last));
    let separator = match (joined, windows) {
        (true, _) => "",
        (false, true) => "\\",
        (false, false) => "/",
    };
    bfmt!(dir, separator, file)
}

/// The extension comes with its dot, or is empty to remove the old one.
pub(crate) fn set_extension(name: &[u8], extension: &str, windows: bool) -> Vec<u8> {
    let last = name
        .iter()
        .rposition(|byte| *byte == b'.' || separators(windows).contains(byte));
    let base = match last {
        Some(offset) if name.get(offset) == Some(&b'.') => upto(name, offset),
        // A last part without a dot is dropped, but only after a separator.
        Some(offset) => upto(name, offset.wrapping_add(1)),
        None => name,
    };
    bfmt!(base, extension)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parts() {
        assert_eq!(basename(b"a/b.asm", false), b"b.asm");
        assert_eq!(basename(b"c:b.asm", true), b"b.asm");
        assert_eq!(dirname(b"b.asm", false), b".");
        assert_eq!(dirname(b"a/b", false), b"a/");
        assert_eq!(catfile(b"a", b"b", false), b"a/b");
        assert_eq!(catfile(b"a/", b"b", true), b"a/b");
        assert_eq!(catfile(b"a", b"b", true), b"a\\b");
    }

    #[test]
    fn extensions() {
        assert_eq!(set_extension(b"a.b.asm", ".o", false), b"a.b.o");
        assert_eq!(set_extension(b"asm", ".o", false), b"asm.o");
        assert_eq!(set_extension(b"x.asm", "", false), b"x");
        assert_eq!(set_extension(b"a.b/x", ".o", false), b"a.b/.o");
    }
}
