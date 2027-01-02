# Changelog

## 0.1.3

- Two lines in `Cargo.toml` replace `nasm-rs` in all dependencies of a project, without a crate of your own
- `nasm.exe` and `ndisasm.exe` of the releases show their version and description in Windows
- Tables for `elf64` and `win64` stay right when a function saves a register at two places
- More functions for `elf64` have whole tables, also when they give a register back before their end
- `Assembler` returns an error when `-M -MF` or `-M -Z` names the output
- `%if` and `%assign` take `seg` of a symbol in the formats `obj` and `ieee`
- `bin` output with a huge section needs less memory

## 0.1.2

- `--unwind` also works for `elf64` objects, so debuggers and profilers on Linux see the callers of assembly
- `Build::unwind(true)` in `nasm-oxide-rs` adds these tables on Linux too
- `Assembler` in the library turns a source in memory into bytes, with the messages as a list
- `Build::reproducible` in `nasm-oxide-rs` makes the objects the same in every directory
- `TIMES` with a huge count finishes sooner
- Unwind tables are right after `int3`, `nop` and `imul`, and more functions that never return have them
- `--unwind` leaves out sections with data, so `align` there causes no warning
- Fixed `%ifdirective safeseh` for `win32` with `-E` and `-M`, and a repeated warning about section attributes

## 0.1.1

- `--unwind` writes the unwind tables of Windows for functions in `win64` objects, so debuggers and profilers see their callers
- `Build::unwind(true)` in `nasm-oxide-rs` does the same from a build script
- The crates build with Rust 1.85 and newer
- `nasm -v` and `ndisasm -v` name the port and its version at the end of the line
- The archives of releases have signed provenance
- GitHub and other tools recognize the license as BSD-2-Clause
- With `-g`, a `%line` that names a directory ends with an error in the formats `win32` and `win64`
- With `-M`, a file that includes itself no longer ends with an error
- With `-M`, files that include each other several times finish quickly
- Fixed messages about quoted strings in the attributes of symbols
- Output format `ieee` accepts more sources with relative relocations
- `%depend`, `%pathsearch` and `%realpath` keep their result after a macro without a value

## 0.1.0

- A port of NASM 3.02 to pure Rust that passes its 301 `travis` tests and writes the same object files
- The programs `nasm` and `ndisasm` with the options and messages of the original
- `nasm-oxide-rs` replaces the crate `nasm-rs` in build scripts, and NASM does not have to be installed
- The library can limit memory, steps and time and keep all files in memory
- `-X json` prints messages as JSON, and `--max-errors` stops after a number of errors
- The library and the programs run in WebAssembly
