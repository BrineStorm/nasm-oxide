# What the port adds to NASM

The port writes the same files as NASM 3.02. This page lists what it has beyond the original.
[STATUS.md](STATUS.md) has the differences in behaviour and the limits, and
[PERFORMANCE.md](PERFORMANCE.md) compares the speed.

## Library

- The assembler is a library as well as a program. One process can assemble many sources, also in
  several threads at once.
- One call turns a source in memory into the bytes and a list of messages.
- A session can have limits on its memory, its steps and its time, and another thread can stop it.
- A `Host` of your own supplies the files, the environment and the clock. A source then reads only
  what the host gives it, and everything can stay in memory.
- The library, the programs and `nasm-oxide-rs` have no `unsafe` code and no dependencies.

## Command line

- `-X json` prints each message as a line of JSON.
- `--max-errors=N` stops at the first error after `N`.
- `--unwind` writes `.pdata` and `.xdata` for the functions in a `win64` object and `.eh_frame` for those
  in an `elf64` object. Debuggers, profilers and crash reports then see the callers of assembly, and the
  source stays as it is.
- On Windows the names of files can use the letters of any language, and a full path can be longer
  than 260 characters.
- `nasm` and `ndisasm` also run in WebAssembly.

## Build scripts

- `nasm-oxide-rs` replaces `nasm-rs` with one line of `Cargo.toml`, and NASM does not have to be
  installed.
- It writes the static library itself, so the build needs no archiver.
- `Build::rerun_if_changed(true)` tells Cargo about each source and every file that it includes.
- `Build::unwind(true)` adds the unwind tables on 64-bit Windows and Linux.
- `Build::reproducible(true)` makes the objects the same in every directory.

## Speed

- The 39 files of rav1e take 0.87 of the time of NASM 3.02 for Windows.

## Reports about NASM 3.02

The port was tried with the sources and options that these public reports describe.

| Report | In the port |
|---|---|
| [#209](https://github.com/netwide-assembler/nasm/issues/209), deeply nested expressions | An error message |
| [#294](https://github.com/netwide-assembler/nasm/issues/294), `%+s%+t` | The source assembles |
| [#342](https://github.com/netwide-assembler/nasm/issues/342), `-MD` without its value at the end | An error message |
| [#367](https://github.com/netwide-assembler/nasm/issues/367), a reference to `extern ..start` in `obj` | An error message |
| [#368](https://github.com/netwide-assembler/nasm/issues/368), a large number after `wrt` in `obj` | An error message |
