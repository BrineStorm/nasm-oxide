# nasm-oxide

The Netwide Assembler 3.02 for x86, ported to Rust. The library has no dependencies and no `unsafe` code, and it writes the same object files as the original. The package also contains the programs `nasm` and `ndisasm`.

For build scripts there is the crate `nasm-oxide-rs`, which has the same API as `nasm-rs`.

`cargo install nasm-oxide` installs both programs, and `cargo binstall nasm-oxide` downloads them without a build.

## Example

`Assembler` turns a source in memory into the bytes of the output file.

```rust
use nasm_oxide::{Assembler, Severity};

let assembler = Assembler::new("bin")
    .arg("-dANSWER=42")
    .file("exit.inc", "%macro exit 1\nmov edi, %1\nmov eax, 60\nsyscall\n%endmacro\n");
let source = "bits 64\n%include 'exit.inc'\nexit ANSWER\n";
let program = assembler.assemble(source).unwrap();
assert_eq!(program.bytes, [0xbf, 42, 0, 0, 0, 0xb8, 60, 0, 0, 0, 0x0f, 0x05]);

let error = assembler.assemble("bits 64\nmov eax,\n").unwrap_err();
assert_eq!(error.messages[0].line, Some(2));
assert_eq!(error.messages[0].severity, Severity::Error);
```

The source sees only the files from `file`, and no variables of the environment and no date. A message has its text, its line and its severity, and it prints like in the program `nasm`.

## Files of your own

`run` takes the arguments of the program `nasm`. A `Host` provides the files, and here they stay in memory. `StdHost` uses the real files.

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

## Untrusted sources

`Assembler` and `run` end with an error after 1 GiB of memory or 10 billion steps. `Assembler::budget` and `run_with` take other limits, including one on the time, and `Host::cancelled` can stop a session from another thread. The `Host` decides which files a source can include.

## Options that NASM does not have

- `-X json` prints each message as a JSON object on a line of its own, with the keys `file`, `line`, `severity` and `message`. Warnings also have their name in `warning`. As the first option it also applies to errors in the options after it.
- `--max-errors=N` stops at the first error after `N`. 0 means no limit.
- `--unwind` adds unwind tables to a `win64` or `elf64` object. They are the sections `.pdata` and `.xdata` on Windows and the section `.eh_frame` on Linux. Debuggers, profilers and crash reports then see the callers of assembly, and an exception can pass through it.

### Unwind tables

![The stack in gdb inside an assembly function of rav1e, without and with unwind tables](https://raw.githubusercontent.com/BrineStorm/nasm-oxide/main/docs/images/unwind.svg)

The assembler follows the stack pointer and the saved registers through every function, so the source needs no macros for it. A function starts at a global label, at the target of a `call` or at the start of a section. It follows the calling convention of 64-bit Windows in a `win64` object and that of System V in an `elf64` object, where it may also use 128 bytes below the stack. A global label that code of a function runs into with something on the stack belongs to that function. The code stays the same.

Only sections with code get tables. In an `elf64` object a section with a name of its own needs the attribute `exec` for that, unless the name starts with `.text.`. Code at the start of `.init` and `.fini` without a global label is a piece of a function from another file and has no tables.

- A part of a function has no tables when its stack is not clear there, and a warning names the function. The usual causes are jumps from several places that reach the same code with a different stack, an unknown value in `rsp` while no other register has the address of the frame, and bytes that the source writes as data, apart from the usual padding.
- When only a table or another file has the address of a label, the label gets the stack of the nearest jump in the same function that goes to an unknown place or to another function. A jump to another function with nothing on the stack comes last. Without any such jump the label counts as the start of a function.
- Every `call` counts as one that returns, so a label after it gets the stack of that call too. When other jumps reach the label with a different stack, the code there gets its tables from the frame register or has none. An `int3` or a `ud2` after a call that never returns avoids this.
- A part of a function that starts at a label with a guess has no tables if it returns with something on the stack.
- Code that runs both with and without a register saved on the stack has no tables while the register is different, also with a warning. The same is true when the function writes it to memory through a pointer that the assembler does not know, and in an `elf64` object also when something else may be there by now. In an `elf64` object this can also happen when a function gives a register back before its end, has a second copy of it for a while, or gets a result in it from a function of the same file.
- A register of the caller that is only at an address with an index or at a place with a name, as after `mov [rel saved], rbx`, can have a wrong value in the callers that a debugger shows, without a warning.
- When a function gets a register of the caller back in a way that the assembler does not follow, for example from a vector register or through an index, and then uses the old place for something else, the callers that a debugger shows can have a wrong value of it, without a warning.
- In a `win64` object the table names the place where a function saved a register first, also after the register is back. If the function then uses that memory for something else through an index or a pointer, the callers that a debugger shows can have a wrong value of the register, without a warning.
- A register of the caller that is only in another register, as after `mov r11, rbx`, can have a wrong value in the callers that a debugger shows, without a warning. When a caller has the address of its frame there, the callers above it can be wrong too.
- When only one way through a function saves a register of the caller and calls a function of the same file that changes the register for good, the callers that a debugger shows can have a wrong value of it where the ways meet, without a warning.
- Code after a `call` or an `int3`, with or without padding between them, counts as a new function if something calls it, or if it has a global label that no other code runs into with something on the stack.
- In a `win64` object a `jmp` to a function in another file or to code without tables looks like the end of the function to Windows. The caller is only visible there if the stack is as it was at the start. The same is true at a `pop` or an `add` to `rsp` right before such a `jmp`.
- A `win64` file that has `.pdata` or `.xdata` itself, an `elf64` file that has `.eh_frame`, functions in COMDAT sections and other formats stay as they are, also with a warning.
- In a `win64` function that aligns the stack, needs another register for the address of the frame, or saves them on some of its ways only, `xmm6` to `xmm15` can have a wrong value in the callers that a debugger shows.

## WebAssembly

The programs run under WASI. On `wasm32-unknown-unknown` use `Assembler` or a `Host` of your own. WebAssembly has no threads, so deeply nested sources need a larger stack. The linker option `-zstack-size` sets the stack inside the memory of the module. The engine has a stack of its own with its own option, such as `--stack-size` in Node. When either stack is too small, the engine traps.

## License

BSD-2-Clause, the license of NASM. Its authors are listed in `AUTHORS`.
