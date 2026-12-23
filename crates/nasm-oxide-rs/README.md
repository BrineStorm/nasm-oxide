# nasm-oxide-rs

Assembles NASM sources in a build script. The API is that of `nasm-rs` 0.3.2, and NASM does not have
to be installed. The assembler is the library `nasm-oxide`, a port of NASM 3.02.

To replace `nasm-rs`, change one line of `Cargo.toml`. The build script stays the same.

```toml
[build-dependencies]
nasm-rs = { package = "nasm-oxide-rs", version = "0.1" }
```

This affects only your own build script. Dependencies that use `nasm-rs` themselves need
`[patch.crates-io]` with a small crate, whose `src/lib.rs` has the line `pub use nasm_oxide_rs::*;`.
This is its `Cargo.toml`.

```toml
[package]
name = "nasm-rs"
version = "0.3.2"
edition = "2024"

[features]
parallel = ["nasm-oxide-rs/parallel"]

[dependencies]
nasm-oxide-rs = "0.1"
```

## Speed

Cargo builds build scripts and their dependencies without optimization, even with `--release`. The
assembler is about ten times slower then. These lines in the `Cargo.toml` of the workspace change
that for this one package.

```toml
[profile.dev.package.nasm-oxide]
opt-level = 3

[profile.release.package.nasm-oxide]
opt-level = 3
```

## Differences from nasm-rs

- The built-in assembler does the work. Another program runs only if the variable `NASM` or the
  method `nasm` names it.
- The crate writes the static library itself. An archiver runs only if the method `archiver` names it.
  The variable `AR` has no effect.
- The library contains only the files of the current call.
- With the feature `parallel` an error in a source is returned. `nasm-rs` only logs it.
- With the feature `parallel` the number of threads comes from `NUM_JOBS`, without the job server of Cargo.
- The crate does not use `log`.

The license is that of `nasm-rs`, MIT or Apache-2.0. The assembler has the license of NASM, BSD-2-Clause.
