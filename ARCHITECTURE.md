# Architecture

`crates/nasm-oxide` contains the library and the programs `nasm` and `ndisasm`. `crates/nasm-oxide-rs`
assembles sources in build scripts and writes static libraries. Neither has external dependencies.

## From source to object file

1. `cmdline.rs` reads the options, response files and `NASMENV`.
2. `session.rs` runs the passes. They repeat until no label moves, then the last one writes the output.
3. `preproc/` turns the source into lines without macros. `tokenize.rs` and `tok.rs` make and store the
   tokens, `smacro.rs` and `mmacro.rs` expand macros of one and of many lines, `directives.rs` and
   `exec.rs` run the directives.
4. `stdscan.rs`, `parser.rs` and `eval.rs` turn a line into an instruction with its operands.
5. `encode/` finds the matching form of the instruction and its size and bytes. `assemble.rs` handles
   data, `TIMES` and `INCBIN` and passes the bytes on.
6. `output/` contains a file for each object format and the debug information.

`error.rs` prints and counts messages, `listing.rs` writes the listing and `labels.rs` keeps the symbols.
`disasm/` is the disassembler and uses the same tables.

## Design rules

- One structure, `Core`, contains the whole state of a session. There is no global state, so sessions can
  run side by side.
- Files, streams, the date and the environment come from the trait `Host`. The time limit of `Budget`
  uses the clock of the system, and `ndisasm` opens its files itself.
- `Budget` limits memory, steps and time. Loops that a source controls count their steps, and
  `check_budget` ends the session through the error type `Halt`.
- A session runs in a thread with a large stack, because nested sources need recursion. WebAssembly
  has no threads and uses the stack of the caller.

## Tables

`maint/gen_tables.py` reads the data files of NASM and writes `src/generated`. The tables are compact
binary files, which keeps the build short.

## Build scripts

Cargo builds the dependencies of build scripts without optimization. With the feature `program` the
`build.rs` of `nasm-oxide` therefore builds an optimized program `nasm`, and `nasm-oxide-rs` runs it.
If that fails, the library does the work.
