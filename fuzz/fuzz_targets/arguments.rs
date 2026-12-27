//! Arguments of the command line, one on each line of the first file. The other files are sources
//! and response files, and the one with the name `NASMENV` is the variable of the environment.

#![no_main]

mod common;

use common::{check, files};
use libfuzzer_sys::fuzz_target;

fuzz_target!(|input: &[u8]| {
    let mut files = files("", input);
    let lines = files.remove(&b""[..]).unwrap_or_default();
    let mut args = vec![b"nasm".to_vec()];
    args.extend(lines.split(|byte| *byte == b'\n').map(<[u8]>::to_vec));
    check(&args, &files);
});
