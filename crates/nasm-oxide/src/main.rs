//! The program `nasm`.

#![forbid(unsafe_code)]

use nasm_oxide::{StdHost, os_bytes};
use std::process::ExitCode;

fn main() -> ExitCode {
    let args: Vec<Vec<u8>> = std::env::args_os().map(os_bytes).collect();
    ExitCode::from(nasm_oxide::run(&args, &mut StdHost))
}
