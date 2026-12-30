# Contributing

## Building and testing

The tests read the test files of the original, which a script downloads into `upstream/`.

```sh
sh maint/fetch-upstream.sh
cargo test --workspace
```

`tests/PASSING.txt` lists the `travis` tests that pass, and the list only grows. A listed test that fails makes the run fail. Tests marked as heavy need a lot of memory and run in CI.

Every change has to pass these checks before it is merged.

```sh
cargo fmt --all --check
cargo clippy --workspace --all-targets --all-features -- -D warnings
cargo test --workspace
cargo test -p nasm-oxide-rs --all-features
```

## Code

- The output follows NASM 3.02 byte for byte, including its messages. Expected results come from the original and are never written from the output of the port.
- New behavior is opt-in, behind an option or a method that the original does not have.
- Library code must not panic on any source, and its loops count their steps for `Budget`.
- There is no `unsafe` code and no dependency.
- The code compiles with the oldest Rust that `Cargo.toml` names, and CI builds with it too.
- `maint/gen_tables.py` writes the tables in `crates/nasm-oxide/src/generated`. Only `mod.rs` there is edited by hand.

## The original

`maint/build-original.sh` builds NASM 3.02. `MESSAGES_NASM` and `TRAVIS_NASM` run the tests with another program, and `MESSAGES_UPDATE=1` writes the expected results with it.

`python3 -I maint/fuzz.py --port target/release` compares the release build with it on Linux for a minute. The cases are damaged sources, random instructions and random bytes for `ndisasm`, and each of them runs again by its number.

`python -I maint/fuzz_unwind.py --nasm target/release/nasm.exe` checks the tables from `--unwind` for a minute. It makes random functions, and Windows or libgcc unwinds the stack at every instruction. On Linux the program is `target/release/nasm`. `--seed` and `--only` run one function again.

## Fuzzing the library

The folder `fuzz` has targets for `cargo-fuzz`. They check that the library does not panic, that sessions stay within their `Budget` and that a second session gives the same files and messages. `fuzz/seeds.py` makes the first inputs from the sources of the tests.

```sh
python3 -I fuzz/seeds.py fuzz/corpus
cargo +nightly fuzz run --sanitizer none bin -- -max_len=4000
```

## Tests of the tests

The workflow `Mutants` changes the code in one place at a time and lists the changes that no test notices. It starts by hand.
