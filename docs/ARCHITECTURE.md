# Architecture

How the port maps onto NASM 3.02. Most modules have the name of the C file that they follow, so a change in a new version of NASM is easy to place.

## Main differences

In the port column green is the same as the original, and yellow gives the same results with another design inside.

```mermaid
flowchart LR
  subgraph C["Original, C"]
    o1["Passes that repeat until no label moves"]
    o2["Instruction templates from insns.dat"]
    o3["Options, messages and exit codes"]
    o4["Global variables"]
    o5["Preprocessor tokens linked by pointers"]
    o6["Perl scripts write the tables as C source"]
    o7["Direct calls for files, date and environment"]
  end
  o8["The crate nasm-rs starts an installed nasm"]
  subgraph R["Port, Rust"]
    p1["The same passes in the same order"]
    p2["The same templates, tried in the same order"]
    p3["The same options, messages and exit codes"]
    p4["One structure, Core, for each session"]
    p5["Tokens in one arena, linked by numbers"]
    p6["The same tables in compact binary files"]
    p7["The trait Host, so a session can run in memory"]
    p8["nasm-oxide-rs has the same API and assembles itself"]
  end
  o1 -- "passes" --> p1
  o2 -- "encoding" --> p2
  o3 -- "command line" --> p3
  o4 -- "state" --> p4
  o5 -- "macros" --> p5
  o6 -- "tables" --> p6
  o7 -- "system" --> p7
  o8 -- "build scripts" --> p8
  classDef c fill:#e8edff,stroke:#3d5bd9,color:#1b2230
  classDef same fill:#e2f4e9,stroke:#1f8a4c,color:#1b2230
  classDef other fill:#fbf0d6,stroke:#9a6a00,color:#1b2230
  class o1,o2,o3,o4,o5,o6,o7,o8 c
  class p1,p2,p3 same
  class p4,p5,p6,p7,p8 other
```

## Crates

| Crate | Folder | Role |
|---|---|---|
| `nasm-oxide` | `crates/nasm-oxide` | The assembler as a library, and the programs `nasm` and `ndisasm` |
| `nasm-oxide-rs` | `crates/nasm-oxide-rs` | The API of `nasm-rs` 0.3.2 for build scripts |

Neither has external dependencies or `unsafe` code.

## From source to object file

```mermaid
flowchart LR
  source["Source"] --> preproc["preproc/<br>macros, %if, %include"]
  preproc -- "line" --> parser["parser.rs, eval.rs<br>one instruction"]
  parser --> encode["encode/<br>template, size, bytes"]
  encode --> assemble["assemble.rs<br>data, TIMES, INCBIN"]
  assemble --> output["output/<br>object file"]
  labels["labels.rs"] <--> parser
  labels -- "a label moved, so one more pass" --> preproc
```

| Stage | Original | Port, crates/nasm-oxide/src/ |
|---|---|---|
| Options, response files, `NASMENV` | parse_cmdline() in nasm.c | cmdline.rs |
| The loop over the passes | assemble_file() in nasm.c | session.rs |
| Tokens of the preprocessor | tokenize(), detoken() in preproc.c | preproc/tokenize.rs, tok.rs |
| Single-line macros | expand_smacro() in preproc.c | preproc/smacro.rs |
| Multi-line macros, `%rep` | expand_mmacro() in preproc.c | preproc/mmacro.rs |
| Directives of the preprocessor | do_directive() in preproc.c | preproc/exec.rs, cond.rs, include.rs |
| Directives of the assembler | process_directives() in directiv.c | directiv.rs, pragma.rs |
| A line becomes an instruction | parse_line() in parser.c | parser.rs, with stdscan.rs and eval.rs |
| Choice of the template | find_match() in assemble.c | encode/matching.rs |
| Size and prefixes | calcsize() in assemble.c | encode/size.rs |
| ModRM, SIB and displacement | process_ea() in assemble.c | encode/ea.rs |
| Bytes of the instruction | gencode() in assemble.c | encode/generate.rs |
| Data, `TIMES`, `INCBIN` | process_insn(), out_eops() in assemble.c | assemble.rs |
| Object file and debug information | struct ofmt, struct dfmt | the trait Backend in output/mod.rs |
| Unwind tables, only with `--unwind` | | unwind.rs between the assembler and the Backend |

Every pass reads the source from the start.

| Pass | What it is for |
|---|---|
| First | Finds the labels |
| Opt | Chooses the shortest encodings, and repeats until no label moves |
| Stab | Runs once more, and a label that still moves gives a warning |
| Final | Writes the object file and the listing |

## Output formats

