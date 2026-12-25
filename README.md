<div align="center">

# nasm-oxide

**The Netwide Assembler, ported to pure Rust**

[![CI](https://github.com/BrineStorm/nasm-oxide/actions/workflows/ci.yml/badge.svg)](https://github.com/BrineStorm/nasm-oxide/actions/workflows/ci.yml)
[![NASM 3.02](https://img.shields.io/badge/NASM-3.02-informational)](https://www.nasm.us/)
[![Rust 1.88+](https://img.shields.io/badge/rust-1.88%2B-orange?logo=rust)](https://blog.rust-lang.org/)
[![License](https://img.shields.io/badge/license-BSD--2--Clause-blue)](LICENSE)

rav1e and rav1d build without an installed NASM · All 301 tests of NASM 3.02 pass · The same object files byte for byte

[Architecture](ARCHITECTURE.md) ·
[Status](STATUS.md) ·
[Changelog](CHANGELOG.md) ·
[AI disclosure](AI-disclosure.md)

</div>

Crates such as `rav1e` and `rav1d` contain x86 assembly, and their builds stop when NASM is not
installed. With this port Cargo builds the assembler itself.

## In a build script

`nasm-oxide-rs` has the API of `nasm-rs` 0.3.2. One line of `Cargo.toml` changes, and the build
script stays the same.

```toml
[build-dependencies]
nasm-rs = { package = "nasm-oxide-rs", version = "0.1" }
```

Its [README](crates/nasm-oxide-rs/README.md) lists the differences and shows how to replace
`nasm-rs` inside of dependencies.

## What is inside

- [`nasm-oxide`](crates/nasm-oxide/README.md), the assembler as a library. It has no dependencies and no `unsafe` code.
- The programs `nasm` and `ndisasm` with the options, messages and exit codes of the original.
- `nasm-oxide-rs`, the replacement of `nasm-rs`.

Every output format of the original is there, with its debug information.

## What the port adds

- Limits on the memory, the steps and the time of a session, and a way to stop it from another
  thread. This helps with sources from strangers.
- Files and messages can stay in memory.
- `-X json` prints each message as a line of JSON.
- `--max-errors=N` ends the session at the first error after `N`.
- The build script can tell Cargo about every included file.
- The library and both programs run in WebAssembly.

Without the new options the output is that of NASM 3.02. [STATUS.md](STATUS.md) lists the known differences.

## How the port is checked

- The 301 `travis` tests of NASM 3.02 pass, natively and in WebAssembly.
- More than 9000 small sources give the messages, listings and outputs of the original.
- The 39 assembly files of rav1e give the same objects for `elf64`, `win64` and `macho64`.
- The assembly of dav1d, x264, FFmpeg, libjpeg-turbo, SVT-AV1, libvpx and four more projects was compared
  once with NASM 3.02 for Windows. [STATUS.md](STATUS.md) has the details.

## Other projects

[rsasm](https://github.com/KarpelesLab/rsasm) is an assembler of its own for many processors, and
NASM is one of its dialects. It suits projects that need more than x86. For NASM sources its README
names x87, `enter`, far jumps with a segment and 16-bit object formats among the missing parts, and
it compares its output with NASM 2.16.03. This port has all of these and follows NASM 3.02.

## License

BSD-2-Clause like NASM, whose authors are in [AUTHORS](AUTHORS). The crate `nasm-oxide-rs` has the
license of `nasm-rs`, MIT or Apache-2.0.
