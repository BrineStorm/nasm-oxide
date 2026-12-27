//! Bytes for the disassembler. The first line has its options.

#![no_main]

use libfuzzer_sys::fuzz_target;
use std::fs::{File, OpenOptions};
use std::io::{Seek, Write};
use std::sync::OnceLock;

/// The disassembler reads a real file. It has no name any more, so it goes away with the process.
fn file() -> &'static File {
    static FILE: OnceLock<File> = OnceLock::new();
    FILE.get_or_init(|| {
        let name = format!("nasm-oxide-fuzz-{}", std::process::id());
        let path = std::env::temp_dir().join(name);
        let mut options = OpenOptions::new();
        options.read(true).write(true).create_new(true);
        let file = options.open(&path).unwrap();
        std::fs::remove_file(&path).unwrap();
        file
    })
}

fn run(args: &[Vec<u8>]) -> (u8, Vec<u8>, Vec<u8>) {
    let mut file = file();
    file.rewind().unwrap();
    let input = file.try_clone().unwrap();
    let (mut out, mut messages) = (Vec::new(), Vec::new());
    let code = nasm_oxide::ndisasm(args, Some(input), &mut out, &mut messages);
    (code, out, messages)
}

fuzz_target!(|input: &[u8]| {
    let line = input.iter().position(|byte| *byte == b'\n');
    let (options, bytes) = input.split_at(line.map_or(0, |line| line + 1));
    let mut args = vec![b"ndisasm".to_vec()];
    // Other words would be names of files. A single `-` stands for the open file.
    let options = options.split(u8::is_ascii_whitespace);
    args.extend(
        options
            .filter(|word| word.starts_with(b"-"))
            .map(<[u8]>::to_vec),
    );
    args.push(b"-".to_vec());
    let mut file = file();
    file.set_len(0).unwrap();
    file.rewind().unwrap();
    file.write_all(bytes).unwrap();
    assert!(run(&args) == run(&args), "the second run differs");
});
