# Performance

The port assembles the 39 files of rav1e in 0.87 of the time of NASM 3.02. It is faster on every file, and the objects are the same.

## Method

`maint/bench.py` runs both programs in turns on each file and checks that the objects are the same. The table shows the best of three runs, which include the start of the program, and the largest working set.

```sh
sh maint/fetch-upstream.sh
cargo build --release
python maint/bench.py path/to/nasm.exe target/release/nasm.exe --core 0 --rounds 3
```

The original is the 64-bit build for Windows from [nasm.us](https://www.nasm.us/). The port was built in this repository with Rust 1.101, and its release profile has link-time optimization. Both ran on one performance core of the same x86-64 computer, on mains power. Other builds of NASM and other systems can give different ratios.

## Results

The format is `elf64`. These are the five slowest files, five from the middle and the two fastest.

| File | Original, ms | Port, ms | Port / original | Original, MiB | Port, MiB |
|---|---|---|---|---|---|
| itx16_avx2 | 9496 | 8465 | 0.89 | 17 | 25 |
| itx_avx2 | 6537 | 5754 | 0.88 | 16 | 24 |
| itx_avx512 | 6511 | 5775 | 0.89 | 18 | 25 |
| itx_sse | 6319 | 5506 | 0.87 | 15 | 23 |
| mc16_sse | 6159 | 5302 | 0.86 | 18 | 23 |
| cdef_avx2 | 1886 | 1653 | 0.88 | 15 | 15 |
| mc16_avx512 | 1850 | 1585 | 0.86 | 14 | 15 |
| looprestoration16_sse | 1746 | 1508 | 0.86 | 12 | 14 |
| looprestoration16_avx512 | 1130 | 955 | 0.84 | 13 | 10 |
| looprestoration16_avx2 | 1078 | 920 | 0.85 | 13 | 10 |
| me | 90 | 73 | 0.81 | 11 | 10 |
| tables | 71 | 54 | 0.76 | 11 | 10 |
| **All 39 files** | **91252** | **79480** | **0.87** | | |

With version 0.1.0 on an efficiency core, three of the files, `cdef_avx2`, `sad_sse2` and `satd`, took 0.76 of the time of the original.

The port needs less memory for small files and up to 8 MiB more for the largest ones.

## In build scripts

These numbers are for an optimized build. Cargo builds the dependencies of build scripts without optimization, so `nasm-oxide-rs` builds the assembler a second time as an optimized program and runs that. Its [README](../crates/nasm-oxide-rs/README.md) describes the cost and how to turn it off.

## AVIF in the crate image

The crate `image` encodes AVIF with rav1e, and it leaves out the assembly unless its feature `nasm` is on. The table shows how much faster the same picture encodes with the assembly, which the port assembled. Both builds write the same file.

| Speed of the encoder | Linux, without, ms | Linux, with, ms | Faster | Windows, without, ms | Windows, with, ms | Faster |
|---|---|---|---|---|---|---|
| 4, the default | 758 | 295 | 2.6 | 849 | 331 | 2.6 |
| 6 | 341 | 111 | 3.1 | 381 | 124 | 3.1 |
| 8 | 267 | 82 | 3.3 | 292 | 99 | 2.9 |
| 10 | 79 | 20 | 4.0 | 97 | 25 | 3.9 |

The picture is number 23 of the Kodak set with 768 by 512 pixels, and the quality is 80. The numbers are medians of seven runs, in turns with and without assembly, on GitHub runners with four threads of an AMD EPYC 9V45. The versions are `image` 0.25.10 and rav1e 0.8.1. The job `avif-speed` of CI repeats the measurement with `maint/measure_avif.py`.
