# AI Disclosure

This document describes the use of AI tools in the development of this project.

## What this project contains

This is a port of NASM to Rust. It consists of source code for the library, the programs `nasm` and `ndisasm` and a replacement for the crate `nasm-rs`, plus tests, maintenance scripts and documentation. The library calls no AI model. Its instruction tables come from the data files of NASM through a script.

## AI tool usage by asset type

| Asset type | AI used | Contribution and scope | AI tools used |
|------------|---------|------------------------|---------------|
| Library code | Yes | Ported by AI from the C sources of NASM 3.02. The developer set the scope and the rules | Claude Opus 5.6, Claude Fable 5.2 |
| Tests and tools | Yes | The test drivers, the small test sources and the scripts that compare the port with the original were written by AI | Claude Opus 5.6, Claude Fable 5.2 |
| Code review | Yes | Separate AI agents reviewed the code at each milestone, and the findings were fixed | Claude Opus 5.6, Claude Fable 5.2 |
| Documentation | Yes | README, guides and code comments were written by AI | Claude Opus 5.6, Claude Fable 5.2 |
| Tests of NASM and licenses | No | The `travis` tests are downloaded from NASM, and the texts of `LICENSE` and `AUTHORS` are those of NASM | |

## How the result is checked

The port is checked against NASM 3.02 itself.

- All 301 `travis` tests of NASM 3.02 pass.
- The expected results of more than 10000 small sources were written by NASM 3.02 itself.
- The objects of the rav1e assembly are the same byte for byte in three formats.

Bugs that slip through these checks are welcome in the [issues](https://github.com/BrineStorm/nasm-oxide/issues).
