//! The option `--unwind` adds tables to an object, and the code stays the same.

#![no_main]

mod common;

use common::{check, files, words};
use libfuzzer_sys::fuzz_target;

const CODE: u32 = 0x20;

fn number(object: &[u8], place: usize, size: usize) -> usize {
    let bytes = object[place..place + size].iter().rev();
    bytes.fold(0, |value, byte| value << 8 | usize::from(*byte))
}

/// The flags and the bytes of every section with code.
fn code(object: &[u8]) -> Vec<(u32, &[u8])> {
    let mut found = Vec::new();
    for section in 0..number(object, 2, 2) {
        let header = &object[20 + number(object, 16, 2) + 40 * section..][..40];
        let flags = number(header, 36, 4) as u32;
        if flags & CODE != 0 {
            let (size, start) = (number(header, 16, 4), number(header, 20, 4));
            // A section without bytes has no place in the file.
            let bytes = if start == 0 {
                &[]
            } else {
                &object[start..start + size]
            };
            found.push((flags, bytes));
        }
    }
    found
}

fuzz_target!(|input: &[u8]| {
    let files = files("a.asm", input);
    // With options of its own the output may be something else than an object.
    if files.contains_key(&b"NASMENV"[..]) {
        return;
    }
    let plain = check(&words("nasm -f win64 -o a.obj a.asm"), &files);
    let tables = check(&words("nasm -f win64 --unwind -o a.obj a.asm"), &files);
    if plain.code != 0 {
        assert!(tables.code != 0, "only the tables make the source valid");
        return;
    }
    // The tables need a part of the budget, and the source can make their warnings errors.
    if tables.code != 0 {
        let text = String::from_utf8_lossy(&tables.stderr);
        assert!(!text.contains("unrecognized option `--unwind"), "{text}");
        return;
    }
    let name = &b"a.obj"[..];
    assert!(
        code(&plain.files[name]) == code(&tables.files[name]),
        "the code differs"
    );
});
