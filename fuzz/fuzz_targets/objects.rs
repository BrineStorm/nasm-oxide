//! Sources for object files of 64 bits. The first byte chooses the format and `-g`.

#![no_main]

mod common;

use common::{check, files, words};
use libfuzzer_sys::fuzz_target;

/// `seeds.py` knows the order.
const FORMATS: [&str; 6] = [
    "elf64",
    "elf64 -g",
    "win64",
    "win64 -g",
    "macho64",
    "macho64 -g",
];

fuzz_target!(|input: &[u8]| {
    let Some((choice, source)) = input.split_first() else {
        return;
    };
    let format = FORMATS[usize::from(*choice) % FORMATS.len()];
    let args = words(&format!("nasm -f {format} -o a.o a.asm"));
    check(&args, &files("a.asm", source));
});
