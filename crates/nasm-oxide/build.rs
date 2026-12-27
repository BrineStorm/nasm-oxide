//! With the feature `program`, builds an optimized program `nasm` next to the library.
//!
//! Cargo builds the dependencies of build scripts without optimization, and a crate cannot change
//! that for itself. If the program cannot be built, the library works without it.

#![forbid(unsafe_code)]

use std::env;
use std::path::Path;
use std::process::Command;

fn main() {
    println!("cargo::rerun-if-changed=build.rs");
    println!("cargo::rustc-check-cfg=cfg(limited)");
    if env::var_os("CARGO_FEATURE_PROGRAM").is_none() {
        return;
    }
    println!("cargo::rerun-if-changed=src");
    // The library itself is fast then.
    let optimized = env::var("OPT_LEVEL").is_ok_and(|level| !matches!(level.as_str(), "0" | "1"));
    // A program for another system could not run here.
    if optimized || env::var_os("HOST") != env::var_os("TARGET") {
        return;
    }
    match build() {
        Ok(program) => println!("cargo::rustc-env=NASM_OXIDE_PROGRAM={program}"),
        Err(error) => println!("cargo::warning=nasm-oxide works without optimization: {error}"),
    }
}

/// Returns the path of the program.
fn build() -> Result<String, String> {
    let out = env::var("OUT_DIR").map_err(|e| e.to_string())?;
    let out = Path::new(&out);
    let library = out.join("libnasm_oxide.rlib");
    let program = out.join(format!("nasm{}", env::consts::EXE_SUFFIX));
    rustc(
        Command::new(rustc_path()?)
            .args(["--crate-name=nasm_oxide", "--crate-type=rlib"])
            .args(["src/lib.rs", "-o"])
            .arg(&library),
    )?;
    let mut dependency = std::ffi::OsString::from("nasm_oxide=");
    dependency.push(&library);
    rustc(
        Command::new(rustc_path()?)
            .args(["--crate-name=nasm", "--crate-type=bin", "--cfg=limited"])
            .arg("--extern")
            .arg(dependency)
            .args(["src/main.rs", "-o"])
            .arg(&program),
    )?;
    let program = program.into_os_string().into_string();
    program.map_err(|_| "the path is not Unicode".to_string())
}

fn rustc_path() -> Result<std::ffi::OsString, String> {
    env::var_os("RUSTC").ok_or_else(|| "RUSTC is not set".to_string())
}

fn rustc(command: &mut Command) -> Result<(), String> {
    // The flags of the user come first, so that the ones below win.
    let flags = env::var("CARGO_ENCODED_RUSTFLAGS").unwrap_or_default();
    command.args(flags.split('\x1f').filter(|flag| !flag.is_empty()));
    if let Some(linker) = env::var_os("RUSTC_LINKER") {
        let mut flag = std::ffi::OsString::from("-Clinker=");
        flag.push(linker);
        command.arg(flag);
    }
    command.env("CARGO_PKG_VERSION", env!("CARGO_PKG_VERSION"));
    command.args(["--edition=2024", "--cap-lints=allow", "-Copt-level=3"]);
    let output = command.output().map_err(|e| format!("rustc: {e}"))?;
    if output.status.success() {
        return Ok(());
    }
    let errors = String::from_utf8_lossy(&output.stderr);
    let first = errors.lines().find(|line| !line.trim().is_empty());
    Err(first.unwrap_or("rustc failed").to_string())
}
