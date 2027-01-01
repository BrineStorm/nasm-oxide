# Status

A port of NASM 3.02 to Rust. The tests of the original and its output decide what is correct.

## Tests

`sh maint/fetch-upstream.sh` downloads NASM and rav1e, then `cargo test` runs the `travis` tests of NASM and prints the score. `tests/PASSING.txt` lists the tests that pass. The variables that select tests are described in `crates/nasm-oxide/tests/travis/mod.rs`.

The test `messages` compares the messages of the port with those of the original, which are kept in `crates/nasm-oxide/tests/messages`. The test `cases` does the same for 19835 small sources in `crates/nasm-oxide/tests/cases`, with their listing and output.

The assembly of dav1d, x264, FFmpeg, libjpeg-turbo, AWS-LC, ISA-L, ipsec-mb, OpenH264, SVT-AV1 and libvpx was compared once with NASM 3.02 for Windows. For `win64` and `elf64` the objects are the same. For `win32` those of AWS-LC are too.

The workflow `Original` builds NASM 3.02, runs the same tests with it, checks the expected messages and assembles the 39 files of rav1e for `elf64`, `win64` and `macho64`. `tests/rav1e.sha256` has the sums of the preprocessed files and the objects, `tests/rav1e-debug.sha256` those of the objects with debug information, and CI checks that the port writes the same ones. The crate rav1e 0.8.1 from crates.io has the same assembly, and CI checks its objects too.

The workflow `Fuzz` compares the port with NASM 3.02 on random cases for three hours once a day. It also assembles the cases for `win64` and `elf64` with `--unwind`, which may only add tables and warnings.

All 301 `travis` tests pass.

The program in `tests/link` links and calls a small library. [Projects that CI builds](#projects-that-ci-builds) lists the real projects. The job `install` installs the programs of the last release with `cargo binstall` on four systems. The targets in `fuzz` run every day. The program in `tests/unwind` runs functions instruction by instruction, and Windows unwinds the stack at each one with the tables from `--unwind`. CI does the same with the functions of rav1e and with random functions from `maint/fuzz_unwind.py`, which also run for an hour once a day. On Linux `tests/unwind/linux.c` does the same for random functions, and libgcc unwinds the stack. [PERFORMANCE.md](PERFORMANCE.md) compares the time and the memory with those of the original.

## Projects that CI builds

NASM is not installed in these builds. Cargo projects use `nasm-oxide-rs` in place of `nasm-rs` or find the program `nasm` of the port.

| Project | Systems | What is checked |
|---|---|---|
| rav1e, git and 0.8.1 | Linux, Windows, macOS | The tests of its assembly pass, and the objects are those of NASM 3.02 |
| rav1d 1.1.0 | Linux, Windows, macOS | It builds, links and passes its unit tests |
| re_rav1d 0.1.3 | Linux, Windows | It builds, links and passes its unit tests |
| image, AVIF pictures | Linux, Windows, macOS | A picture is encoded, once with the program `nasm` and once without it |
| mozjpeg 0.10, libjpeg-turbo inside | Linux, Windows | A JPEG picture is encoded and decoded, and the result is the same without the assembly |
| openh264 0.9 | Linux, Windows | A frame of H.264 is encoded and decoded |
| aws-lc-rs 1.20.0 | Windows x64 and x86 | Its tests pass, and the objects are those of NASM 3.02 |
| openssl 0.10, OpenSSL 4.1.1 inside | Windows x64 | Digests, ciphers and signatures are right |
| BoringSSL 0.20261208.0 | Windows x64 | `crypto_test` passes |

`mozjpeg-sys` also starts `nasm` itself to look for it. Without the program in `PATH` it leaves the assembly out and prints a warning, so `cargo install nasm-oxide` is needed there.

## Supported

- Tables of instructions, registers, keywords, directives and warnings, written by `maint/gen_tables.py`
- Command line, response files, `NASMENV`, help, error messages, listing file, dependency file, pass loop
- Numbers, strings, expressions, labels, segments, directives and pragmas
- Data, `RESx`, `TIMES`, `EQU`, `INCBIN` and floating-point numbers
- All instructions with their prefixes, sizes, addresses and jump optimization
- Output formats `bin`, `ith` and `srec` with the map file
- Output formats `elf32`, `elf64` and `elfx32` with DWARF and stabs
- Output formats `coff`, `win32` and `win64` with CodeView
- Output formats `macho32` and `macho64` with DWARF
- Output formats `obj` and `obj2` with Borland debug records
- Output formats `aout` and `aoutb`
- Output format `ieee` with LADsoft debug information. A source needs a segment and `..start`
- Output format `as86` and the trace format `dbg`
- Preprocessor with the standard macros, macro packages, `-E` and the TASM mode
- Limits on memory and steps in the library, 1 GiB and 10 billion by default. The program `nasm` has none
- Disassembler `ndisasm`
- Replacement for `nasm-rs` with its own writer of static libraries
- Unwind tables for `win64` and `elf64` with the own option `--unwind`
- Own options `-X json` and `--max-errors`, a limit on the time and a way to stop a session from another thread
- `Assembler`, a call of the library from a source in memory to the bytes and the messages
- WebAssembly. The `travis` tests and the test `messages` pass with the program under Node

## Differences

- The macros with the local date and time use UTC, because the standard library does not know the time zone. The times of the sources in `obj` files are in UTC too
- `ndisasm -e` with input from a pipe and `%pragma dbg maxdump` work like in the Linux build of the original on every system
- `-v` prints `an unknown date` where the original has the date of its build
- `nasm -v` and `ndisasm -v` end with the name and the version of the port
- The message about `%clear` inside of several running macros may name another one of them

## Limits of the port

- Groups of data in parentheses can be nested 8192 deep
- Expressions can be nested 8191 deep, which is the default limit. A higher `eval` has no effect
- `%[` can be nested 10,000 deep
- Files can include each other 1000 deep
- Calls of single-line macros can be nested 10,000 deep, which is the default limit. A higher `macro-levels` has no effect
