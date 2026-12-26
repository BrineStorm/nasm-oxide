# Performance

The port assembles the 39 files of rav1e in 0.86 of the time of NASM 3.02. It is faster on every
file, and the objects are the same.

## Method

`maint/bench.py` runs both programs in turns on each file and checks that the objects are the same.
The table shows the best of three runs, which include the start of the program, and the largest
working set.

```sh
sh maint/fetch-upstream.sh
cargo build --release
python maint/bench.py path/to/nasm.exe target/release/nasm.exe --core 0 --rounds 3
```

The original is the 64-bit build for Windows from [nasm.us](https://www.nasm.us/). The port was
built in this repository with Rust 1.101, and its release profile has link-time optimization. Both
ran on one performance core of the same x86-64 computer, on mains power. Other builds of NASM and
other systems can give different ratios.

## Results

The format is `elf64`. These are the five slowest files, five from the middle and the two fastest.

| File | Original, ms | Port, ms | Port / original | Original, MiB | Port, MiB |
|---|---|---|---|---|---|
| itx16_avx2 | 9525 | 8351 | 0.88 | 18 | 25 |
| itx_avx2 | 6585 | 5712 | 0.87 | 16 | 24 |
| itx_avx512 | 6496 | 5643 | 0.87 | 18 | 25 |
| itx_sse | 6316 | 5443 | 0.86 | 15 | 24 |
| mc16_sse | 6151 | 5269 | 0.86 | 18 | 23 |
| cdef_avx2 | 1910 | 1651 | 0.86 | 15 | 14 |
| mc16_avx512 | 1825 | 1578 | 0.86 | 14 | 15 |
| looprestoration16_sse | 1770 | 1497 | 0.85 | 12 | 14 |
| looprestoration16_avx512 | 1137 | 964 | 0.85 | 13 | 10 |
| looprestoration16_avx2 | 1083 | 914 | 0.84 | 13 | 10 |
| me | 92 | 70 | 0.76 | 12 | 10 |
| tables | 72 | 51 | 0.71 | 11 | 10 |
| **All 39 files** | **91733** | **78880** | **0.86** | | |

On an efficiency core three of the files, `cdef_avx2`, `sad_sse2` and `satd`, took 0.76 of the time
of the original.

The port needs less memory for small files and up to 9 MiB more for the largest ones.

## In build scripts

These numbers are for an optimized build. Cargo builds the dependencies of build scripts without
optimization, so `nasm-oxide-rs` builds the assembler a second time as an optimized program and runs
that. Its [README](crates/nasm-oxide-rs/README.md) describes the cost and how to turn it off.
