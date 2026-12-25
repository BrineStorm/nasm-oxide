//! The program `ndisasm`.

#![forbid(unsafe_code)]

use nasm_oxide::{ndisasm, os_bytes};
use std::fs::File;
use std::io::{stderr, stdout};
use std::process::ExitCode;

/// The input as a file, because the program skips parts of it.
#[cfg(unix)]
fn input() -> Option<File> {
    use std::os::fd::AsFd;
    Some(std::io::stdin().as_fd().try_clone_to_owned().ok()?.into())
}

/// The input as a file, because the program skips parts of it.
#[cfg(windows)]
fn input() -> Option<File> {
    use std::os::windows::io::AsHandle;
    Some(
        std::io::stdin()
            .as_handle()
            .try_clone_to_owned()
            .ok()?
            .into(),
    )
}

/// Other systems have no way to get the input as a file.
#[cfg(not(any(unix, windows)))]
fn input() -> Option<File> {
    None
}

fn main() -> ExitCode {
    let args: Vec<Vec<u8>> = std::env::args_os().map(os_bytes).collect();
    ExitCode::from(ndisasm(&args, input(), &mut stdout(), &mut stderr()))
}
