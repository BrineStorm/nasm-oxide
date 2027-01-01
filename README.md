<div align="center">

# nasm-oxide

**The Netwide Assembler, ported to pure Rust**

[![CI](https://github.com/BrineStorm/nasm-oxide/actions/workflows/ci.yml/badge.svg)](https://github.com/BrineStorm/nasm-oxide/actions/workflows/ci.yml) [![crates.io](https://img.shields.io/crates/v/nasm-oxide)](https://crates.io/crates/nasm-oxide) [![docs.rs](https://img.shields.io/docsrs/nasm-oxide)](https://docs.rs/nasm-oxide) [![License](https://img.shields.io/badge/license-BSD--2--Clause-blue)](LICENSE)

[rav1e, rav1d, OpenSSL and six more projects](docs/STATUS.md#projects-that-ci-builds) build without NASM · All 301 tests of NASM 3.02 pass · The same object files byte for byte

[Architecture](docs/ARCHITECTURE.md) · [Status](docs/STATUS.md) · [Performance](docs/PERFORMANCE.md) · [Improvements](docs/IMPROVEMENTS.md) · [Changelog](CHANGELOG.md) · [AI disclosure](AI-disclosure.md)

</div>

Crates such as `rav1e` and `rav1d` contain x86 assembly, and their builds fail when NASM is not installed. With this port the assembler is one more crate that Cargo builds.

The crate `image` leaves the assembly out by default. With it, AVIF pictures encode 2.6 to 4 times as fast, and [the port provides the assembler](#in-a-build-script).

## In a build script

`nasm-oxide-rs` has the same API as `nasm-rs` 0.3.2. One line of `Cargo.toml` changes, and the build script stays the same.

```toml
[build-dependencies]
nasm-rs = { package = "nasm-oxide-rs", version = "0.1" }
```

Dependencies such as `rav1e` use `nasm-rs` themselves. These lines in the `Cargo.toml` of your project replace version 0.3 of it in all of them, and `cargo update nasm-rs` applies them to an existing `Cargo.lock`.

```toml
[patch.crates-io]
nasm-rs = { git = "https://github.com/BrineStorm/nasm-oxide", tag = "v0.1.3" }
```

The crate `image` also needs its feature `nasm`, which turns the assembly on. [PERFORMANCE.md](docs/PERFORMANCE.md#avif-in-the-crate-image) has the times.

The [README](crates/nasm-oxide-rs/README.md) of the crate lists the differences from `nasm-rs`.

## On the command line

`cargo install nasm-oxide` installs `nasm` and `ndisasm`, which take the options of NASM 3.02. They have the names of the original programs, so the one that comes first in `PATH` runs. `cargo binstall nasm-oxide` downloads them from the last release and builds nothing.

In GitHub Actions this step installs both on Linux, Windows and macOS.

```yaml
- uses: taiki-e/install-action@v2
  with:
    tool: nasm-oxide
```

The [releases](https://github.com/BrineStorm/nasm-oxide/releases) have both programs for Windows, Linux and macOS. The archives have signed provenance, and `gh attestation verify FILE --repo BrineStorm/nasm-oxide` checks it. The programs are not signed with a developer certificate, so Windows and macOS may show a warning when you first start them.

```sh
nasm -f elf64 hello.asm -o hello.o
```

## What is inside

- [`nasm-oxide`](crates/nasm-oxide/README.md), the assembler as a library. It has no dependencies and no `unsafe` code.
- The programs `nasm` and `ndisasm` with the options, messages and exit codes of the original.
- `nasm-oxide-rs`, a drop-in replacement for `nasm-rs`.

Every output format of NASM is supported, with its debug information.

## What the port adds

- Unwind tables for assembly on 64-bit Windows and Linux, so that debuggers, profilers and crash reports see its callers.
- Limits on the memory, the steps and the time of a session, for untrusted sources.
- Messages as JSON and a limit on the number of errors.
- A call from a source in memory to the bytes and the messages, and builds for WebAssembly.

This is the stack in `gdb` inside an assembly function of `rav1e`. Generic arguments and some of the frames are left out.

![The stack in gdb inside an assembly function of rav1e, without and with unwind tables](docs/images/unwind.svg)

[IMPROVEMENTS.md](docs/IMPROVEMENTS.md) has the full list. Without the new options the output matches NASM 3.02. [STATUS.md](docs/STATUS.md) lists the known differences.

## How the port is checked

- The 301 `travis` tests of NASM 3.02 pass, natively and in WebAssembly.
- 19835 small sources produce the same messages, listings and output as NASM 3.02.
- The 39 assembly files of rav1e assemble to the same objects for `elf64`, `win64` and `macho64`.
- The assembly of dav1d, x264, FFmpeg, libjpeg-turbo, SVT-AV1, libvpx and four more projects was assembled once with both programs, and the `win64` and `elf64` objects were the same. [STATUS.md](docs/STATUS.md) has the details.

## Speed

The optimized port assembles the files of rav1e in 0.87 of the time of NASM 3.02 for Windows. [PERFORMANCE.md](docs/PERFORMANCE.md) has the numbers.

## Other projects

[rsasm](https://github.com/KarpelesLab/rsasm) is an independent assembler for many processors, and NASM syntax is one of its dialects. It suits projects that need more than x86. It compares its output with NASM 2.16.03, and this port follows NASM 3.02.

## License

BSD-2-Clause like NASM, whose authors are in [AUTHORS](AUTHORS). The crate `nasm-oxide-rs` has the license of `nasm-rs`, MIT or Apache-2.0. This is an independent port, and the authors of NASM are not involved in it.
