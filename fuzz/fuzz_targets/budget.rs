//! Budgets that end most sessions early. A session that ends within its budget has the result of
//! the session with a larger one. The first two bytes choose the steps and the memory.

#![no_main]

mod common;

use common::{budget, files, session, words, MEMORY, STEPS};
use libfuzzer_sys::fuzz_target;

const MESSAGE: &[u8] = b"the source needs more than ";

fuzz_target!(|input: &[u8]| {
    let [steps, memory, source @ ..] = input else {
        return;
    };
    let args = words("nasm -f elf64 -g -o a.o -l a.lst a.asm");
    let files = files("a.asm", source);
    let large = session(&args, &files, &budget(MEMORY, STEPS));
    let steps = 1000 << (steps % 10);
    let memory = (64 << 10) << (memory % 8);
    let small = session(&args, &files, &budget(memory, steps));
    if small != large {
        let text = &small.stderr;
        let found = text.windows(MESSAGE.len()).any(|part| part == MESSAGE);
        assert!(found && small.code == 1, "another result, but no message");
    }
});
