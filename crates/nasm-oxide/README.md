# nasm-oxide

The Netwide Assembler 3.02 for x86, ported to Rust. The library has no dependencies and no `unsafe`
code, and it writes the same object files as the original. The package also contains the programs
`nasm` and `ndisasm`.

Build scripts use the crate `nasm-oxide-rs`, which has the API of `nasm-rs`.

## Example

`run` takes the arguments of the program `nasm`. A `Host` provides the files, and here they stay in
memory. `StdHost` uses the real files.

```rust
use nasm_oxide::{Host, run};
use std::collections::HashMap;
use std::io;
use std::sync::Arc;

#[derive(Default)]
struct Memory {
    files: HashMap<Vec<u8>, Arc<[u8]>>,
    messages: Vec<u8>,
}

impl Host for Memory {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        let file = self.files.get(path);
        file.cloned().ok_or(io::ErrorKind::NotFound.into())
    }
    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        self.files.insert(path.to_vec(), contents.into());
        Ok(())
    }
    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
        self.files.remove(path);
        Ok(())
    }
    fn getenv(&mut self, _name: &[u8]) -> Option<Vec<u8>> {
        None
    }
    fn stdout(&mut self, text: &[u8]) {
        self.messages.extend_from_slice(text);
    }
    fn stderr(&mut self, text: &[u8]) {
        self.messages.extend_from_slice(text);
    }
    fn windows_paths(&self) -> bool {
        false
    }
}

let mut host = Memory::default();
host.write(b"a.asm", b"bits 64\nmov eax, 1\nret\n").unwrap();
let args = ["nasm", "-f", "bin", "-o", "a.bin", "a.asm"];
let args: Vec<Vec<u8>> = args.iter().map(|arg| arg.as_bytes().to_vec()).collect();
assert_eq!(run(&args, &mut host), 0);
assert_eq!(host.files[&b"a.bin"[..]][..], [0xb8, 1, 0, 0, 0, 0xc3]);
```

## Sources from strangers

`run` ends with an error after 1 GiB of memory or 10 billion steps. `run_with` takes other limits,
also one on the time, and `Host::cancelled` can stop a session from another thread. The `Host` decides
which files a source can include.

## Options that NASM does not have

- `-X json` prints each message as a JSON object on a line of its own, with the keys `file`, `line`,
  `severity` and `message`. Warnings also have their name in `warning`.
- `--max-errors=N` ends the session at the first error after `N`. 0 means no limit.

## WebAssembly

The programs run under WASI. On `wasm32-unknown-unknown` the library needs a `Host` of your own, as
in the example. There are no threads there, so deeply nested sources need a larger stack. The linker
option `-zstack-size` sets the one in the memory of the module, and the engine has another one with
its own option, such as `--stack-size` of Node. When a stack is too small, the engine stops the
program with an exception.

## License

BSD-2-Clause, the license of NASM. Its authors are listed in `AUTHORS`.
