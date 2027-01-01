# nasm-oxide-rs

Assembles NASM sources in a build script. The API is the same as in `nasm-rs` 0.3.2, and NASM does not have to be installed. The assembler is the library `nasm-oxide`, a port of NASM 3.02.

To replace `nasm-rs`, change one line of `Cargo.toml`. The build script stays the same.

```toml
[build-dependencies]
nasm-rs = { package = "nasm-oxide-rs", version = "0.1" }
```

A new build script needs only a few lines.

```rust,ignore
fn main() {
    nasm_rs::compile_library("libsums.a", &["src/sums.asm"]).unwrap();
    println!("cargo:rustc-link-lib=static=sums");
}
```

## Replacing nasm-rs in dependencies

The line above affects only your own build script. For dependencies that use `nasm-rs` 0.3 themselves, add these lines to the `Cargo.toml` of your project.

```toml
[patch.crates-io]
nasm-rs = { git = "https://github.com/BrineStorm/nasm-oxide", tag = "v0.1.3" }
```

If the project already has a `Cargo.lock`, run `cargo update nasm-rs` once. `cargo tree -i nasm-oxide-rs` then lists the crates that use the replacement.

`mozjpeg-sys` also starts `nasm` itself and leaves its assembly out when there is none. Run `cargo install nasm-oxide` for it, which installs the program.

## Included files

`Build::rerun_if_changed(true)` tells Cargo about each source and every file that it includes. `nasm-rs` does not have this method, and it is off by default. Once it is on, Cargo watches only the named files, so the build script has to name its other files itself. The method uses the options `-MD` and `-MF`, so the build script cannot use them for a file of its own.

## Unwind tables

`Build::unwind(true)` adds unwind tables on 64-bit Windows and UEFI, and on Linux and other systems with ELF, so that debuggers, profilers and crash reports see the callers of assembly. It is the option `--unwind` of the built-in assembler, whose README describes it. Other targets stay the same, and it is off by default. `nasm-rs` does not have this method.

## Reproducible builds

`Build::reproducible(true)` makes the objects the same in every directory and at any time. It adds the option `--reproducible` and names the sources relative to the current directory, which is that of the package in a build script. A source outside that directory, such as one in `OUT_DIR`, keeps its full name. Debug information still has the directory of the build. It is off by default. `nasm-rs` does not have this method.

## Speed

Cargo builds build scripts and their dependencies without optimization, even with `--release`. The crate therefore builds the assembler a second time as an optimized program and runs that. This adds about 15 seconds to the first build and makes the assembler many times faster.

`default-features = false` turns it off. That suits a few small sources. The program is also left out when the profile already optimizes the package `nasm-oxide`, and the build script then uses the library.

## Differences from nasm-rs

- The built-in assembler does the work. Another program runs only if the variable `NASM` or the method `nasm` names it.
- The crate writes the static library itself. An archiver runs only if the method `archiver` names it. The variable `AR` has no effect.
- The library contains only the files of the current call.
- With the feature `parallel` an error in a source is returned. `nasm-rs` only logs it.
- With the feature `parallel` the number of threads comes from `NUM_JOBS`, without the jobserver of Cargo.
- A source that needs more than 1 GiB of memory or 10 billion steps ends with an error. The largest files of rav1e need 17 MiB and 360 million steps. The memory is an estimate, and the real use can be a few times as high for a short time.
- Two different sources whose objects have the same name, such as `a/x.asm` and `b/x.asm`, end with an error.
- The crate does not use `log`.

The license is that of `nasm-rs`, MIT or Apache-2.0. The assembler has the license of NASM, BSD-2-Clause.
