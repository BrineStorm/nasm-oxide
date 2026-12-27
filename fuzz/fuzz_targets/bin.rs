//! Sources for the format `bin`, with a listing.

#![no_main]

mod common;

use common::{check, files, words};
use libfuzzer_sys::fuzz_target;

fuzz_target!(|input: &[u8]| {
    let args = words("nasm -f bin -o a.out -l a.lst a.asm");
    check(&args, &files("a.asm", input));
});