| Formats | Original, output/ | Port, crates/nasm-oxide/src/output/ |
|---|---|---|
| `bin`, `ith`, `srec` | outbin.c | bin.rs |
| `elf32`, `elfx32`, `elf64` | outelf.c | elf.rs, elf/debug.rs |
| `coff`, `win32`, `win64` | outcoff.c, codeview.c | coff.rs, coff/codeview.rs |
| `macho32`, `macho64` | outmacho.c | macho.rs, macho/debug.rs |
| `obj`, `obj2` | outobj.c | obj.rs, obj/ |
| `ieee` | outieee.c | ieee.rs, ieee/ |
| `aout`, `aoutb`, `as86` | outaout.c, outas86.c | aout.rs, as86.rs |
| `dbg` | outdbg.c | dbg.rs |

ELF and Mach-O share the line programs of DWARF in dwarf.rs.

## Limits and errors

- `Budget` limits the memory, the steps and the time of a session. Loops that a source controls count their steps, and `check_budget` ends a session that uses too much.
- A fatal error goes up through the calls as the type `Halt` with the exit code. The session ends in one place, and the program that uses the library goes on.
- A session runs in a thread with a large stack, because nested sources need recursion. WebAssembly has no threads and uses the stack of the caller.
- Clippy rejects `unwrap`, indexing and arithmetic without a check in the library, since each of them can panic.

## Tables

`maint/gen_tables.py` runs the Perl scripts of NASM on its data files and stores the results in `src/generated`. The large tables are binary files, which keeps the build short. CI writes them again and compares.

| Data of the original | Contents | Used in |
|---|---|---|
| x86/insns.dat | Templates and bytecode of the instructions | x86/tables.rs, encode/, disasm/ |
| x86/regs.dat, asm/tokens.dat | Registers and keywords | x86/tables.rs, stdscan.rs |
| asm/directiv.dat, asm/warnings.dat | Directives and warnings | directiv.rs, error.rs |
| macros/, output/*.mac | Standard macros | preproc/ |

## Build scripts

Cargo builds the dependencies of build scripts without optimization. With the feature `program` the `build.rs` of `nasm-oxide` therefore builds an optimized program `nasm`, and `nasm-oxide-rs` runs it. If that fails, the library does the work.

| Part of `nasm-oxide-rs` | File |
|---|---|
| The API of `nasm-rs` | lib.rs |
| Static libraries, without an archiver | archive.rs |
| Symbols of the object files | object.rs |
| Included files, so that Cargo runs the build script again | depend.rs |

## Files of the original

| Original | Port, crates/nasm-oxide/src/ |
|---|---|
| asm/nasm.c | cmdline.rs, help.rs, session.rs, limits.rs |
| asm/preproc.c | preproc/ |
| asm/assemble.c | assemble.rs, encode/ |
| asm/parser.c, stdscan.c, floats.c, strfunc.c, quote.c | the same names |
| asm/eval.c, exprlib.c | eval.rs, exprlib.rs |
| asm/labels.c, listing.c, srcfile.c | the same names |
| asm/directiv.c, pragma.c | the same names |
| asm/error.c | error.rs |
| nasmlib/readnum.c, numstr.c | numstr.rs |
| nasmlib/path.c, nctype.c | path.rs, ctype.rs |
| nasmlib/rbtree.c, md5c.c | output/rbtree.rs, output/md5.rs |
| output/outform.c, outlib.c | output/mod.rs |
| disasm/ndisasm.c, disasm.c, prefix.c, sync.c | disasm/mod.rs, decode.rs, prefix.rs, sync.rs |

The standard library replaces the rest of nasmlib, such as hash tables, growing arrays and files. assembler.rs, budget.rs, host.rs, bytes.rs, sign.rs and unwind.rs with unwind/ exist only in the port. assembler.rs is a layer above `run_with`, and the rest of the crate does not use it.

## Checks

| What | Where |
|---|---|
| The tests of NASM | tests/PASSING.txt lists those that pass, and the list only grows |
| Messages and small sources | crates/nasm-oxide/tests/messages and cases, with results from NASM 3.02 |
| The tables from `--unwind` | tests/unwind runs functions step by step while Windows unwinds the stack, tests/unwind/linux.c does so with libgcc on Linux, and maint/fuzz_unwind.py makes random functions for it. maint/compare_unwind.py checks that the rest of an object stays the same, also in maint/fuzz.py |
| Tokens of the preprocessor | crates/nasm-oxide/tests/tokens.rs, where debug assertions stop at a token that is used after it was freed |
| The assembly of rav1e | tests/rav1e.sha256 has the checksums of what NASM 3.02 writes |
| Real projects | CI builds rav1e, rav1d, mozjpeg, OpenH264, OpenSSL, BoringSSL, aws-lc-rs and others. [STATUS.md](STATUS.md#projects-that-ci-builds) lists them |
| The expected results | The workflow `Original` builds NASM 3.02 and checks them |

[STATUS.md](STATUS.md) has the numbers and the differences.
