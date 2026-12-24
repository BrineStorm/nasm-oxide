//! The program `nasm`.

#![forbid(unsafe_code)]

use nasm_oxide::{Budget, StdHost, os_bytes};
use std::process::ExitCode;

fn main() -> ExitCode {
    let args: Vec<Vec<u8>> = std::env::args_os().map(os_bytes).collect();
    // The program inside of the replacement crate has the limits of the library.
    let budget = if cfg!(limited) {
        Budget::default()
    } else {
        Budget::UNLIMITED
    };
    ExitCode::from(nasm_oxide::run_with(
        &args,
        &mut StdHost::default(),
        &budget,
    ))
}
