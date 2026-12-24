# Status

A port of NASM 3.02 to Rust. The tests of the original and its output decide what is correct.

`crates/nasm-oxide` contains the library and the programs `nasm` and `ndisasm`. `crates/nasm-oxide-rs` replaces the crate
`nasm-rs` in build scripts.

## Tests

`sh maint/fetch-upstream.sh` downloads NASM and rav1e, then `cargo test` runs the `travis` tests of
NASM and prints the score. `tests/PASSING.txt` lists the tests that pass. The variables that
select tests are described in `crates/nasm-oxide/tests/travis/mod.rs`.

The test `messages` compares the messages of the port with those of the original, which are kept in
`crates/nasm-oxide/tests/messages`. The test `cases` does the same for more than 6000 small sources in
`crates/nasm-oxide/tests/cases`, with their listing and output.

The workflow `Original` builds NASM 3.02, runs the same tests with it, checks the expected messages
and assembles the 39 files of rav1e for `elf64`, `win64` and `macho64`. `tests/rav1e.sha256` has the
sums of the preprocessed files and the objects, `tests/rav1e-debug.sha256` those of the objects with
debug information, and CI checks that the port writes the same ones.

All 301 tests pass. The program exits with code 99 where it needs a part that is not ported yet.

CI builds rav1e and rav1d with the replacement on Linux, Windows and macOS without NASM and runs the
tests of the rav1e assembly. The optimized port needs about the time of the original. The
replacement builds an optimized program on its own, whatever the profile. The program in `tests/link` links and calls a small library.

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
- Output formats `obj` and `obj2` with Borland debug records. Only the tests of the original check
  them so far. The time zone of the sources is always UTC in the comments with their times.
- Output formats `aout` and `aoutb`. Only the tests of the original check them so far.
- Output format `ieee` with LADsoft debug information. The original has only one test for it, which checks messages, so the files are
  not compared yet.
- Output format `as86` and the trace format `dbg`. The original has no tests of their files, so the files are not compared yet.
- Preprocessor with the standard macros, macro packages, `-E` and the TASM mode
- Limits on memory and steps in the library, 1 GiB and 10 billion by default. The program `nasm` has none
- Disassembler `ndisasm`. The original has no tests for it, so the output is not compared yet
- Replacement of `nasm-rs` with its own writer of static libraries

## Differences

- The macros with the local date and time use UTC, because the standard library does not know the time zone
