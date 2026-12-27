//! Sources for the preprocessor alone, the option `-E`.

#![no_main]

mod common;

use common::{check, files, words};
use libfuzzer_sys::fuzz_target;

fuzz_target!(|input: &[u8]| {
    check(&words("nasm -E a.asm"), &files("a.asm", input));
});
