//! The option `--unwind`. The program in `tests/unwind` checks the tables with Windows itself.

use nasm_oxide::{Budget, Host, run_with};
use std::collections::HashMap;
use std::io;
use std::sync::Arc;

#[derive(Default)]
struct MemoryHost {
    files: HashMap<Vec<u8>, Arc<[u8]>>,
    messages: Vec<u8>,
}

impl Host for MemoryHost {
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

/// The object and the messages.
fn assemble(options: &str, source: &str) -> (Arc<[u8]>, String) {
    let mut host = MemoryHost::default();
    host.write(b"a.asm", source.as_bytes()).unwrap();
    let args = ["nasm", "--reproducible", "-o", "a.obj"].into_iter();
    let args = args.chain(options.split_whitespace()).chain(["a.asm"]);
    let args: Vec<_> = args.map(|arg| arg.as_bytes().to_vec()).collect();
    let code = run_with(&args, &mut host, &Budget::default());
    let messages = String::from_utf8(host.messages).unwrap();
    assert_eq!(code, 0, "{messages}");
    (host.files[&b"a.obj"[..]].clone(), messages)
}

fn number(bytes: &[u8], place: usize, size: usize) -> usize {
    let bytes = bytes[place..place + size].iter().rev();
    bytes.fold(0, |value, byte| value << 8 | usize::from(*byte))
}

/// The bytes of a section, or none if the object does not have it.
fn section<'a>(object: &'a [u8], name: &str) -> &'a [u8] {
    for index in 0..number(object, 2, 2) {
        let header = &object[20 + 40 * index..][..40];
        if header[..8].strip_prefix(name.as_bytes()).is_some() {
            return &object[number(header, 20, 4)..][..number(header, 16, 4)];
        }
    }
    &[]
}

const NAMES: [&str; 16] = [
    "rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13",
    "r14", "r15",
];

/// One line for each entry, with what Windows does to get to the caller.
fn tables(object: &[u8]) -> Vec<String> {
    let (pdata, xdata) = (section(object, ".pdata"), section(object, ".xdata"));
    let mut lines = Vec::new();
    for entry in pdata.chunks(12) {
        let info = &xdata[number(entry, 8, 4)..];
        assert_eq!(info[1], 0, "a prologue");
        let mut line = format!("{}..{}", number(entry, 0, 4), number(entry, 4, 4));
        let count = usize::from(info[2]);
        let slot = |index| number(info, 4 + 2 * index, 2);
        let mut index = 0;
        while index < count {
            let (operation, value) = (slot(index) >> 8 & 15, slot(index) >> 12);
            let near = |scale| slot(index + 1) * scale;
            let far = || slot(index + 1) | slot(index + 2) << 16;
            let (text, size) = match operation {
                0 => (format!("pop {}", NAMES[value]), 1),
                1 if value == 0 => (format!("add {}", near(8)), 2),
                1 => (format!("add {}", far()), 3),
                2 => (format!("add {}", 8 * value + 8), 1),
                3 => {
                    let frame = usize::from(info[3]);
                    let text = format!("frame {}-{}", NAMES[frame & 15], (frame >> 4) * 16);
                    (text, 1)
                }
                4 => (format!("{} at {}", NAMES[value], near(8)), 2),
                5 => (format!("{} at {}", NAMES[value], far()), 3),
                8 => (format!("xmm{value} at {}", near(16)), 2),
                9 => (format!("xmm{value} at {}", far()), 3),
                _ => panic!("operation {operation}"),
            };
            line += ", ";
            line += &text;
            index += size;
        }
        let end = 4 + 2 * count.next_multiple_of(2);
        match info[0] {
            1 => line += ", first",
            0x21 => line += &format!(", after {}", number(info, end, 4)),
            other => panic!("flags {other}"),
        }
        lines.push(line);
    }
    lines
}

/// Compares the tables. The code has to be the same without the option.
fn check(source: &str, lines: &[&str]) {
    let source = format!("default rel\nglobal f, g\nextern other\nsection .text\n{source}");
    let (object, messages) = assemble("-f win64 --unwind", &source);
    assert_eq!(messages, "");
    let (plain, _) = assemble("-f win64", &source);
    assert_eq!(section(&object, ".text"), section(&plain, ".text"));
    assert_eq!(tables(&object), lines, "{source}");
}

fn warning(options: &str, source: &str, text: &str) {
    let (object, messages) = assemble(options, source);
    let (plain, _) = assemble(options.trim_end_matches("--unwind"), source);
    assert_eq!(object, plain);
    let line = format!("warning: {text} [-w+other]\n");
    assert!(messages.ends_with(&line), "{messages}");
}

#[test]
fn pushes_and_space() {
    let source = "f:\npush rbx\nsub rsp, 32\ncall other\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..14, add 32, pop rbx, after 0",
        "14..15, pop rbx, after 0",
    ];
    check(source, &lines);
}

#[test]
fn frame_pointer() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, rax\ncall other\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..7, pop rbp, after 0",
        "7..13, frame rbp-0, pop rbp, after 0",
    ];
    check(source, &lines);
}

#[test]
fn space_for_registers() {
    let source = "f:\nmov [rsp+8], rsi\nsub rsp, 0x90000\nmovaps [rsp+32], xmm6\nxorps xmm6, xmm6\n\
        movaps xmm6, [rsp+32]\nadd rsp, 0x90000\nmov rsi, [rsp+8]\nret\n";
    let lines = [
        "0..5, first",
        "5..12, rsi at 8, after 0",
        "12..17, rsi at 589832, add 589824, after 0",
        "17..32, rsi at 589832, xmm6 at 32, add 589824, after 0",
        "32..38, rsi at 8, after 0",
    ];
    check(source, &lines);
}

#[test]
fn jump_into_another_function() {
    let source = "f:\npush rbx\n.middle:\nxor ebx, ebx\npop rbx\nret\ng:\npush rbx\njmp f.middle\n";
    let lines = [
        "0..1, first",
        "1..4, pop rbx, after 0",
        "5..6, after 0",
        "6..8, pop rbx, after 0",
    ];
    check(source, &lines);
}

#[test]
fn no_tables() {
    // A function that leaves the stack alone needs none.
    check("f:\nmov eax, 1\nret\n", &[]);
    let (object, messages) = assemble("-f win64 --unwind", "section .data\ndd 1\n");
    assert_eq!(
        (section(&object, ".pdata"), messages.as_str()),
        (&[][..], "")
    );
}

#[test]
fn stack_that_is_not_clear() {
    let source = "global f, g\nf:\npush rbx\njmp g\ng:\nret\n";
    let text = "no unwind information for `g', its stack is not clear";
    let (object, messages) = assemble("-f win64 --unwind", source);
    assert!(messages.contains(text), "{messages}");
    // Only `f` has tables.
    assert_eq!(tables(&object), ["0..1, first", "1..3, pop rbx, after 0"]);
}

#[test]
fn sources_with_nothing_to_add() {
    let function = "f:\npush rbx\nsub rsp, 32\nadd rsp, 32\npop rbx\nret\n";
    let own = format!("global f\n{function}section .pdata\ndd 0\n");
    let text = "`--unwind' adds nothing to a file that has `.pdata' or `.xdata'";
    warning("-f win64 --unwind", &own, text);
    let comdat = format!("global f\nsection .text$f code comdat=2:f\n{function}");
    let text = "`--unwind' adds nothing for the functions in a COMDAT section";
    warning("-f win64 --unwind", &comdat, text);
    let text = "`--unwind' has no effect on formats other than `win64'";
    warning("-f elf64 --unwind", &format!("global f\n{function}"), text);
}
