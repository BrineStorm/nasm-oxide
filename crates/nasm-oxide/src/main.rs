//! The program `nasm`.

#![forbid(unsafe_code)]

use std::process::ExitCode;

/// Exit code of everything that is not ported. The original never uses it.
const NOT_PORTED: u8 = 99;

fn main() -> ExitCode {
    eprintln!(
        "nasm: the port of NASM {} cannot assemble yet",
        nasm_oxide::NASM_VERSION
    );
    ExitCode::from(NOT_PORTED)
}
