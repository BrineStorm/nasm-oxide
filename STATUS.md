# Status

A port of NASM 3.02 to Rust. The tests of the original and its output decide what is correct.

`crates/nasm-oxide` contains the library and the programs `nasm` and `ndisasm`. `crates/nasm-oxide-rs` replaces the crate
`nasm-rs` in build scripts.

## Tests

`sh maint/fetch-upstream.sh` downloads NASM and rav1e, then `cargo test` runs the `travis` tests of
NASM and prints the score. `tests/PASSING.txt` lists the tests that pass. The variables that
select tests are described in `crates/nasm-oxide/tests/travis/mod.rs`.

The test `messages` compares the messages of the port with those of the original, which are kept in
`crates/nasm-oxide/tests/messages`. The test `cases` does the same for more than 9000 small sources in
`crates/nasm-oxide/tests/cases`, with their listing and output.

The assembly of dav1d, x264, FFmpeg, libjpeg-turbo, AWS-LC, ISA-L, ipsec-mb, OpenH264, SVT-AV1 and libvpx was compared
once with NASM 3.02 for Windows. For `win64` and `elf64` the objects are the same, without AWS-LC for `elf64`.

The workflow `Original` builds NASM 3.02, runs the same tests with it, checks the expected messages
and assembles the 39 files of rav1e for `elf64`, `win64` and `macho64`. `tests/rav1e.sha256` has the
sums of the preprocessed files and the objects, `tests/rav1e-debug.sha256` those of the objects with
debug information, and CI checks that the port writes the same ones.

All 301 tests pass.

CI builds rav1e and rav1d with the replacement on Linux, Windows and macOS without NASM and runs the
tests of the rav1e assembly. The optimized port needs about the time of the original. The
replacement builds an optimized program on its own when the profile does not optimize the package
`nasm-oxide`. Its method `rerun_if_changed` names all included files to Cargo. The program in
`tests/link` links and calls a small library.

## Done

- Workspace, test driver, CI
- Tables of instructions, registers, keywords, directives and warnings, written by `maint/gen_tables.py`
- Command line, response files, `NASMENV`, help, error messages, listing file, dependency file, pass loop
- Numbers, strings, expressions, labels, segments, directives and pragmas
- Data, `RESx`, `TIMES`, `EQU`, `INCBIN` and floating-point numbers
- All instructions with their prefixes, sizes, addresses and jump optimization
- Output formats `bin`, `ith` and `srec` with the map file
- Output formats `elf32`, `elf64` and `elfx32` with DWARF and stabs
- Output formats `coff`, `win32` and `win64` with CodeView
- Output formats `macho32` and `macho64` with DWARF
- Output formats `obj` and `obj2` with Borland debug records. The time zone of the sources is always UTC in the comments with their times.
- Output formats `aout` and `aoutb`
- Output format `ieee` with LADsoft debug information. A source needs a segment and `..start`
- Output format `as86` and the trace format `dbg`
- Preprocessor with the standard macros, macro packages, `-E` and the TASM mode
- Limits on memory and steps in the library, 1 GiB and 10 billion by default. The program `nasm` has none
- Disassembler `ndisasm`
- Replacement of `nasm-rs` with its own writer of static libraries
- Own options `-X json` and `--max-errors`, a limit on the time and a way to stop a session from another thread
- WebAssembly. The `travis` tests and the test `messages` pass with the program under Node

## Differences

- The macros with the local date and time use UTC, because the standard library does not know the time zone
- `ndisasm -e` with input from a pipe and `%pragma dbg maxdump` work like in the Linux build of the original on every system
- `-v` prints `an unknown date` where the original has the date of its build
- The message about `%clear` inside of several running macros may name another one of them

## Limits of the port

- Groups of data in parentheses can be nested 8192 deep
- `%[` can be nested 10,000 deep
- Calls of single-line macros can be nested 10,000 deep, which is the default limit. A higher `macro-levels` has no effect
