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

/// The addresses of the labels are in a table, and a function of its own stands before them.
#[test]
fn table_of_jumps_after_a_helper() {
    let source = "f:\npush rbx\nlea rax, [.table]\ncall .helper\njmp rax\n.helper:\nret\n\
        .one:\ncall other\npop rbx\nret\n.table:\ndd .one - .table\n";
    let lines = [
        "0..1, first",
        "1..15, pop rbx, after 0",
        "15..16, first",
        "16..22, pop rbx, after 15",
    ];
    check(source, &lines);
}

/// Two functions go through the same code and go on at an address in a register.
#[test]
fn shared_body() {
    let source = "f:\npush rbx\nlea rax, [.after]\njmp g.body\n.after:\ncall other\npop rbx\nret\n\
        g:\npush rbx\nlea rax, [.after]\n.body:\nxor ebx, ebx\njmp rax\n\
        .after:\nnop\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..16, pop rbx, after 0",
        "17..18, after 0",
        "18..31, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// The shared code has a table where it is the same for both stacks. Every function goes on at
/// its own label.
#[test]
fn shared_code_with_two_stacks() {
    let body = "f:\npush rbx\nlea r10, [.after]\n.shared:\nxor eax, eax\njmp r10\n\
        .after:\npop rbx\nret\n\
        g:\npush rbx\npush rsi\nlea r10, [.after]\njmp f.shared\n\
        .after:\npop rsi\npop rbx\nret\n";
    let source = format!("default rel\nglobal f, g\n{body}");
    let (object, messages) = assemble("-f win64 --unwind", &source);
    let text = "no unwind information for a part of `f', its stack is not clear [-w+other]\n";
    assert!(messages.ends_with(text), "{messages}");
    assert_eq!(messages.lines().count(), 1, "{messages}");
    let lines = [
        "0..1, first",
        "1..8, pop rbx, after 0",
        "13..14, pop rbx, after 0",
        "15..16, after 0",
        "16..17, pop rbx, after 0",
        "17..27, pop rsi, pop rbx, after 0",
        "27..28, pop rbx, after 0",
    ];
    assert_eq!(tables(&object), lines);
}

/// The place of the top of the stack differs between the rounds, and `rbp` has the frame.
#[test]
fn stack_that_grows_in_a_loop() {
    let source = "f:\npush rbp\nmov rbp, rsp\n.next:\npush rax\ncall other\ndec ebx\n\
        jg .next\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..4, pop rbp, after 0",
        "4..15, frame rbp-0, pop rbp, after 0",
    ];
    check(source, &lines);
}

/// A `call` of an address in a register starts a function there.
#[test]
fn call_of_a_label() {
    let source = "f:\npush rbx\nlea rax, [.one]\ntest ecx, ecx\njz .go\nlea rax, [.two]\n\
        .go:\ncall rax\npop rbx\nret\n\
        .one:\npush rsi\ncall other\npop rsi\nret\n.two:\npush rdi\ncall other\npop rdi\nret\n";
    let lines = [
        "0..1, first",
        "1..22, pop rbx, after 0",
        "23..24, first",
        "24..30, pop rsi, after 23",
        "31..32, first",
        "32..38, pop rdi, after 31",
    ];
    check(source, &lines);
}

#[test]
fn global_label_inside() {
    let source = "f:\npush rbx\nsub rsp, 32\ng:\ncall other\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..14, add 32, pop rbx, after 0",
        "14..15, pop rbx, after 0",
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
    let text = "`--unwind' has no effect on formats other than `win64' and `elf64'";
    warning("-f elfx32 --unwind", &format!("global f\n{function}"), text);
    let own = format!("global f\n{function}section .eh_frame\ndd 0\n");
    let text = "`--unwind' adds nothing to a file that has `.eh_frame'";
    warning("-f elf64 --unwind", &own, text);
    // Any space ends the name.
    let own = format!("[global f]\n{function}[section .eh_frame\x0Bprogbits]\ndd 0\n");
    warning("-f elf64 -a --unwind", &own, text);
}

/// The contents of a section in an `elf64` object.
fn elf_section<'a>(object: &'a [u8], name: &str) -> &'a [u8] {
    let header = |index| &object[number(object, 40, 8) + 64 * index..][..64];
    let contents = |header| &object[number(header, 24, 8)..][..number(header, 32, 8)];
    let names = contents(header(number(object, 62, 2)));
    for index in 1..number(object, 60, 2) {
        let rest = &names[number(header(index), 0, 4)..];
        if rest
            .strip_prefix(name.as_bytes())
            .is_some_and(|rest| rest[0] == 0)
        {
            return contents(header(index));
        }
    }
    &[]
}

/// Reads a number in the LEB128 format.
fn leb(codes: &mut &[u8], sign: bool) -> i64 {
    let (mut value, mut shift) = (0, 0);
    loop {
        let byte = codes[0];
        *codes = &codes[1..];
        value |= i64::from(byte & 0x7F) << shift;
        shift += 7;
        if byte < 0x80 {
            return if sign && byte & 0x40 != 0 {
                value - (1 << shift)
            } else {
                value
            };
        }
    }
}

/// One line for each row of `.eh_frame`, with the places relative to the address of the frame.
fn rows(object: &[u8]) -> Vec<String> {
    // The numbers that the registers have there.
    const NUMBERS: [&str; 8] = ["rax", "rdx", "rcx", "rbx", "rsi", "rdi", "rbp", "rsp"];
    let name = |number: u8| {
        *NUMBERS
            .get(usize::from(number))
            .unwrap_or(&NAMES[usize::from(number)])
    };
    let (data, links) = (
        elf_section(object, ".eh_frame"),
        elf_section(object, ".rela.eh_frame"),
    );
    let mut lines = Vec::new();
    let mut place = 24;
    for link in links.chunks(24) {
        assert_eq!((number(link, 0, 8), number(link, 8, 4)), (place + 8, 2));
        let size = number(data, place, 4);
        assert_eq!(number(data, place + 4, 4), place + 4);
        let start = number(link, 16, 8);
        let end = start + number(data, place + 12, 4);
        let mut codes = &data[place + 17..place + 4 + size];
        place += 4 + size;
        let (mut at, mut frame) = (start, "rsp+8".to_string());
        let mut saved = std::collections::BTreeMap::new();
        let line = |at, frame: &str, saved: &std::collections::BTreeMap<u8, String>| {
            let saved = saved
                .iter()
                .map(|(register, rule)| format!(", {} {rule}", name(*register)));
            format!("{at}, {frame}{}", saved.collect::<String>())
        };
        while let Some((&code, rest)) = codes.split_first() {
            codes = rest;
            let distance = match code {
                0x40..0x80 => usize::from(code & 0x3F),
                2..=4 => {
                    let size = 1 << (code - 2);
                    let distance = number(codes, 0, size);
                    codes = &codes[size..];
                    distance
                }
                _ => 0,
            };
            if distance != 0 {
                lines.push(line(at, &frame, &saved));
                at += distance;
                continue;
            }
            match code {
                0 => {}
                0x80..0xC0 => {
                    let rule = format!("at -{}", 8 * leb(&mut codes, false));
                    saved.insert(code & 0x3F, rule);
                }
                0xC0.. => assert!(saved.remove(&(code & 0x3F)).is_some()),
                7 => assert_eq!(leb(&mut codes, false), 16),
                0x0C => {
                    let register = leb(&mut codes, false) as u8;
                    frame = format!("{}+{}", name(register), leb(&mut codes, false));
                }
                0x0E => {
                    let register = frame.split('+').next().unwrap().to_string();
                    frame = format!("{register}+{}", leb(&mut codes, false));
                }
                0x0F => {
                    assert_eq!((codes[1], codes[0] > 4), (0x77, true));
                    codes = &codes[2..];
                    let place = leb(&mut codes, true);
                    assert_eq!(codes[..2], [0x06, 0x23]);
                    codes = &codes[2..];
                    frame = format!("[rsp+{place}]+{}", leb(&mut codes, false));
                }
                0x10 => {
                    let register = codes[0];
                    let base = codes[2];
                    codes = &codes[3..];
                    let distance = leb(&mut codes, true);
                    if base == 0x11 {
                        assert_eq!(codes[0], 0x22);
                        codes = &codes[1..];
                        saved.insert(register, format!("at {distance}"));
                    } else {
                        saved.insert(register, format!("at {}{distance:+}", name(base - 0x70)));
                    }
                }
                other => panic!("code {other:#x}"),
            }
        }
        lines.push(line(at, &frame, &saved));
        lines.push(format!("{end}, end"));
    }
    assert!(links.is_empty() && data.is_empty() || place == data.len());
    lines
}

/// Compares the tables for Linux. The code has to be the same without the option.
fn check_linux(source: &str, lines: &[&str]) {
    let source = format!("default rel\nglobal f, g\nextern other\nsection .text\n{source}");
    let (object, messages) = assemble("-f elf64 --unwind", &source);
    assert_eq!(messages, "");
    let (plain, _) = assemble("-f elf64", &source);
    assert_eq!(elf_section(&object, ".text"), elf_section(&plain, ".text"));
    assert_eq!(rows(&object), lines, "{source}");
}

/// Jumps lead to the label right after an `int3`, so the code there goes on to the next label.
#[test]
fn linux_label_between_an_int3_and_space() {
    let source = "f:\nmov [rsp-8], rbx\ntest ecx, ecx\njz .two\njs .bad\nxor ebx, ebx\njmp .one\n\
        .bad:\nint3\n.one:\nnop\n.two:\nmov rbx, [rsp-8]\nret\n";
    let start = ["0, rsp+8", "5, rsp+8, rbx at -16"];
    let end = ["15, rsp+8", "16, rsp+8, rbx at -16", "22, rsp+8", "23, end"];
    check_linux(source, &[&start[..], &end[..]].concat());

    // With another `int3` it does not go on.
    let middle = ["9, rsp+8", "13, rsp+8, rbx at -16"];
    let lines = [&start[..], &middle[..], &end[..]].concat();
    check_linux(&source.replace("nop", "int3"), &lines);
}

#[test]
fn linux_pushes_and_space() {
    let source = "f:\npush rbx\npush r12\nsub rsp, 200\ncall other\nadd rsp, 200\npop r12\n\
        pop rbx\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbx at -16",
        "3, rsp+24, rbx at -16, r12 at -24",
        "10, rsp+224, rbx at -16, r12 at -24",
        "22, rsp+24, rbx at -16, r12 at -24",
        "24, rsp+16, rbx at -16",
        "25, rsp+8",
        "26, end",
    ];
    check_linux(source, &lines);
}

/// `rsi` and `rdi` are not saved on Linux, and a simple function has a table too.
#[test]
fn linux_registers() {
    let source = "f:\npush rsi\nxor edi, edi\npop rsi\nret\nalign 16\ng:\nxor eax, eax\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16",
        "4, rsp+8",
        "5, end",
        "16, rsp+8",
        "19, end",
    ];
    check_linux(source, &lines);
}

/// A function may use 128 bytes below the stack until it calls another one.
#[test]
fn linux_red_zone() {
    let source = "f:\nmov [rsp-8], rbx\nxor ebx, ebx\nmov rbx, [rsp-8]\nret\n";
    let lines = ["0, rsp+8", "5, rsp+8, rbx at -16", "12, rsp+8", "13, end"];
    check_linux(source, &lines);
    // The register comes back from a place below the red zone.
    let source = "f:\nmov [rsp-136], rbx\nxor ebx, ebx\nmov rbx, [rsp-136]\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(
        rows.contains(&"10, rsp+8, rbx at -144".to_string()),
        "{rows:?}"
    );
}

#[test]
fn linux_frame_pointer() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\nand rsp, -32\nsub rsp, 64\ncall other\n\
        mov rbx, [rbp-8]\nleave\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "5, rsp+24, rbx at -24, rbp at -16",
        "9, rbp+16, rbx at -24, rbp at -16",
        "22, rbp+16, rbp at -16",
        "23, rsp+8",
        "24, end",
    ];
    check_linux(source, &lines);
}

/// The stack is aligned, so the places of the registers in it are relative to `rsp`.
#[test]
fn linux_aligned_stack() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\nand rsp, -32\nsub rsp, 96\n\
        mov [rsp+72], r12\nmov [rsp+56], r13\nxor r12d, r12d\nxor r13d, r13d\ncall other\n\
        mov r13, [rsp+56]\nmov r12, [rsp+72]\nlea rsp, [rbp-8]\npop rbx\npop rbp\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "5, rsp+24, rbx at -24, rbp at -16",
        "9, rbp+16, rbx at -24, rbp at -16",
        "26, rbp+16, rbx at -24, rbp at -16, r12 at rsp+72",
        "29, rbp+16, rbx at -24, rbp at -16, r12 at rsp+72, r13 at rsp+56",
        "39, rbp+16, rbx at -24, rbp at -16, r12 at rsp+72",
        "44, rbp+16, rbx at -24, rbp at -16",
        "48, rsp+24, rbx at -24, rbp at -16",
        "49, rsp+16, rbp at -16",
        "50, rsp+8",
        "51, end",
    ];
    check_linux(source, &lines);
}

/// The old top of the stack is in the memory, as a call changes the register that had it.
#[test]
fn linux_top_in_the_memory() {
    let source = "f:\nmov rax, rsp\nsub rsp, 104\nand rsp, -64\nmov [rsp+72], rax\ncall other\n\
        mov rsp, [rsp+72]\nret\n";
    let lines = [
        "0, rsp+8",
        "7, rsp+112",
        "11, rax+8",
        "16, [rsp+72]+8",
        "26, rsp+8",
        "27, end",
    ];
    check_linux(source, &lines);
    // This is how a function with an aligned stack looks like in C.
    let source = "f:\nlea r10, [rsp+8]\nand rsp, -32\npush qword [r10-8]\npush rbp\nmov rbp, rsp\n\
        push r10\nsub rsp, 40\ncall other\nmov r10, [rbp-8]\nleave\nlea rsp, [r10-8]\nret\n";
    let lines = [
        "0, rsp+8",
        "9, r10+0",
        "17, r10+0, rbp at rsp+0",
        "19, [rsp+0]+0, rbp at rsp+8",
        "23, [rsp+40]+0, rbp at rsp+48",
        "32, r10+0, rbp at rsp+48",
        "33, r10+0",
        "37, rsp+8",
        "38, end",
    ];
    check_linux(source, &lines);
}

/// Registers above the return address, and at a distance that is not a multiple of 8.
#[test]
fn linux_registers_at_other_places() {
    let source = "f:\nmov [rsp+8], rbx\nmov [rsp+16], r12\nmov [rsp+80], r13\nxor ebx, ebx\n\
        xor r12d, r12d\nxor r13d, r13d\ncall other\nmov rbx, [rsp+8]\nmov r12, [rsp+16]\n\
        mov r13, [rsp+80]\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -0",
        "10, rsp+8, rbx at -0, r12 at 8",
        "15, rsp+8, rbx at -0, r12 at 8, r13 at 72",
        "33, rsp+8, r12 at 8, r13 at 72",
        "38, rsp+8, r13 at 72",
        "43, rsp+8",
        "44, end",
    ];
    check_linux(source, &lines);
    let source = "f:\nsub rsp, 204\nmov [rsp], rbx\nmov [rsp+140], r12\nxor ebx, ebx\n\
        xor r12d, r12d\nmov rbx, [rsp]\nmov r12, [rsp+140]\nadd rsp, 204\nret\n";
    let lines = [
        "0, rsp+8",
        "7, rsp+212",
        "11, rsp+212, rbx at -212",
        "19, rsp+212, rbx at -212, r12 at -72",
        "28, rsp+212, r12 at -72",
        "36, rsp+212",
        "43, rsp+8",
        "44, end",
    ];
    check_linux(source, &lines);
}

/// The call writes over the place below the stack where the register is.
#[test]
fn linux_red_zone_before_a_call() {
    let source = "f:\nmov [rsp-16], rbx\nxor ebx, ebx\nnop\ncall other\nret\n";
    let lines = ["0, rsp+8", "7, rsp+8, rbx at -24", "8, rsp+8", "14, end"];
    check_linux(source, &lines);
}

/// The place of a register that has its value again may have something else later.
#[test]
fn linux_places_after_the_registers_are_back() {
    let source = "f:\npush rbx\nmov rbx, rdi\npop rbx\nsub rsp, 24\nlea rdi, [rsp]\ncall other\n\
        add rsp, 24\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbx at -16",
        "5, rsp+8",
        "9, rsp+32",
        "22, rsp+8",
        "23, end",
    ];
    check_linux(source, &lines);
    // Here the register never had another value, so nobody needs its place.
    let source = "f:\npush rbx\nadd rsp, 8\nsub rsp, 24\ncall other\nadd rsp, 24\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16",
        "5, rsp+8",
        "9, rsp+32",
        "18, rsp+8",
        "19, end",
    ];
    check_linux(source, &lines);
    // The second place is the right one.
    let source = "f:\nsub rsp, 24\nmov [rsp+8], rbx\nxor ebx, ebx\nmov rbx, [rsp+8]\n\
        mov [rsp+16], rbx\nxor ebx, ebx\ncall other\nmov rbx, [rsp+16]\nadd rsp, 24\nret\n";
    let lines = [
        "0, rsp+8",
        "4, rsp+32",
        "9, rsp+32, rbx at -24",
        "16, rsp+32",
        "21, rsp+32, rbx at -16",
        "33, rsp+32",
        "37, rsp+8",
        "38, end",
    ];
    check_linux(source, &lines);
}

/// A register in the red zone stays there when the stack moves over it, until it is back.
#[test]
fn linux_red_zone_before_space() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\nxor ebx, ebx\ncall other\nadd rsp, 24\n\
        mov rbx, [rsp-8]\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -16",
        "9, rsp+32, rbx at -16",
        "20, rsp+8, rbx at -16",
        "25, rsp+8",
        "29, rsp+48",
        "38, rsp+8",
        "39, end",
    ];
    check_linux(source, &lines);
}

/// The place of the old top of the stack may have something else once a register has it again.
#[test]
fn linux_top_back_in_a_register() {
    let source = "f:\nmov rax, rsp\nand rsp, -32\nsub rsp, 8\npush rax\ncall other\npop rax\n\
        sub rsp, 16\nmov qword [rsp+rcx*8], 0\nadd rsp, 16\nmov rsp, rax\nret\n";
    let lines = [
        "0, rsp+8",
        "7, rax+8",
        "12, [rsp+0]+8",
        "18, rax+8",
        "37, rsp+8",
        "38, end",
    ];
    check_linux(source, &lines);
}

/// The messages and the rows of a file for Linux.
fn linux(source: &str) -> (Vec<String>, String) {
    let source = format!("default rel\nglobal f\nextern other\nsection .text\n{source}");
    let (object, messages) = assemble("-f elf64 --unwind", &source);
    (rows(&object), messages)
}

/// The memory of a copy that the function gave up has something else, so the register that comes
/// from there is not the one of the caller.
#[test]
fn linux_copy_with_other_contents() {
    let source = "f:\npush rbx\npush rbx\nadd rsp, 8\nsub rsp, 8\nxor eax, eax\n\
        mov qword [rsp+rax*8], 0x5A5A5A5A\npop rbx\ncall other\npop rbx\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "21, rsp+16, rbx at -16".to_string();
    assert!(rows.contains(&row), "{rows:?}");
}

/// The same with the old top of the stack.
#[test]
fn linux_copy_of_the_top_with_other_contents() {
    let source = "f:\nmov r10, rsp\nand rsp, -32\nsub rsp, 32\nmov [rsp+24], r10\npush r10\n\
        add rsp, 8\nsub rsp, 8\nxor eax, eax\nmov qword [rsp+rax*8], 0\npop rcx\nnop\n\
        mov rsp, [rsp+24]\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(!rows.iter().any(|row| row.contains("rcx")), "{rows:?}");
}

/// A copy from after the register was back is not better than the first place once it is given up.
#[test]
fn linux_copy_after_the_register_is_back() {
    let source = "f:\npush rbx\npush rbx\npop rcx\npush rbx\nxor ebx, ebx\nadd rsp, 8\n\
        sub rsp, 16\nlea rdi, [rsp]\ncall other\nadd rsp, 16\npop rbx\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "14, rsp+32, rbx at -16".to_string();
    assert!(rows.contains(&row), "{rows:?}");

    // Nobody knows how far the stack goes down here.
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\npush rbx\npop rcx\npush rbx\n\
        xor ebx, ebx\nadd rsp, 8\nsub rsp, rdx\nlea rdi, [rsp]\ncall other\n\
        lea rsp, [rbp-8]\npop rbx\npop rbp\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "17, rbp+16, rbx at -24, rbp at -16".to_string();
    assert!(rows.contains(&row), "{rows:?}");
}

/// The function gives up the copy of a register that a call may have changed, as far as the
/// analysis knows. `other` may write to it.
#[test]
fn linux_copy_of_a_register_in_doubt() {
    let source = "h:\nmov [rel keep], r13\nxor r13d, r13d\nmov r13, [rel keep]\nret\n\
        f:\nsub rsp, 8\ncall h\npush r13\nadd rsp, 8\nsub rsp, 16\nlea rdi, [rsp]\n\
        call other\nadd rsp, 24\nret\nsection .bss\nkeep: resq 1\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    for row in ["37, rsp+32, r13 at -24", "41, rsp+32"] {
        assert!(rows.contains(&row.to_string()), "{row}, {rows:?}");
    }
}

/// The function gave up the copy on one of the two ways to the same place only.
#[test]
fn linux_copy_given_up_on_one_way() {
    let ways = [
        (
            "push rbx\nadd rsp, 8\njmp .two\n.one:\nmov [rsp-8], rbx\n",
            ["6, rsp+24, rbx at -16", "10, rsp+16, rbx at -16"],
        ),
        (
            "mov [rsp-8], rbx\njmp .two\n.one:\npush rbx\nadd rsp, 8\n",
            ["13, rsp+24, rbx at -16", "17, rsp+16, rbx at -16"],
        ),
    ];
    for (way, [copy, back]) in ways {
        let source = format!(
            "f:\npush rbx\ntest ecx, ecx\njz .one\n{way}.two:\nsub rsp, 16\nmov eax, 1\n\
                mov qword [rsp+rax*8], 1\nmov rbx, [rsp+8]\ncall other\nadd rsp, 16\npop rbx\nret\n"
        );
        let (rows, messages) = linux(&source);
        assert_eq!(messages, "");
        let lines = [
            "0, rsp+8",
            "1, rsp+16, rbx at -16",
            copy,
            back,
            "21, rsp+32, rbx at -16",
            "48, rsp+16, rbx at -16",
            "49, rsp+8",
            "50, end",
        ];
        assert_eq!(rows, lines, "{way}");
    }
}

/// The only copy of a register stays in the red zone, also when the stack goes up and down.
#[test]
fn linux_only_copy_in_the_red_zone() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\nxor ebx, ebx\ncall other\nadd rsp, 24\n\
        sub rsp, 24\ncall other\nadd rsp, 24\nmov rbx, [rsp-8]\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -16",
        "9, rsp+32, rbx at -16",
        "20, rsp+8, rbx at -16",
        "24, rsp+32, rbx at -16",
        "33, rsp+8, rbx at -16",
        "38, rsp+8",
        "39, end",
    ];
    check_linux(source, &lines);
}

/// The same while the register still has its value.
#[test]
fn linux_only_copy_in_the_red_zone_before_the_change() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\ncall other\nadd rsp, 24\nsub rsp, 24\n\
        xor ebx, ebx\ncall other\nadd rsp, 24\nmov rbx, [rsp-8]\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -16",
        "9, rsp+32, rbx at -16",
        "18, rsp+8, rbx at -16",
        "22, rsp+32, rbx at -16",
        "33, rsp+8, rbx at -16",
        "38, rsp+8",
        "39, end",
    ];
    check_linux(source, &lines);
    let source = "f:\npush rbp\nmov rbp, rsp\nmov [rbp-8], rbx\nsub rsp, 32\ncall other\n\
        mov rsp, rbp\nsub rsp, 48\nmov rbx, rdi\ncall other\nmov rbx, [rbp-8]\nleave\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "24, rsp+64, rbx at -24, rbp at -16".to_string();
    assert!(rows.contains(&row), "{rows:?}");
}

/// The register has another place on one of the ways only, and the copy from before them is given
/// up.
#[test]
fn linux_copy_given_up_before_one_way_saves_the_register() {
    let source = "f:\nsub rsp, 24\npush r12\nadd rsp, 8\ntest ecx, ecx\njz .skip\n\
        mov [rsp], r12\nmov r12d, 1\n.skip:\nsub rsp, 8\nxor eax, eax\n\
        mov qword [rsp+rax*8], 0x5A5A5A5A\nnop\nadd rsp, 8\ntest ecx, ecx\njz .end\n\
        mov r12, [rsp]\n.end:\nadd rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages}");
    // The first copy is there until the write.
    for row in ["28, rsp+40, r12 at -40", "38, end"] {
        assert!(rows.contains(&row.to_string()), "{row}, {rows:?}");
    }
}

/// The first function may change the register, so the old value may be in either place.
#[test]
fn linux_only_copy_of_a_register_in_doubt() {
    let source = |load: &str, write: &str| {
        format!(
            "h:\nxor r13d, r13d\nret\nf:\nmov [rsp-8], r13\nsub rsp, 24\ncall h\nadd rsp, 24\n\
                {load}sub rsp, 24\n{write}call h\nadd rsp, 24\nmov r13, [rsp-8]\nret\n"
        )
    };
    let load = "mov r13, [rsp-8]\n";
    let start = [
        "0, rsp+8",
        "4, end",
        "4, rsp+8",
        "9, rsp+8, r13 at -16",
        "13, rsp+32, r13 at -16",
    ];
    // Nothing writes to the copy.
    let ends = [
        (
            "",
            "22, rsp+8, r13 at -16|26, rsp+32, r13 at -16|35, rsp+8, r13 at -16|40, rsp+8|41, end",
        ),
        (
            load,
            "22, rsp+8, r13 at -16|31, rsp+32, r13 at -16|40, rsp+8, r13 at -16|45, rsp+8|46, end",
        ),
    ];
    for (load, end) in ends {
        let lines: Vec<&str> = start.into_iter().chain(end.split('|')).collect();
        check_linux(&source(load, ""), &lines);
    }
    // The function reads the register back from the same place at its end.
    for load in ["", load] {
        let (rows, messages) = linux(&source(load, "mov qword [rsp+rax*8+16], 0\n"));
        assert_eq!(messages, "");
        assert!(rows.contains(&start[4].to_string()), "{rows:?}");
    }
}

/// The call writes over the copy below the stack, so the first place counts.
#[test]
fn linux_copy_below_the_stack_before_a_call() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 8\npush rbx\nxor ebx, ebx\ncall other\n\
        add rsp, 16\nsub rsp, 8\ncall other\nadd rsp, 8\nmov rbx, [rsp-8]\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -16",
        "9, rsp+16, rbx at -16",
        "10, rsp+24, rbx at -16",
        "21, rsp+8, rbx at -16",
        "25, rsp+16, rbx at -16",
        "34, rsp+8, rbx at -16",
        "39, rsp+8",
        "40, end",
    ];
    check_linux(source, &lines);
}

/// The function gives up the first place and saves the register in the red zone after that.
#[test]
fn linux_second_place_in_the_red_zone() {
    let source = "f:\npush rbx\ncall other\nadd rsp, 8\nmov [rsp-16], rbx\nmov rbx, rdi\n\
        mov qword [rsp+rcx*8-8], 0\nmov rbx, [rsp-16]\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16",
        "10, rsp+8",
        "15, rsp+8, rbx at -24",
        "32, rsp+8",
        "33, end",
    ];
    check_linux(source, &lines);
}

/// The memory of the only copy may have something else on the way where the register is in place,
/// and the other way needs the copy.
#[test]
fn linux_place_used_again_on_the_way_that_keeps_the_register() {
    let source = "f:\nmov [rsp-8], r12\nsub rsp, 24\nmov [rsp], ecx\ntest ecx, ecx\njz .change\n\
        add rsp, 24\nsub rsp, 24\nxor eax, eax\nmov qword [rsp+rax*8+16], 0x5A5A5A5A\njmp .both\n\
        .change:\nxor r12d, r12d\n.both:\ncall other\ncmp dword [rsp], 0\njnz .end\n\
        mov r12, [rsp+16]\n.end:\nadd rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages}");
    assert!(rows.contains(&"40, end".to_string()), "{rows:?}");
}

/// The way that uses the memory again is also the one that needs the copy, so the value is there.
#[test]
fn linux_only_copy_used_again_on_the_way_that_changes_the_register() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\ntest ecx, ecx\njz .skip\nadd rsp, 24\n\
        sub rsp, 24\nxor ebx, ebx\n.skip:\ncall other\nadd rsp, 24\nmov rbx, [rsp-8]\nret\n";
    let lines = [
        "0, rsp+8",
        "5, rsp+8, rbx at -16",
        "9, rsp+32, rbx at -16",
        "17, rsp+8, rbx at -16",
        "21, rsp+32, rbx at -16",
        "32, rsp+8, rbx at -16",
        "37, rsp+8",
        "38, end",
    ];
    check_linux(source, &lines);
}

/// The register was back before the function saved it at another place, so the first place may have
/// something else.
#[test]
fn linux_second_place_after_the_first_one_is_out_of_date() {
    // The register comes back from the second place.
    let source = "f:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\ncall other\nmov rbx, [rsp+32]\n\
        mov [rsp+8], rbx\nmov rbx, rsi\nadd rsp, 16\nsub rsp, 16\nxor eax, eax\n\
        mov qword [rsp+rax*8+32], 0\ncall other\nmov rbx, [rsp+8]\nadd rsp, 40\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(
        rows.contains(&"38, rsp+48, rbx at -40".to_string()),
        "{rows:?}"
    );

    // Here the register keeps its value after the call, so nobody needs the first place.
    let source = "f:\nsub rsp, 24\nmov [rsp+16], rbx\nmov rbx, rdi\ncall other\n\
        mov rbx, [rsp+16]\npush rbx\ncall other\nadd rsp, 8\nxor eax, eax\n\
        mov qword [rsp+rax*8+16], 0\ncall other\nadd rsp, 24\nret\n";
    let lines = [
        "0, rsp+8",
        "4, rsp+32",
        "9, rsp+32, rbx at -16",
        "22, rsp+32",
        "23, rsp+40",
        "32, rsp+32",
        "52, rsp+8",
        "53, end",
    ];
    check_linux(source, &lines);
}

/// A jump leads to the label after the call too, so the call returns and the code goes on.
#[test]
fn linux_global_label_after_a_label_after_a_call() {
    let source = "f:\nsub rsp, 40\ntest ecx, ecx\njz .skip\ncall other\n.skip:\nnop\n\
        g:\ncall other\nud2\n";
    check_linux(source, &["0, rsp+8", "4, rsp+48", "21, end"]);
}

/// The space before aligned data is no function.
#[test]
fn aligned_data() {
    let function = "global f\nsection .text\nf:\npush rbx\npop rbx\nret\n";
    for (format, constants) in [("win64", ".rdata"), ("elf64", ".rodata")] {
        for data in [
            "section .data\na:\ndb 1\nalign 8\nb:\ndq 2\n".to_string(),
            "section .data\na:\ndb 1\nalign 8\n".to_string(),
            // This one starts with a jump, as it is longer.
            format!("%use smartalign\nalignmode p6\nsection {constants}\ndb 1\nalign 64\ndd 2\n"),
        ] {
            let options = format!("-f {format} --unwind");
            let (object, messages) = assemble(&options, &format!("{function}{data}"));
            assert_eq!(messages, "", "{format}, {data}");
            if format == "win64" {
                let lines = ["0..1, first", "1..2, pop rbx, after 0"];
                assert_eq!(tables(&object), lines, "{data}");
            } else {
                let lines = ["0, rsp+8", "1, rsp+16, rbx at -16", "2, rsp+8", "3, end"];
                assert_eq!(rows(&object), lines, "{data}");
            }
        }
    }
}

/// The same in a section that has code as far as its name tells, but no code of its own.
#[test]
fn aligned_data_in_a_section_with_another_name() {
    let data = [
        "a:\ndb 1\nalign 8\nb:\ndq 2\n",
        "a:\ndb 1\nalign 8\n",
        "%use smartalign\nalignmode p6\ndb 1\nalign 64\ndd 2\n",
        "%use smartalign\nalignmode p6\ndb 1\nalign 64\n",
    ];
    for name in [".rodata", ".rdata$x"] {
        for data in data {
            let source = format!("global f\nsection .text\nf:\nret\nsection {name}\n{data}");
            let (object, messages) = assemble("-f win64 --unwind", &source);
            assert_eq!(messages, "", "{name}, {data}");
            assert_eq!(tables(&object).len(), 0, "{name}, {data}");
        }
    }
    // Code without a label is still a function, also after data and space.
    for data in ["", "dd 1\nalign 8\n", "jmp on\ndd 1\non:\n"] {
        let source = format!("section .own\n{data}push rbx\npop rbx\nret\n");
        let (object, messages) = assemble("-f win64 --unwind", &source);
        assert_eq!(messages, "", "{data}");
        assert!(!tables(&object).is_empty(), "{data}");
    }
}

/// Only sections with code get tables.
#[test]
fn sections_with_code() {
    let source = |name: &str| format!("global f\nsection {name}\nf:\npush rbx\npop rbx\nret\n");
    let find = |name: &str| {
        let (object, messages) = assemble("-f elf64 --unwind", &source(name));
        assert_eq!(messages, "", "{name}");
        rows(&object).len()
    };
    assert_eq!(find(".own progbits alloc exec nowrite"), 4);
    // The linker puts it into `.text`.
    assert_eq!(find(".text.cold"), 4);
    assert_eq!(find(".own"), 0);
    // On Windows a section contains code if nothing else is said.
    let find = |name: &str| {
        let (object, messages) = assemble("-f win64 --unwind", &source(name));
        assert_eq!(messages, "", "{name}");
        tables(&object).len()
    };
    assert_eq!(find(".own"), 2);
    assert_eq!(find(".own rdata"), 0);
}

/// The linker makes one function out of the pieces of these sections in all files.
#[test]
fn linux_pieces_of_functions() {
    for name in [".init", ".fini"] {
        for code in ["call other", "add rsp, 8\nret"] {
            let source =
                format!("extern other\nsection {name} progbits alloc exec nowrite\n{code}\n");
            let (object, messages) = assemble("-f elf64 --unwind", &source);
            assert_eq!(messages, "", "{source}");
            assert_eq!(rows(&object), [""; 0], "{source}");
        }
    }
    // A label starts a function there as well.
    let source = "global _init\nsection .init progbits alloc exec nowrite\n_init:\nret\n";
    let (object, messages) = assemble("-f elf64 --unwind", source);
    assert_eq!(messages, "");
    assert_eq!(rows(&object), ["0, rsp+8", "1, end"]);
}

/// The bytes of the section. Every distance and every size takes as few of them as it can.
#[test]
fn linux_bytes() {
    let head = "default rel\nglobal f\nextern other\nsection .text\n";
    let data = |source: &str| {
        let (object, messages) = assemble("-f elf64 --unwind", &format!("{head}{source}"));
        assert_eq!(messages, "");
        elf_section(&object, ".eh_frame").to_vec()
    };
    let codes = |source: &str, codes: &[u8]| {
        let data = data(source);
        let common = [
            20, 0, 0, 0, 0, 0, 0, 0, 1, b'z', b'R', 0, 1, 0x78, 16, 1, 0x1B, 12, 7, 8, 0x90, 1, 0,
            0,
        ];
        assert_eq!(data[..24], common);
        let (found, rest) = data[41..].split_at(codes.len());
        assert_eq!(found, codes, "{source}");
        assert!(rest.len() < 8 && rest.iter().all(|byte| *byte == 0));
        assert_eq!(data.len() % 8, 0);
    };
    codes("f:\nret\n", &[]);
    // The size of the stack.
    let source = "f:\nsub rsp, 119\nnop\nadd rsp, 119\nsub rsp, 120\nnop\nadd rsp, 120\nret\n";
    let sizes = [0x44, 14, 127, 0x45, 14, 8, 0x44, 14, 0x80, 1, 0x45, 14, 8];
    codes(source, &sizes);
    // The places of registers from the address of the frame.
    let source = "f:\nsub rsp, 204\nmov [rsp], rbx\nmov [rsp+140], r12\nxor ebx, ebx\n\
        xor r12d, r12d\nmov rbx, [rsp]\nmov r12, [rsp+140]\nadd rsp, 204\nret\n";
    let places = [
        &[0x47, 14, 0xD4, 1][..],
        &[0x44, 16, 3, 4, 0x11, 0xAC, 0x7E, 0x22],
        &[0x48, 0x8C, 9, 0x49, 0xC3, 0x48, 0xCC, 0x47, 14, 8],
    ];
    codes(source, &places.concat());
    let source = "f:\nmov [rsp+8], rbx\nmov [rsp+16], r12\nxor ebx, ebx\nxor r12d, r12d\nhlt\n";
    codes(source, &[0x45, 0x83, 0, 0x45, 16, 12, 3, 0x11, 8, 0x22]);
    // The distances between the rows.
    let source = "f:\ntimes 62 nop\npush rbx\ntimes 63 nop\npush rbp\ntimes 253 nop\npush r12\n\
        times 254 nop\npush r13\ntimes 65533 nop\npush r14\ntimes 65534 nop\npush r15\nhlt\n";
    let distances = [
        &[0x7F, 14, 16, 0x83, 2][..],
        &[2, 0x40, 14, 24, 0x86, 3],
        &[2, 0xFF, 14, 32, 0x8C, 4],
        &[3, 0, 1, 14, 40, 0x8D, 5],
        &[3, 0xFF, 0xFF, 14, 48, 0x8E, 6],
        &[4, 0, 0, 1, 0, 14, 56, 0x8F, 7],
    ];
    codes(source, &distances.concat());
    // The places relative to `rsp`, around the sizes that take one more byte.
    for (place, bytes) in [
        (56, &[0x38][..]),
        (63, &[0x3F]),
        (64, &[0xC0, 0]),
        (72, &[0xC8, 0]),
    ] {
        let source = format!(
            "f:\nmov rax, rsp\nand rsp, -64\nsub rsp, 128\nmov [rsp+{place}], rax\nxor eax, eax\nhlt\n"
        );
        let size = bytes.len() as u8;
        let codes = data(&source);
        let codes = &codes[41..];
        let block = [&[15, size + 4, 0x77][..], bytes, &[6, 0x23, 8]].concat();
        assert!(
            codes.windows(block.len()).any(|part| part == block),
            "{place} {codes:x?}"
        );
    }
    // The old top of the stack in every other register.
    for (register, number) in [
        ("rax", 0),
        ("rcx", 2),
        ("rdx", 1),
        ("rsi", 4),
        ("rdi", 5),
        ("r9", 9),
    ] {
        let source = format!("f:\nmov {register}, rsp\nand rsp, -64\nhlt\n");
        codes(&source, &[0x47, 12, number, 8]);
    }
    // The program starts here, so there is no return address.
    let start = "f:\nret\nglobal _start\nsection .start progbits alloc exec\n\
        _start:\nxor ebp, ebp\nmov rbp, rsp\nand rsp, -16\ncall other\nhlt\n";
    let data = data(start);
    assert_eq!(data[24..].len(), 24 + 24);
    assert_eq!(data[48 + 17..][..6], [7, 16, 0x49, 12, 6, 8]);
}

/// The names in the warnings about functions without tables.
fn not_clear(source: &str) -> Vec<String> {
    not_clear_in("win64", source)
}

fn not_clear_in(format: &str, source: &str) -> Vec<String> {
    let (_, messages) = assemble(&format!("-f {format} --unwind"), source);
    let names = messages.lines().map(|line| {
        let name = line.split_once('`').unwrap().1;
        let (name, rest) = name.split_once('\'').unwrap();
        assert_eq!(rest, ", its stack is not clear [-w+other]");
        name.to_string()
    });
    names.collect()
}

/// Checks a call that never returns. With an `int3` after it the tables are these. Without one it
/// counts as a call that returns, so there are warnings about these functions.
fn check_last_call(source: &str, call: &str, lines: &[&str], names: &[&str]) {
    assert_eq!(source.matches(call).count(), 1, "{source}");
    let ended = call.replacen("call other\n", "call other\nint3\n", 1);
    check(&source.replace(call, &ended), lines);
    let source = format!("default rel\nglobal f, g\nextern other\nsection .text\n{source}");
    assert_eq!(not_clear(&source), names, "{source}");
}

/// A function gets the address of the place where it goes on in a register.
#[test]
fn label_for_a_helper() {
    let source = "f:\nlea r10, [.after]\ncall .helper\nret\n\
        .helper:\npush rdi\ncall .leaf\npop rdi\njmp r10\n\
        .leaf:\nxor eax, eax\nret\n.after:\npush rsi\ncall other\npop rsi\nret\n";
    let lines = [
        "0..13, first",
        "13..14, first",
        "14..20, pop rdi, after 13",
        // The place is after the last function without a name.
        "23..27, first",
        "27..33, pop rsi, after 23",
    ];
    check(source, &lines);
}

/// A register keeps an address during the call of a function that does not change it.
#[test]
fn address_during_a_call() {
    let source = "f:\nmov r11, rsp\nsub rsp, 40\nand rsp, -32\ncall .leaf\nmov rsp, r11\nret\n\
        .leaf:\nxor eax, eax\nret\n";
    check(
        source,
        &[
            "0..7, first",
            "7..11, add 40, after 0",
            "11..19, frame r11-0, after 0",
        ],
    );
    let source = "global f\nf:\nmov r11, rsp\nsub rsp, 40\nand rsp, -32\ncall .leaf\n\
        mov rsp, r11\nret\n.leaf:\nxor r11d, r11d\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// Instructions without an effect may be data in the source.
#[test]
fn bytes_without_an_effect() {
    let source = "f:\ndb 0xF3, 0x0F, 0x1E, 0xFA\npush rbx\ndb 0x66, 0x90\n\
        db 0x0F, 0x1F, 0x84, 0, 0, 0, 0, 0\ncall other\npop rbx\ndb 0xF3\nret\n\
        times 5 db 0xCC\ng:\npush rbx\npop rbx\nret\n";
    let lines = [
        "0..5, first",
        "5..21, pop rbx, after 0",
        "28..29, first",
        "29..30, pop rbx, after 28",
    ];
    check(source, &lines);
}

#[test]
fn prefixes_on_a_line() {
    check(
        "f:\npush rbx\nfs\nadd [rcx], eax\npop rbx\nret\n",
        &["0..1, first", "1..5, pop rbx, after 0"],
    );
}

/// Nobody knows what other bytes do.
#[test]
fn bytes_with_an_effect() {
    let source = "global f, g, h, table\nextern other\n\
        f:\npush rbx\ndb 0x48, 0x83, 0xEC, 0x20\ncall other\nadd rsp, 32\npop rbx\nret\n\
        g:\nsub rsp, 40\ncall other\ndb 0x48, 0x83, 0xC4, 0x28, 0xC3\n\
        h:\ndb 0x53\ncall other\npop rbx\nret\n\
        table:\ndd 1, 2, 3\ndq f\n";
    assert_eq!(not_clear(source), ["f", "g", "h"]);
}

/// A table between two functions is not a part of the first one.
#[test]
fn data_after_a_function() {
    check(
        "f:\npush rbx\npop rbx\nret\n.table:\ndd 1, 2\ng:\npush rsi\npop rsi\nret\n",
        &[
            "0..1, first",
            "1..2, pop rbx, after 0",
            "11..12, first",
            "12..13, pop rsi, after 11",
        ],
    );
}

/// The other operand of an instruction and the memory that it writes.
#[test]
fn second_operands() {
    let source = "global f, g, h\nextern other\n\
        f:\npush rbp\nmov rbp, rsp\nsub rsp, rax\nxchg [rdi], rbp\ncall other\n\
        xchg [rdi], rbp\nleave\nret\n\
        g:\npush rbp\nmov rbp, rsp\nsub rsp, rax\nlock xadd [rdi], rbp\ncall other\n\
        mov rbp, [rdi]\nleave\nret\n\
        h:\npush rbp\npush rbx\nmov rbp, rsp\nsub rsp, 32\ncall other\nadd rsp, 32\n\
        pop2 rbp, rbx\nret\n";
    assert_eq!(not_clear(source), ["f", "g", "h"]);
    // The memory of a saved register gets another value, and there is a second copy.
    let source = "f:\nsub rsp, 56\nmov [rsp+48], rsi\nmov [rsp+40], rsi\nxor esi, esi\n\
        push rcx\npop qword [rsp+48]\ncall other\nmov rsi, [rsp+40]\nadd rsp, 56\nret\n";
    check(
        source,
        &[
            "0..4, first",
            "4..9, add 56, after 0",
            "9..17, add 48, pop rsi, after 0",
            "17..21, add 56, pop rsi, after 0",
            "21..35, add 40, pop rsi, add 8, after 0",
        ],
    );
}

#[test]
fn jump_to_another_section() {
    let source = "global f\nextern other\nsection .text\n\
        f:\nsub rsp, 40\ncall other\njmp cold\n\
        section .text$b code\ncold:\ncall other\nadd rsp, 40\nret\n";
    assert_eq!(not_clear(source), ["cold"]);
    let source = "global f\nextern other\nsection .text\n\
        f:\nsub rsp, 40\ncall other\nadd rsp, 40\njmp cold\n\
        section .text$b code\nnop\ncold:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    let (object, messages) = assemble("-f win64 --unwind", source);
    assert_eq!(messages, "");
    let lines = [
        "0..4, first",
        "4..13, add 40, after 0",
        "1..5, first",
        "5..14, add 40, after 1",
    ];
    assert_eq!(tables(&object), lines);
}

/// A call from another section makes a function of the code after a label.
#[test]
fn call_from_another_section() {
    let source = |call: &str| {
        format!(
            "global f, g\nextern other\nsection .text\nf:\nsub rsp, 40\n{call}\nadd rsp, 40\nret\n\
                section .text$b code\ng:\nxor eax, eax\nhelper:\nsub rsp, 40\ncall other\n\
                add rsp, 40\nret\n"
        )
    };
    let find = |call: &str| {
        let (object, messages) = assemble("-f win64 --unwind", &source(call));
        assert_eq!(messages, "", "{call}");
        tables(&object)[2..].to_vec()
    };
    assert_eq!(
        find("call other"),
        ["0..6, first", "6..15, add 40, after 0"]
    );
    // The code before the label leaves the stack alone and needs no table.
    let lines = ["2..6, first", "6..15, add 40, after 2"];
    assert_eq!(find("call helper"), lines);
}

/// The code at the start of a section has a caller, even without a global label.
#[test]
fn code_before_the_first_function() {
    check(
        "start:\npush rbx\ncall other\npop rbx\nret\nf:\nret\n",
        &["0..1, first", "1..7, pop rbx, after 0"],
    );
}

/// A label in the middle of an instruction does not split it.
#[test]
fn label_inside_an_instruction() {
    let source = "f:\npush rbx\nsub rsp, 32\n.inside equ $-1\ncall other\nadd rsp, 32\npop rbx\nret\n\
        global .inside\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..14, add 32, pop rbx, after 0",
        "14..15, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// The code before a function ends with a call that never returns.
#[test]
fn function_after_a_call_without_a_return() {
    let next = "g:\npush rbx\nsub rsp, 32\ncall other\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..4, first",
        "4..16, add 40, after 0",
        "16..17, first",
        "17..21, pop rbx, after 16",
        "21..30, add 32, pop rbx, after 16",
        "30..31, pop rbx, after 16",
    ];
    for space in ["int3\nalign 16", "nop\nalign 16", "align 16, db 0xCC"] {
        let source = format!("f:\nsub rsp, 40\ncall other\n{space}\n{next}");
        check(&source, &lines);
    }
}

/// Both ways to the label go on after an `int3`, and the stack before one of them is that of another
/// function.
#[test]
fn label_after_an_int3_of_another_function() {
    let ways = |one: &str, last: &str, two: &str| {
        format!(
            "g:\n{one}call other\nint3\nlast:\n{last}\
             f:\n{two}call other\nint3\n.next:\njmp last\n"
        )
    };
    // The same size with another register.
    let one = "push rsi\nsub rsp, 32\ntest ecx, ecx\njz .bad\nadd rsp, 32\npop rsi\nret\n.bad:\n";
    let two = one.replace("rsi", "rbx");
    let source = ways(one, "add rsp, 32\npop rbx\nret\n", &two);
    let lines = [
        "0..1, first",
        "1..5, pop rsi, after 0",
        "5..13, add 32, pop rsi, after 0",
        "13..14, pop rsi, after 0",
        "15..21, add 32, pop rsi, after 0",
        "21..25, add 32, pop rbx, after 0",
        "25..26, pop rbx, after 0",
        "27..28, after 0",
        "28..32, pop rbx, after 0",
        "32..40, add 32, pop rbx, after 0",
        "40..41, pop rbx, after 0",
        "42..50, add 32, pop rbx, after 0",
    ];
    check(&source, &lines);
    // Another size.
    let one = "sub rsp, 56\ntest ecx, ecx\njz .bad\nadd rsp, 56\nret\n.bad:\n";
    let source = ways(one, "xor ebx, ebx\ncall other\nud2\n", &two);
    let lines = [
        "0..4, first",
        "4..12, add 56, after 0",
        "13..19, add 56, after 0",
        "19..28, add 32, pop rbx, after 0",
        "28..29, after 0",
        "29..33, pop rbx, after 0",
        "33..41, add 32, pop rbx, after 0",
        "41..42, pop rbx, after 0",
        "43..51, add 32, pop rbx, after 0",
    ];
    check(&source, &lines);
    // The same size with nothing in it.
    let one = "sub rsp, 40\ntest ecx, ecx\njz .bad\nadd rsp, 40\nret\n.bad:\n";
    let two = "sub rsp, 40\nmov [rsp+32], rbx\nxor ebx, ebx\ntest ecx, ecx\njz .bad\n\
        mov rbx, [rsp+32]\nadd rsp, 40\nret\n.bad:\n";
    let source = ways(one, "mov rbx, [rsp+32]\nadd rsp, 40\nret\n", two);
    let lines = [
        "0..4, first",
        "4..12, add 40, after 0",
        "13..19, add 40, after 0",
        "19..28, add 32, pop rbx, after 0",
        "29..33, after 0",
        "33..38, add 40, after 0",
        "38..53, add 32, pop rbx, after 0",
        "54..62, add 32, pop rbx, after 0",
    ];
    check(&source, &lines);
}

/// A helper makes space on the stack and goes back to the address in a register.
#[test]
fn prologue_in_a_helper() {
    let source = "g:\nsub rsp, 40\njmp r10\n\
        f:\nlea r10, [.after]\njmp g\n.after:\ncall other\nadd rsp, 40\nret\n";
    let lines = [
        "0..4, first",
        "4..7, add 40, after 0",
        "7..16, first",
        "16..25, add 40, after 7",
    ];
    check(source, &lines);
}

/// The top of the stack is the same on both ways, and only one of them saves the register.
#[test]
fn register_on_one_way_and_another_top() {
    let source = "global f\nf:\npush r12\nmov r12, rsp\nsub rsp, 32\ntest ecx, ecx\njz .skip\n\
        mov [rsp], rbx\nxor ebx, ebx\n.skip:\nlea rsp, [r12]\npop r12\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    let (object, _) = assemble("-f win64 --unwind", source);
    let lines = [
        "0..2, first",
        "2..9, pop r12, after 0",
        "9..17, add 32, pop r12, after 0",
        "17..19, pop rbx, add 24, pop r12, after 0",
    ];
    assert_eq!(tables(&object), lines);
}

/// A jump leads to the label after an `int3`, and the stack before the `int3` is another one.
#[test]
fn label_after_an_int3() {
    let source = "f:\npush rbx\nsub rsp, 32\ntest ecx, ecx\njz .bad\njs .next\n\
        .back:\nadd rsp, 32\npop rbx\nret\n\
        .bad:\npush rax\nint3\n.next:\njmp .back\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..15, add 32, pop rbx, after 0",
        "15..16, pop rbx, after 0",
        "17..18, add 32, pop rbx, after 0",
        "18..19, add 40, pop rbx, after 0",
        "19..21, add 32, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// Nothing else leads to the label, so the program goes on after the `int3`.
#[test]
fn label_only_after_an_int3() {
    let source = "f:\npush rbx\nsub rsp, 32\nint3\n.next:\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..10, add 32, pop rbx, after 0",
        "10..11, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// Only the code after a table of jumps leads to the label after the `int3`.
#[test]
fn label_after_an_int3_from_a_table_of_jumps() {
    let source = "f:\nsub rsp, 40\nmov [rsp+32], r12\ntest ecx, ecx\njz .bad\n\
        lea rax, [.table]\nmovsxd rcx, dword [rax+rcx*4]\nadd rax, rcx\njmp rax\n\
        .table:\ndd .one-.table\n\
        .one:\nsub rsp, 64\ntest eax, eax\njs .far\n\
        .back:\nxor r12d, r12d\nadd rsp, 64\ndec eax\njnz .one\n\
        mov r12, [rsp+32]\nadd rsp, 40\nret\n\
        .bad:\nint3\n.far:\njmp .back\n";
    let lines = [
        "0..4, first",
        "4..9, add 40, after 0",
        "9..29, add 32, pop r12, after 0",
        "33..37, add 32, pop r12, after 0",
        "37..48, add 96, pop r12, after 0",
        "48..61, add 32, pop r12, after 0",
        "62..63, add 32, pop r12, after 0",
        "63..65, add 96, pop r12, after 0",
    ];
    check(source, &lines);
}

/// A label after a call that never returns belongs to another function, with a stack of the same
/// size and other registers in it.
#[test]
fn label_after_a_call_with_the_same_size() {
    let source = "f:\npush rbx\npush r13\nsub rsp, 40\ntest ecx, ecx\njz later\ncall g\n\
        .back:\nxor ebx, ebx\nxor r13d, r13d\nadd rsp, 40\npop r13\npop rbx\nret\n\
        g:\npush r12\npush rsi\nsub rsp, 40\ntest ecx, ecx\njz .bad\n\
        add rsp, 40\npop rsi\npop r12\nret\n\
        .bad:\ncall other\nint3\nlater:\njmp f.back\n";
    let (object, messages) = assemble(
        "-f win64 --unwind",
        &format!("global f, g\nextern other\nsection .text\n{source}"),
    );
    assert_eq!(messages, "");
    let lines = tables(&object);
    let has = |range: &str, text: &str| {
        let line = lines.iter().find(|line| line.starts_with(range));
        assert!(
            line.is_some_and(|line| line.contains(text)),
            "{range} {lines:?}"
        );
    };
    has("7..25,", "add 40, pop r13, pop rbx");
    has("48..54,", "add 40, pop rsi, pop r12");
    has("54..56,", "add 40, pop r13, pop rbx");
    let source = source.replace("int3\n", "");
    let source = format!("global f, g\nextern other\nsection .text\n{source}");
    assert_eq!(not_clear(&source), ["f"]);
}

/// The code after a call that never returns leads back to the call, every time with less on the
/// stack.
#[test]
fn call_without_a_return_in_a_loop() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 56\ntest ecx, ecx\njs .next\n\
        .back:\nadd rsp, 8\ntest edx, edx\njz .bad\nmov rbx, [rbp-8]\nleave\nret\n\
        .bad:\ncall other\n.next:\nxor ebx, ebx\njmp .back\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbp, after 0",
        "5..9, pop rbx, pop rbp, after 0",
        "9..17, add 56, pop rbx, pop rbp, after 0",
        "17..26, add 48, pop rbx, pop rbp, after 0",
        "27..33, add 48, pop rbx, pop rbp, after 0",
        "33..37, add 56, pop rbx, pop rbp, after 0",
    ];
    check_last_call(source, ".bad:\ncall other\n", &lines, &["f"]);
}

/// The code after the `int3` of a helper has nothing to do with it, so it says nothing about the
/// call of the helper.
#[test]
fn call_of_a_helper_with_an_int3() {
    let source = "f:\npush rbx\npush r13\nmov r13, rsp\nsub rsp, 88\nand rsp, -64\n\
        mov [rsp+56], r13\ncall .helper\n\
        .next:\nlea rax, [.table]\nmovsxd rcx, dword [rax+rcx*4]\nadd rax, rcx\njmp rax\n\
        .table:\ndd .one-.table\n\
        .one:\ntest eax, eax\njs .far\n\
        .back:\nxor r13d, r13d\ndec dword [rsp+32]\njnz .next\n\
        mov rsp, [rsp+56]\npop r13\npop rbx\nret\n\
        .helper:\ntest ecx, ecx\njz .bad\nret\n\
        .bad:\npush r13\nmov r13, rsp\nsub rsp, rax\nint3\n\
        .far:\njmp .back\n";
    let lines = [
        "0..1, first",
        "1..3, pop rbx, after 0",
        "3..10, pop r13, pop rbx, after 0",
        "10..14, add 88, pop r13, pop rbx, after 0",
        "14..19, frame r13-0, pop r13, pop rbx, after 0",
        "19..40, rsp at 56, pop r13, pop rbx, after 0",
        "44..62, rsp at 56, pop r13, pop rbx, after 0",
        "62..64, pop r13, pop rbx, after 0",
        "64..65, pop rbx, after 0",
        "66..73, after 0",
        "73..79, pop r13, after 0",
        "79..80, frame r13-0, pop r13, after 0",
        "80..82, rsp at 56, pop r13, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// A table after a call leads to the label after an `int3`, so the code before the `int3` has
/// nothing to do with it.
#[test]
fn table_to_a_label_after_an_int3() {
    let source = "f:\npush rbx\npush rbp\nlea rbp, [rsp+128]\nsub rsp, 200\nmov [rsp+40], r12\n\
        test ecx, ecx\njz .start\ncall other\n\
        .back:\nmov r12, [rsp+40]\nlea rsp, [rbp-128]\npop rbp\npop rbx\nret\n\
        .start:\npush rax\npush rax\nlea rbx, [rsp+8]\ntest edx, edx\njz .bad\nadd rsp, 16\n\
        call other\n\
        .next:\nlea rax, [.table]\nmovsxd rcx, dword [rax+rcx*4]\nadd rax, rcx\njmp rax\n\
        .table:\ndd .one-.table\n\
        .one:\ntest eax, eax\njs .far\n\
        .last:\njmp .back\n\
        .bad:\nint3\n\
        .far:\njmp .last\n";
    let lines = [
        "0..1, first",
        "1..2, pop rbx, after 0",
        "2..17, pop rbp, pop rbx, after 0",
        "17..22, add 200, pop rbp, pop rbx, after 0",
        "22..40, add 40, pop r12, add 152, pop rbp, pop rbx, after 0",
        "40..41, pop rbp, pop rbx, after 0",
        "41..42, pop rbx, after 0",
        "43..44, add 40, pop r12, add 152, pop rbp, pop rbx, after 0",
        "44..45, add 48, pop r12, add 152, pop rbp, pop rbx, after 0",
        "45..58, add 56, pop r12, add 152, pop rbp, pop rbx, after 0",
        "58..79, add 40, pop r12, add 152, pop rbp, pop rbx, after 0",
        "83..89, add 40, pop r12, add 152, pop rbp, pop rbx, after 0",
        "89..90, add 56, pop r12, add 152, pop rbp, pop rbx, after 0",
        "90..92, add 40, pop r12, add 152, pop rbp, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// Two functions with stacks of the same size meet after a call that never returns, and only one of
/// them has the register there.
#[test]
fn stacks_of_the_same_size_after_a_call() {
    let source = "f:\nsub rsp, 136\nmov [rsp+96], rbp\ntest ecx, ecx\njz .one\ncall .helper\n\
        .back:\nmov rbp, [rsp+96]\nadd rsp, 136\nret\n\
        .helper:\npush r13\npush rdi\nsub rsp, 120\ntest edx, edx\njz .bad\n\
        add rsp, 120\npop rdi\npop r13\nret\n\
        .bad:\ncall other\n\
        .one:\nxor ebp, ebp\njmp .back\n";
    let lines = [
        "0..7, first",
        "7..12, add 136, after 0",
        "12..33, add 96, pop rbp, add 32, after 0",
        "34..36, after 0",
        "36..37, pop r13, after 0",
        "37..41, pop rdi, pop r13, after 0",
        "41..49, add 120, pop rdi, pop r13, after 0",
        "49..50, pop rdi, pop r13, after 0",
        "50..52, pop r13, after 0",
        "53..59, add 120, pop rdi, pop r13, after 0",
        "59..63, add 96, pop rbp, add 32, after 0",
    ];
    check_last_call(source, ".bad:\ncall other\n", &lines, &["f", "f.helper"]);
}

/// The stack has another size at the label after a call that never returns, and `rbp` is right for
/// both.
#[test]
fn frame_register_at_a_label_after_a_call() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 96\nmov [rbp-64], r12\n\
        test ecx, ecx\njz .fail\nlea r12, [rsp+8]\nsub rsp, 40\ntest edx, edx\njnz .out\nnop\n\
        .back:\nadd rsp, 40\nmov r12, [rsp+32]\nmov rsp, rbp\npop rbp\nret\n\
        .fail:\ncall other\n.out:\njmp .back\n";
    let lines = [
        "0..1, first",
        "1..8, pop rbp, after 0",
        "8..12, add 96, pop rbp, after 0",
        "12..25, add 32, pop r12, add 56, pop rbp, after 0",
        "25..34, add 72, pop r12, add 56, pop rbp, after 0",
        "34..42, add 32, pop r12, add 56, pop rbp, after 0",
        "42..43, pop rbp, after 0",
        "44..50, add 32, pop r12, add 56, pop rbp, after 0",
        "50..52, add 72, pop r12, add 56, pop rbp, after 0",
    ];
    check_last_call(source, ".fail:\ncall other\n", &lines, &["f"]);
}

/// The arguments on the stack stay there after the call, and `rbp` has the address of the frame.
#[test]
fn label_after_a_call_with_arguments() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\ntest ecx, ecx\njz .done\nsub rsp, 48\n\
        mov [rsp+32], rax\nmov [rsp+40], rax\ncall other\n.done:\ncall other\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..8, pop rbp, after 0",
        "8..16, add 32, pop rbp, after 0",
        "16..31, add 80, pop rbp, after 0",
        "31..37, frame rbp-0, pop rbp, after 0",
    ];
    check(source, &lines);
    let source = "f:\npush rbp\nmov rbp, rsp\nmov [rbp+16], ecx\njmp .check\n\
        .next:\npush rax\ncall other\n.check:\ndec dword [rbp+16]\njns .next\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..9, pop rbp, after 0",
        "9..21, frame rbp-0, pop rbp, after 0",
    ];
    check(source, &lines);
}

/// Every round of the loop leaves less on the stack, and the first one skips the call.
#[test]
fn call_in_a_loop_with_less_on_the_stack() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 264\nmov ebx, 8\ntest ecx, ecx\n\
        jz .skip\n.next:\ncall other\n.skip:\nadd rsp, 16\ndec ebx\njnz .next\n\
        mov rbx, [rbp-8]\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbp, after 0",
        "5..12, pop rbx, pop rbp, after 0",
        "12..21, add 264, pop rbx, pop rbp, after 0",
        "21..39, frame rbp-16, add 8, pop rbx, pop rbp, after 0",
    ];
    check(source, &lines);
}

/// The first label after an `int3` is one of a table of jumps.
#[test]
fn label_of_a_table_after_an_int3() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\nlea rax, [.table]\n\
        movsxd rcx, dword [rax+rcx*4]\nadd rax, rcx\njmp rax\n\
        .table:\ndd .one - .table, .two - .table\n\
        .one:\nsub rsp, 32\ncall other\nint3\n.two:\ncall other\nleave\nret\n";
    let lines = [
        "0..1, first",
        "1..8, pop rbp, after 0",
        "8..24, add 32, pop rbp, after 0",
        "32..36, add 32, pop rbp, after 0",
        "36..42, add 64, pop rbp, after 0",
        "42..48, add 32, pop rbp, after 0",
    ];
    check(source, &lines);
}

/// Only one of the ways saves the register, and the code after both of them can not tell which one
/// it was.
#[test]
fn register_on_one_way_only() {
    let head = "default rel\nglobal f, g\nextern other\nsection .text\n";
    for call in ["", "call other\n"] {
        let source = format!(
            "{head}f:\nsub rsp, 56\nmov [rsp+40], ecx\ntest ecx, ecx\njz .skip\n\
             mov [rsp+48], rbx\nxor ebx, ebx\n{call}.skip:\ncall other\n\
             cmp dword [rsp+40], 0\nje .end\nmov rbx, [rsp+48]\n.end:\nadd rsp, 56\nret\n"
        );
        assert_eq!(not_clear(&source), ["f"], "{call}");
        // The same in a loop.
        let source = source.replace("mov [rsp+40], ecx", ".next:\nmov [rsp+40], ecx");
        let source = source.replace(".end:\n", ".end:\ndec dword [rsp+44]\njnz .next\n");
        assert_eq!(not_clear(&source), ["f"], "{call}");
    }
}

/// Every way has the register on the stack, and one of them has it in a second place that stays
/// there for longer.
#[test]
fn register_in_two_places() {
    let source = "global f\nextern other\nsection .text\nf:\nsub rsp, 56\npush rbx\n\
        test ecx, ecx\njz .same\nmov [rsp+48], rbx\nxor ebx, ebx\n.same:\npop rax\n\
        sub rsp, 16\ncall other\nadd rsp, 72\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// The top of the stack comes from a register that a call may change, so it may be above the
/// registers that the function saved.
#[test]
fn top_from_an_unclear_register() {
    let source = "global f\nf:\npush r12\nmov r12, rsp\nsub rsp, 32\nmov [rsp], rbx\nmov r10, rsp\n\
        xor ebx, ebx\ncall .move\nlea rsp, [r12]\nnop\npop r12\nret\n\
        .move:\nadd r12, 16\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// A function saves a register at an address that a call may change.
#[test]
fn register_at_an_unclear_address() {
    let source = "global f\nf:\npush r13\nmov r13, rsp\nsub rsp, 64\ncall .move\nmov [r13-16], rbx\n\
        xor ebx, ebx\nnop\nmov rbx, [r13-16]\nadd rsp, 64\npop r13\nret\n\
        .move:\nadd r13, 8\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    // Without a change the caller still has its value.
    let source = "global f\nf:\nmov [rcx], rbx\nmov [rcx+8], rsi\nxor eax, eax\nret\n";
    assert!(not_clear(source).is_empty());
}

/// Code that ends the program does not go on in the next function, whatever that one changes.
#[test]
fn interrupt_before_a_function_that_changes_registers() {
    let source = "global f, g\nf:\npush r12\nmov r12, rsp\nsub rsp, 32\ncall .last\nlea rsp, [r12]\n\
        pop r12\nret\n.last:\ntest ecx, ecx\njz .end\nret\n.end:\nint 0x29\n\
        g:\nadd r12, 16\nret\n";
    let lines = [
        "0..2, first",
        "2..9, pop r12, after 0",
        "9..18, add 32, pop r12, after 0",
        "18..20, pop r12, after 0",
    ];
    check(source, &lines);
}

/// Many ways save different registers and meet after calls.
#[test]
fn registers_on_some_ways_with_calls() {
    let source = "global f\nextern other\nsection .text\nf:\nsub rsp, 56\ntest ecx, ecx\njz .bad2\n\
        mov [rsp+48], r13\ntest edx, edx\njz .bad1\nmov [rsp+40], r12\ntest r8d, r8d\njz .one\n\
        js .two\nxor r12d, r12d\ncall other\nmov r12, [rsp+40]\n\
        .back:\nxor r13d, r13d\ncall other\nmov r13, [rsp+48]\nadd rsp, 56\nret\n\
        .bad1:\ncall other\n.one:\njmp .back\n.bad2:\ncall other\n.two:\njmp .back\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// The function starts with a `nop`, and the one before it ends with a call that never returns.
#[test]
fn nop_at_the_start() {
    let source = "f:\nsub rsp, 40\ncall other\nint3\nalign 16\n\
        g:\nnop\nsub rsp, 56\ncall other\nadd rsp, 56\nret\n";
    let lines = [
        "0..4, first",
        "4..16, add 40, after 0",
        "16..21, first",
        "21..30, add 56, after 16",
    ];
    check(source, &lines);
}

/// A loop goes through a label after a call that never returns, with less on the stack.
#[test]
fn label_after_a_call_in_a_loop() {
    let source = "f:\npush rbp\nlea rbp, [rsp+128]\nadd rsp, -80\nmov [rbp-144], r12\n\
        sub rsp, 40\nlea rax, [.table]\nmovsxd rcx, dword [rax+rcx*4]\nadd rax, rcx\n\
        test ecx, ecx\njc .l1\njs .l3\n\
        .l2:\nadd rsp, 40\njmp rax\n.table:\ndd .l12 - .table\n\
        .l12:\ntest ecx, ecx\npush r15\njz .l15\npop r14\njnz .l12\n\
        mov r12, [rbp-144]\nadd rsp, 80\npop rbp\nret\n\
        .l15:\ncall other\nint3\n.l3:\ncall other\nint3\n.l1:\njmp .l2\n";
    let lines = [
        "0..1, first",
        "1..13, pop rbp, after 0",
        "13..20, add 80, pop rbp, after 0",
        "20..24, add 64, pop r12, add 8, pop rbp, after 0",
        "24..48, add 104, pop r12, add 8, pop rbp, after 0",
        "48..50, add 64, pop r12, add 8, pop rbp, after 0",
        "54..58, add 64, pop r12, add 8, pop rbp, after 0",
        "58..62, pop r15, add 64, pop r12, add 8, pop rbp, after 0",
        "62..75, add 64, pop r12, add 8, pop rbp, after 0",
        "75..76, pop rbp, after 0",
        "77..83, pop r15, add 64, pop r12, add 8, pop rbp, after 0",
        "83..91, add 104, pop r12, add 8, pop rbp, after 0",
    ];
    check(source, &lines);
    let source = source.replace("int3\n", "");
    assert_eq!(
        not_clear(&format!(
            "default rel\nglobal f, g\nextern other\nsection .text\n{source}"
        )),
        ["f"]
    );
}

/// An aligned label in the middle of a function.
#[test]
fn aligned_global_label_inside() {
    let source = "f:\npush rbx\nsub rsp, 32\nxor eax, eax\nalign 16\n\
        g:\ncall other\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..25, add 32, pop rbx, after 0",
        "25..26, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// The first table of a function is not at its start. The entry at the end of the chain has no
/// codes, as Windows undoes those of the whole chain.
#[test]
fn first_table_after_the_start() {
    let source = "global f, g\nextern other\nf:\ndb 0x48, 0x89, 0xC8\nret\n\
        .tail:\nadd rsp, 32\nnop\npop rbx\nret\n\
        g:\npush rbx\nsub rsp, 32\ncall other\njmp f.tail\n";
    assert_eq!(not_clear(source), ["f"]);
    let (object, _) = assemble("-f win64 --unwind", source);
    let lines = [
        "4..8, add 32, pop rbx, after 0",
        "8..10, pop rbx, after 0",
        "11..12, after 0",
        "12..16, pop rbx, after 0",
        "16..23, add 32, pop rbx, after 0",
    ];
    assert_eq!(tables(&object), lines);
}

/// A label in a table gets every stack of the jump to it.
#[test]
fn table_of_jumps_with_two_stacks() {
    let source = "global f\nextern other\nf:\npush rbx\ntest ecx, ecx\njz .go\npush rsi\n\
        .go:\njmp rdx\n.next:\ncall other\npop rbx\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    let (object, _) = assemble("-f win64 --unwind", source);
    assert_eq!(tables(&object), ["0..1, first", "1..6, pop rbx, after 0"]);
}

/// Code in another file gets the address of the place where the function goes on.
#[test]
fn way_back_from_another_file() {
    let source = "f:\npush rbx\nsub rsp, 32\nlea r10, [.back]\njmp other\n\
        .back:\nadd rsp, 32\npop rbx\nret\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbx, after 0",
        "5..21, add 32, pop rbx, after 0",
        "21..22, pop rbx, after 0",
    ];
    check(source, &lines);
}

/// A function may take its arguments from the stack.
#[test]
fn call_that_takes_arguments() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush rcx\ncall .take\ncall other\nleave\nret\n\
        .take:\nret 8\n";
    let lines = [
        "0..1, first",
        "1..5, pop rbp, after 0",
        "5..10, add 8, pop rbp, after 0",
        "10..16, frame rbp-0, pop rbp, after 0",
    ];
    check(source, &lines);
    let source = "global f\nf:\npush rcx\ncall .take\nret\n.take:\njmp .end\n.end:\nret 8\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// A helper may give back other values in the registers that a function has to keep.
#[test]
fn registers_after_a_call() {
    let source = "global f\nf:\npush rbx\nsub rsp, 48\nlea rbx, [rsp+32]\ncall .move\n\
        mov rsp, rbx\npop rbx\nret\n.move:\nadd rbx, 16\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, rax\ncall .leaf\nleave\nret\n\
        .leaf:\npush rbp\nxor ebp, ebp\npop rbp\nret\n";
    let lines = [
        "0..1, first",
        "1..7, pop rbp, after 0",
        "7..13, frame rbp-0, pop rbp, after 0",
        "14..15, first",
        "15..18, pop rbp, after 14",
    ];
    check(source, &lines);
}

/// A function may go on in the next one after a call.
#[test]
fn call_before_the_next_function() {
    let source = "f:\nmov r11, rsp\nlea r8, [rsp+8]\nsub rsp, 40\nand rsp, -32\ncall first\n\
        xor eax, eax\nmov rsp, r11\nret\n\
        first:\ncall nothing\ng:\nadd r8, 16\nret\nnothing:\nret\n";
    let lines = [
        "0..12, first",
        "12..16, add 40, after 0",
        "16..21, frame r8-16, add 8, after 0",
        "21..26, frame r11-0, after 0",
        "27..32, first",
    ];
    check(source, &lines);
}

/// The way out of a helper may be behind a table of jumps or have an unknown stack.
#[test]
fn registers_after_an_unclear_helper() {
    let function = "global f\nextern other\nf:\npush rbx\nsub rsp, 48\nlea rbx, [rsp+32]\n\
        call helper\nmov eax, 64\nsub rsp, rax\ncall other\nmov rsp, rbx\npop rbx\nret\n";
    let helpers = [
        "helper:\nlea rax, [rel .table]\nmovsxd rdx, dword [rax+rcx*4]\nadd rax, rdx\njmp rax\n\
            .table:\ndd .one - .table\n.one:\nadd rbx, 16\nret\n",
        "helper:\nmov r11, rsp\nsub rsp, rcx\nadd rbx, 16\nadd rsp, rcx\nret\n",
    ];
    for helper in helpers {
        assert_eq!(not_clear(&format!("{function}{helper}")), ["f"], "{helper}");
        let same = helper.replace("add rbx, 16", "add rcx, 16");
        assert!(not_clear(&format!("{function}{same}")).is_empty(), "{same}");
    }
}

/// Shared code calls a helper and goes on at an address in a register. The label after the helper
/// has nothing to do with it.
#[test]
fn label_after_a_helper_of_shared_code() {
    let start = |name| format!("{name}:\npush rdi\nlea rax, [step]\nlea r10, [{name}.after]\n");
    let (f, g, h) = (start("f"), start("g"), start("h"));
    let source = format!(
        "global h, last\n{f}jmp h.shared\n.after:\nxor eax, eax\nret\n\
        {g}jmp h.shared\nstep:\njmp last\ng.after:\ninc r10\nret\n\
        {h}.shared:\ncall rax\npop rdi\njmp r10\n.after:\nxor eax, eax\nret\nlast:\nret\n"
    );
    let lines = [
        "0..1, first",
        "1..17, pop rdi, after 0",
        "20..21, after 0",
        "21..37, pop rdi, after 0",
        "43..44, after 0",
        "44..61, pop rdi, after 0",
    ];
    check(&source, &lines);
}

/// A function still saves a register for its caller after a helper with an unknown stack.
#[test]
fn push_after_an_unclear_helper() {
    let source = "f:\ncall helper\npush rbx\nsub rsp, 32\nmov ebx, 1\ncall other\nadd rsp, 32\n\
        pop rbx\nret\n\
        helper:\nmov r11, rsp\npush rbx\nsub rsp, rcx\nadd rsp, rcx\npop rbx\nret\n";
    let lines = [
        "0..6, first",
        "6..10, pop rbx, after 0",
        "10..24, add 32, pop rbx, after 0",
        "24..25, pop rbx, after 0",
        "26..30, first",
        "30..33, pop rbx, after 26",
        "33..38, frame r11-16, add 8, pop rbx, after 26",
    ];
    check(source, &lines);
}

/// A value next to a saved register, in instructions whose memory has no size in the source.
#[test]
fn sizes_of_values() {
    let writes = [
        "movss [rsp+44], xmm0",
        "movd [rsp+44], xmm0",
        "movd [rsp+44], mm0",
        "movq [rsp+40], xmm0",
        "vmovss [rsp+44], xmm0",
        "pextrb [rsp+47], xmm0, 1",
        "pextrw [rsp+46], xmm0, 1",
        "pextrd [rsp+44], xmm0, 1",
        "extractps [rsp+44], xmm0, 1",
        "kmovw [rsp+46], k1",
        "setc [rsp+47]",
        "stmxcsr [rsp+44]",
        "fnstcw [rsp+46]",
        "fstp tword [rsp+38]",
        "fnstenv [rsp+20]",
        "movntdq [rsp+32], xmm0",
    ];
    for write in writes {
        let source = format!("f:\npush rbx\nsub rsp, 48\n{write}\nalign 32, nop\ncall other\n");
        let lines = [
            "0..1, first",
            "1..5, pop rbx, after 0",
            "5..37, add 48, pop rbx, after 0",
        ];
        check(&source, &lines);
    }
    // Nobody knows how much of the stack this one writes.
    let source = "global f\nextern other\nf:\npush rbx\nsub rsp, 48\nxsave [rsp]\ncall other\n\
        add rsp, 48\npop rbx\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    let source = "f:\npush rbx\nxsave [rcx]\ncall other\npop rbx\nret\n";
    check(source, &["0..1, first", "1..10, pop rbx, after 0"]);
}

/// Two registers in one `push` or `pop`.
#[test]
fn pairs_of_registers() {
    let source = "global f, g\nextern other\n\
        f:\npush rbx, rsi\nsub rsp, 40\ncall other\nadd rsp, 40\npop rsi, rbx\nret\n\
        g:\npush rbx\ncall other\npop rsi, rbx\ncall other\nret\n";
    assert_eq!(not_clear(source), ["f", "g"]);
}

/// A segment register takes 8 bytes of the stack.
#[test]
fn segment_registers() {
    let source =
        "f:\npush fs\npush gs\nsub rsp, 40\ncall other\nadd rsp, 40\npop gs\npop fs\nret\n";
    let lines = [
        "0..2, first",
        "2..4, add 8, after 0",
        "4..8, add 16, after 0",
        "8..17, add 56, after 0",
        "17..19, add 16, after 0",
        "19..21, add 8, after 0",
    ];
    check(source, &lines);
}

/// A jump to another function after the end of the stack tells nothing about the labels of a table.
#[test]
fn table_of_jumps_and_a_last_jump() {
    let source = "f:\nsub rsp, 40\nlea rax, [.table]\nmovsxd rcx, dword [rax+rcx*4]\n\
        add rax, rcx\njmp rax\n.one:\ncall other\nadd rsp, 40\njmp g\n\
        .two:\ncall other\nadd rsp, 40\nret\n\
        .table:\ndd .one-.table, .two-.table\ng:\nret\n";
    let lines = [
        "0..4, first",
        "4..29, add 40, after 0",
        "31..40, add 40, after 0",
    ];
    check(source, &lines);
}

/// The nearest jump through a register leads to a label, with or without something on the stack.
#[test]
fn tables_of_jumps_with_different_stacks() {
    let source = "global f\nextern other\nf:\ntest ecx, ecx\njz .more\n\
        movaps [rsp+8], xmm6\njmp rax\n.one:\nxorps xmm6, xmm6\nmovaps xmm6, [rsp+8]\nret\n\
        .more:\nsub rsp, 40\njmp rax\n.two:\ncall other\nadd rsp, 40\nret\n";
    assert_eq!(not_clear(source), Vec::<String>::new());
}

/// The stack of the code before a label is not always the one of the label.
#[test]
fn function_without_a_way_to_it() {
    let source = "global f\nextern other, exit\nf:\nsub rsp, 40\nlea rcx, [rel handler]\n\
        call other\ncall exit\nhandler:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// Windows ends the program in these interrupts, so a function may end there.
#[test]
fn interrupts_at_the_end() {
    for number in ["3", "0x29"] {
        let source = format!(
            "f:\nsub rsp, 40\nmov ecx, 7\nint {number}\ng:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n"
        );
        let lines = [
            "0..4, first",
            "4..11, add 40, after 0",
            "11..15, first",
            "15..24, add 40, after 11",
        ];
        check(&source, &lines);
    }
}

/// The general registers that get new values. A function for each register has its only address of
/// the frame there.
fn changed(instruction: &str) -> Vec<&'static str> {
    let names = NAMES.iter().copied().filter(|name| *name != "rsp");
    let mut source =
        String::from("default rel\nsection .data\nspot: times 64 db 0\nsection .text\n");
    for name in names.clone() {
        source += &format!(
            "global f_{name}\nf_{name}:\nmov {name}, rsp\nand rsp, -32\n{instruction}\nnop\n\
                mov rsp, {name}\nret\n"
        );
    }
    let functions = not_clear_in("elf64", &source);
    let lost = |name: &&str| functions.iter().any(|function| function[2..] == **name);
    names.filter(lost).collect()
}

/// Instructions that change registers without naming them, or that name more than one.
#[test]
fn registers_with_new_values() {
    let exact: [(&str, &[&str]); 49] = [
        ("cpuid", &["rax", "rcx", "rdx", "rbx"]),
        ("rdtscp", &["rax", "rcx", "rdx"]),
        ("imul rsi", &["rax", "rdx"]),
        ("imul rsi, rbx", &["rsi"]),
        ("imul rsi, rbx, 3", &["rsi"]),
        ("mul rsi", &["rax", "rdx"]),
        ("mul rsi, rbx", &["rsi"]),
        ("mul rsi, rbx, 3", &["rsi"]),
        ("mul rsi, rbx, rdi", &["rsi"]),
        ("mul rsi, rbx, spot", &["rsi"]),
        ("{nf} mul rbx, r12, rsi", &["rbx", "r12"]),
        ("{nf} mul si, bx, di", &["rsi"]),
        ("{nf} mul r31, rbx, rdi", &[]),
        ("cmpxchg rsi, rbx", &["rax", "rsi"]),
        ("cmpxchg [spot], rbx", &["rax"]),
        ("cbw", &["rax"]),
        ("cwde", &["rax"]),
        ("cdqe", &["rax"]),
        ("lahf", &["rax"]),
        ("xlatb", &["rax"]),
        ("cmpxchg8b [spot]", &["rax", "rdx"]),
        ("cmpxchg16b [spot]", &["rax", "rdx"]),
        ("pcmpestri xmm1, xmm2, 0", &["rcx"]),
        ("pcmpistri xmm1, xmm2, 0", &["rcx"]),
        ("vpcmpestri xmm1, xmm2, 0", &["rcx"]),
        ("vpcmpistri xmm1, xmm2, 0", &["rcx"]),
        ("syscall", &["rax", "rcx", "r11"]),
        ("xchg ebx, esi", &["rbx", "rsi"]),
        ("xadd rbx, r12", &["rbx", "r12"]),
        ("xadd [spot], r12", &["r12"]),
        ("mulx rbx, r12, rsi", &["rbx", "r12"]),
        ("mulx rsi, rbx", &["rsi"]),
        ("cmpbexadd [spot], rbx, rsi", &["rbx"]),
        ("mov ah, 1", &["rax"]),
        ("mov bh, 1", &["rbx"]),
        ("mov sil, 1", &["rsi"]),
        ("movd r13d, xmm1", &["r13"]),
        ("setc r14b", &["r14"]),
        ("mov ds, eax", &[]),
        ("movdqa xmm3, xmm5", &[]),
        ("loop $+2", &["rcx"]),
        ("loopne $+2", &["rcx"]),
        ("jrcxz $+2", &[]),
        ("jz $+2", &[]),
        ("xbegin $+6", &["rax"]),
        ("inc rbx, r12", &["rbx"]),
        ("inc rbx, r12\ndec rbx", &["rbx"]),
        ("lea r12, [spot]", &["r12"]),
        ("lea r12, [rbx*2]", &["r12"]),
    ];
    for (instruction, registers) in exact {
        assert_eq!(changed(instruction), registers, "{instruction}");
    }
    // Some of these may count as a change of one more register.
    let least: [(&str, &[&str]); 17] = [
        ("mul rsi", &["rax", "rdx"]),
        ("div rsi", &["rax", "rdx"]),
        ("idiv rsi", &["rax", "rdx"]),
        ("rdtsc", &["rax", "rdx"]),
        ("rdmsr", &["rax", "rdx"]),
        ("rdpmc", &["rax", "rdx"]),
        ("xgetbv", &["rax", "rdx"]),
        ("cwd", &["rdx"]),
        ("cdq", &["rdx"]),
        ("cqo", &["rdx"]),
        ("rep movsb", &["rcx", "rsi", "rdi"]),
        ("rep stosq", &["rcx", "rdi"]),
        ("lodsd", &["rax", "rsi"]),
        ("repe cmpsw", &["rcx", "rsi", "rdi"]),
        ("repne scasb", &["rcx", "rdi"]),
        ("rep insd", &["rcx", "rdi"]),
        ("rep outsb", &["rcx", "rsi"]),
    ];
    for (instruction, registers) in least {
        let changed = changed(instruction);
        let missing = |name: &&&str| !changed.contains(*name);
        assert_eq!(registers.iter().find(missing), None, "{instruction}");
        assert!(!changed.contains(&"rbx"), "{instruction}");
    }
}

/// Instructions that only read the registers and the memory in their first operand.
#[test]
fn operands_that_are_only_read() {
    let registers = [
        "cmp rbx, rsi",
        "test rbx, rsi",
        "bt rbx, 3",
        "nop rbx",
        "out dx, al",
        "ptest xmm1, xmm2",
        "comisd xmm1, xmm2",
        "invlpg [spot]",
        "push rbx\nadd rsp, 8",
    ];
    for instruction in registers {
        assert_eq!(changed(instruction), [""; 0], "{instruction}");
    }
    let memory = [
        "cmp qword [rsp], 1",
        "test qword [rsp], 1",
        "bt qword [rsp], 1",
        "nop qword [rsp]",
        "mul qword [rsp]",
        "div qword [rsp]",
        "idiv qword [rsp]",
        "ldmxcsr [rsp]",
        "vldmxcsr [rsp]",
        "fbld [rsp]",
        "fld qword [rsp]",
        "fldcw [rsp]",
        "fldenv [rsp]",
        "frstor [rsp]",
        "prefetcht0 [rsp]",
        "clflush [rsp]",
        "clflushopt [rsp]",
        "clwb [rsp]",
        "cldemote [rsp]",
        "invlpg [rsp]",
        "vmclear [rsp]",
        "vmptrld [rsp]",
        "vmxon [rsp]",
        "bndstx [rsp], bnd0",
    ];
    for instruction in memory {
        let source = format!("global f\nf:\npush rbx\nxor ebx, ebx\n{instruction}\npop rbx\nret\n");
        assert_eq!(not_clear(&source), [""; 0], "{instruction}");
    }
    for instruction in ["add qword [rsp], 1", "bts qword [rsp], 1", "mov [rsp], ecx"] {
        let source = format!("global f\nf:\npush rbx\nxor ebx, ebx\n{instruction}\npop rbx\nret\n");
        assert_eq!(not_clear(&source), ["f"], "{instruction}");
    }
}

/// Memory that an instruction writes right before a saved register, and one byte into it.
#[test]
fn sizes_of_large_values() {
    let writes = [
        ("fxsave", 512),
        ("fxsave64", 512),
        ("fsave", 108),
        ("fnsave", 108),
        ("fstenv", 28),
        ("fnstenv", 28),
        ("fbstp", 10),
        ("vmptrst", 8),
        ("bndmov", 16),
        ("vmovups yword", 32),
        ("vmovups zword", 64),
    ];
    for (write, size) in writes {
        let last = match write {
            "vmovups yword" => ", ymm1",
            "vmovups zword" => ", zmm1",
            "bndmov" => ", bnd1",
            _ => "",
        };
        for (more, names) in [(0, &[][..]), (1, &["f"][..])] {
            let source = format!(
                "global f\nextern other\nf:\npush rbx\nxor ebx, ebx\nsub rsp, 512\n\
                    {write} [rsp+{}]{last}\ncall other\nadd rsp, 512\npop rbx\nret\n",
                512 - size + more
            );
            assert_eq!(not_clear(&source), names, "{write} {more}");
        }
    }
}

/// How many bytes an instruction takes on the stack.
#[test]
fn sizes_on_the_stack() {
    let sizes = [
        ("push rbx", 8),
        ("push 5", 8),
        ("push word 5", 2),
        ("push bx", 2),
        ("o16 push 5", 2),
        ("push qword [spot]", 8),
        ("push word [spot]", 2),
        ("push fs", 8),
        ("pushf", 8),
        ("pushfq", 8),
        ("pushfw", 2),
        ("o16 pushf", 2),
        ("enter 24, 0", 32),
        ("enterq 24, 0", 32),
        ("dec rsp", 1),
        ("lea rsp, [rsp-24]", 24),
    ];
    for (instruction, size) in sizes {
        let source = format!(
            "default rel\nglobal f\nsection .data\nspot: dq 0\nsection .text\n\
                f:\n{instruction}\nnop\nlea rsp, [rsp+{size}]\nret\n"
        );
        let (object, messages) = assemble("-f elf64 --unwind", &source);
        assert_eq!(messages, "", "{instruction}");
        let rows = rows(&object);
        let after = format!(", rsp+{}", 8 + size);
        let found = rows[1].contains(&after) && rows[2].contains(", rsp+8");
        assert!(found, "{instruction} {rows:?}");
    }
    let sizes = [
        ("pop rcx", 8),
        ("pop cx", 2),
        ("pop qword [spot]", 8),
        ("pop word [spot]", 2),
        ("pop fs", 8),
        ("popf", 8),
        ("popfq", 8),
        ("popfw", 2),
        ("o16 popf", 2),
        ("inc rsp", 1),
    ];
    for (instruction, size) in sizes {
        let source = format!(
            "default rel\nglobal f\nsection .data\nspot: dq 0\nsection .text\n\
                f:\nsub rsp, 64\n{instruction}\nnop\nlea rsp, [rsp+{}]\nret\n",
            64 - size
        );
        let (object, messages) = assemble("-f elf64 --unwind", &source);
        assert_eq!(messages, "", "{instruction}");
        let rows = rows(&object);
        let after = format!(", rsp+{}", 72 - size);
        let found = rows[2].ends_with(&after) && rows[3].ends_with(", rsp+8");
        assert!(found, "{instruction} {rows:?}");
    }
    let unknown = [
        "push rbx, rsi",
        "push2 rbx, rsi",
        "push2p rbx, rsi",
        "pop rbx, rsi",
        "pop2 rbx, rsi",
        "pop2p rbx, rsi",
        "enterw 8, 0",
        "enter 8, 1",
        "o16 enter 8, 0",
        "leavew",
        "o16 leave",
        "mov esp, eax",
    ];
    for instruction in unknown {
        let source = format!(
            "[warning -prefix-opsize]\nglobal f\nextern other\nf:\nsub rsp, 40\n{instruction}\ncall other\nint3\n"
        );
        assert_eq!(not_clear(&source), ["f"], "{instruction}");
    }
}

/// The label after an instruction that never goes on has the stack of the jump to it.
#[test]
fn instructions_at_the_end() {
    let ends = [
        "jmpabs 0x1000",
        "sysret",
        "sysexit",
        "hlt",
        "ud0 eax, ecx",
        "ud1 eax, ecx",
        "ud2",
        "ud2a",
        "ud2b",
        "iretq",
        "iretd",
        "jmp rax",
        "jmp [rcx]",
        "jmp other",
    ];
    for end in ends {
        let source = format!(
            "global f\nextern other\nf:\ntest ecx, ecx\njz .go\npush rbx\n{end}\n.go:\n\
                sub rsp, 40\ncall other\nadd rsp, 40\nret\n"
        );
        assert_eq!(not_clear(&source), [""; 0], "{end}");
    }
    let source = "global f\nextern other\nf:\ntest ecx, ecx\njz .go\npush rbx\nnop\n.go:\n\
        sub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// The place of a value that the function did not save decides whether it is an argument.
#[test]
fn values_from_the_caller() {
    for (format, offset, names) in [
        ("win64", 40, &[][..]),
        ("win64", 36, &["f"]),
        ("elf64", 8, &[]),
        ("elf64", 4, &["f"]),
    ] {
        let source = format!(
            "global f\nextern other\nf:\nmov rbx, [rsp+{offset}]\nsub rsp, 40\ncall other\n\
                add rsp, 40\nret\n"
        );
        assert_eq!(not_clear_in(format, &source), names, "{format} {offset}");
    }
}

/// The frame is in another register after an exchange.
#[test]
fn exchange_of_registers() {
    let source =
        "f:\nmov r11, rsp\nand rsp, -32\nxchg r11, r10\nxor r11d, r11d\nmov rsp, r10\nret\n";
    let lines = ["0, rsp+8", "7, r11+8", "10, r10+8", "16, rsp+8", "17, end"];
    check_linux(source, &lines);
}

/// An instruction with a mask or with a part of a register saves nothing.
#[test]
fn values_that_are_not_whole() {
    let source = |save: &str| {
        format!(
            "global f\nextern other\nf:\nsub rsp, 72\n{save}\nxorps xmm6, xmm6\nxor ebx, ebx\n\
                call other\nadd rsp, 72\nret\n"
        )
    };
    let find = |save: &str| {
        let (object, _) = assemble("-f win64 --unwind", &source(save));
        let lines = tables(&object).join("\n");
        (lines.contains("xmm6"), lines.contains("rbx"))
    };
    assert_eq!(find("movaps [rsp+32], xmm6"), (true, false));
    assert_eq!(find("vmovdqu [rsp+32], xmm6"), (true, false));
    assert_eq!(find("vmovdqu32 [rsp+32]{k1}, xmm6"), (false, false));
    assert_eq!(find("movlps [rsp+32], xmm6"), (false, false));
    assert_eq!(find("mov esi, 1\nmovaps [rsp+32], xmm6"), (true, false));
    assert_eq!(
        find("vpxorq zmm6, zmm6, zmm6\nmovaps [rsp+32], xmm6"),
        (false, false)
    );
    assert_eq!(
        find("vpxor ymm6, ymm6, ymm6\nmovaps [rsp+32], xmm6"),
        (false, false)
    );
    assert_eq!(find("movaps [rsp+rcx+32], xmm6"), (false, false));
    assert_eq!(find("movaps [esp+32], xmm6"), (false, false));
    assert_eq!(find("mov [rsp+32], rbx"), (false, true));
    assert_eq!(find("mov [rsp+32], ebx"), (false, false));
    assert_eq!(find("mov [rsp+rcx+32], rbx"), (false, false));
    assert_eq!(find("mov [rsp+rcx*2+32], rbx"), (false, false));
    assert_eq!(find("mov [esp+32], rbx"), (false, false));
}

/// Every form of the long `nop` as bytes, with a displacement that is an instruction on its own.
#[test]
fn bytes_of_long_nops() {
    let forms: [&[u8]; 18] = [
        &[0x00],
        &[0x03],
        &[0x04, 0x00],
        &[0x04, 0x53],
        &[0x04, 0x25, 0x53, 0x53, 0x53, 0x53],
        &[0x05, 0x53, 0x53, 0x53, 0x53],
        &[0x40, 0x53],
        &[0x44, 0x00, 0x53],
        &[0x44, 0x25, 0x53],
        &[0x45, 0x53],
        &[0x80, 0x53, 0x53, 0x53, 0x53],
        &[0x84, 0x00, 0x53, 0x53, 0x53, 0x53],
        &[0x84, 0x25, 0x53, 0x53, 0x53, 0x53],
        &[0x85, 0x53, 0x53, 0x53, 0x53],
        &[0xC0],
        &[0xC4],
        &[0xC5],
        &[0x43, 0x53],
    ];
    let source = |bytes: &[u8]| {
        let bytes: Vec<String> = bytes.iter().map(|byte| byte.to_string()).collect();
        format!(
            "global f\nextern other\nf:\npush rbx\ndb 0x0F, 0x1F, {}\ncall other\npop rbx\nret\n",
            bytes.join(", ")
        )
    };
    for form in forms {
        assert_eq!(not_clear(&source(form)), [""; 0], "{form:x?}");
        let last = form.len() - 1;
        if last > 0 {
            assert_eq!(not_clear(&source(&form[..last])), ["f"], "{form:x?}");
        }
        let longer = [form, &[0x53]].concat();
        assert_eq!(not_clear(&source(&longer)), ["f"], "{form:x?}");
    }
}

/// A new top of the stack from somewhere else may be above the saved registers.
#[test]
fn top_from_somewhere_else() {
    let source = |change: &str| {
        format!(
            "global f\nextern other\nf:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 40\n\
                xor ebx, ebx\n{change}\ncall other\nmov rbx, [rbp-8]\nleave\nret\n"
        )
    };
    let elsewhere = [
        "mov rsp, rcx",
        "mov rsp, [rcx]",
        "pop rsp",
        "lea rsp, [rcx+8]",
        "xchg rsp, rcx",
        "xchg rcx, rsp",
    ];
    for change in elsewhere {
        assert_eq!(not_clear(&source(change)), ["f"], "{change}");
    }
    let below = [
        "sub rsp, rcx",
        "lea rsp, [rsp-8]",
        "mov rdi, rcx",
        "mov rdi, [rcx]",
        "pop rcx",
        "lea rdi, [rcx+8]",
        "xchg rdi, rcx",
    ];
    for change in below {
        let change = format!("sub rsp, rax\n{change}");
        assert_eq!(not_clear(&source(&change)), [""; 0], "{change}");
    }
    let source = "global f\nextern other\nf:\npush r12\npush r13\nmov r13, rsp\nxor r12d, r12d\n\
        mov rbp, rcx\nleave\ncall other\nint3\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// There is a limit for the number of saved values.
#[test]
fn many_saved_values() {
    for (count, names) in [(39, &[][..]), (40, &["f"])] {
        let copies: String = (0..count)
            .map(|index| format!("mov [rsp+{}], rbx\n", 40 + 8 * index))
            .collect();
        let source = format!(
            "global f\nextern other\nf:\nsub rsp, 408\n{copies}mov [rsp+32], rsi\n\
                xor esi, esi\ncall other\nmov rsi, [rsp+32]\nadd rsp, 408\nret\n"
        );
        assert_eq!(not_clear(&source), names, "{count}");
    }
}

/// A function that saves a register after a helper changed it gives back the value of the helper.
#[test]
fn copies_after_a_helper() {
    let copies = [
        ("rbx", "push rbx\nmov ebx, 1\npop rbx"),
        ("rbx", "mov [rsp+8], rbx\nmov ebx, 1\nmov rbx, [rsp+8]"),
        ("rbx", "mov rcx, rbx\nmov ebx, 1\nmov rbx, rcx"),
        ("rbx", "xchg rbx, rcx\nxchg rcx, rbx"),
        ("rbx", "xchg rcx, rbx\nxchg rbx, rcx"),
        ("rbp", "enter 0, 0\nleave"),
    ];
    for (register, copy) in copies {
        for (changed, names) in [(register, &["f"][..]), ("rdx", &[])] {
            let source = format!(
                "global f\nextern other\nf:\npush {register}\nmov {register}, rsp\nsub rsp, rax\n\
                    call .middle\nmov rsp, {register}\npop {register}\nret\n\
                    .middle:\ncall .helper\n{copy}\nret\n.helper:\nadd {changed}, 16\nret\n"
            );
            assert_eq!(not_clear(&source), names, "{changed}, {copy}");
        }
    }
}

/// Whether a register of vectors still has the value of the caller when the function saves it.
#[test]
fn saved_vectors() {
    let find = |source: &str| {
        let source = format!(
            "global f\nextern other\nf:\nsub rsp, 88\n{source}\ncall other\nadd rsp, 88\nret\n"
        );
        let (object, messages) = assemble("-f win64 --unwind", &source);
        assert_eq!(messages, "", "{source}");
        let last = tables(&object).pop().unwrap();
        let parts = last.split(", ").filter(|part| part.starts_with("xmm"));
        parts.map(str::to_string).collect::<Vec<_>>()
    };
    let end = "movaps [rsp+32], xmm0\nmovaps [rsp+48], xmm6";
    let source = format!("movaps [rsp+32], xmm6\nxorps xmm6, xmm6\nmovaps xmm6, [rsp+32]\n{end}");
    assert_eq!(find(&source), ["xmm6 at 48"]);
    let source = format!("movaps [rsp+32], xmm7\nmovaps xmm6, [rsp+32]\n{end}");
    assert_eq!(find(&source), [""; 0]);
    let source = format!("movaps [rsp+32], xmm7\nmovaps xmm7, [rsp+32]\n{end}");
    assert_eq!(find(&source), ["xmm6 at 48"]);
    assert_eq!(find("xorps xmm6, xmm6\nmovaps [rsp+48], xmm6"), [""; 0]);
    assert_eq!(
        find("xorps xmm7, xmm7\nmovaps [rsp+48], xmm6"),
        ["xmm6 at 48"]
    );
    assert_eq!(find("movaps [rsp+48], xmm5"), [""; 0]);
    assert_eq!(find("movaps [rsp+48], xmm15"), ["xmm15 at 48"]);
    assert_eq!(find("vzeroall\nmovaps [rsp+48], xmm6"), [""; 0]);
    assert_eq!(find("vzeroupper\nmovaps [rsp+48], xmm6"), ["xmm6 at 48"]);
    assert_eq!(find("fxrstor [rcx]\nmovaps [rsp+48], xmm6"), [""; 0]);
    let gather = "vpgatherdd xmm1, [rax+xmm2], xmm6\nmovaps [rsp+48], xmm6";
    assert_eq!(find(gather), [""; 0]);
}

/// Memory of an unknown size right after a saved register, and one byte into it.
#[test]
fn unknown_size_after_a_saved_register() {
    for (offset, names) in [(56, &[][..]), (55, &["f"])] {
        let source = format!(
            "global f\nextern other\nf:\npush rbx\nsub rsp, 48\nxor ebx, ebx\n\
                xsave [rsp+{offset}]\ncall other\nadd rsp, 48\npop rbx\nret\n"
        );
        assert_eq!(not_clear(&source), names, "{offset}");
    }
}

/// The return address is not where a table could find it.
#[test]
fn top_out_of_reach() {
    for format in ["win64", "elf64"] {
        let source = "global f\nextern other\nf:\npop rcx\ncall other\npush rcx\nret\n";
        assert_eq!(not_clear_in(format, source), ["f"], "{format}");
    }
    let source = "global f\nextern other\nf:\nsub rsp, 4\ncall other\nadd rsp, 4\nret\n";
    assert_eq!(not_clear(source), ["f"]);
    check_linux(
        &source["global f\nextern other\n".len()..],
        &["0, rsp+8", "4, rsp+12", "13, rsp+8", "14, end"],
    );
}

/// A register that calls do not change is the better frame on Linux.
#[test]
fn linux_best_frame_register() {
    let source = "f:\npush r12\nmov rsi, rsp\nmov r12, rsp\nand rsp, -32\ncall other\n\
        mov rsp, r12\npop r12\nret\n";
    let lines = [
        "0, rsp+8",
        "2, rsp+16, r12 at -16",
        "12, r12+16, r12 at -16",
        "20, rsp+16, r12 at -16",
        "22, rsp+8",
        "23, end",
    ];
    check_linux(source, &lines);
}

/// A saved register in the aligned part of the stack needs a register that knows where it is.
#[test]
fn linux_saved_after_an_alignment() {
    let source = |first: &str, last: &str| {
        format!(
            "global f\nextern other\nf:\npush rbp\nmov rbp, rsp\n{first}\nand rsp, -32\n\
                sub rsp, 32\nmov [rsp+8], rbx\nxor ebx, ebx\n{last}\ncall other\nint3\n"
        )
    };
    let find = |first, last| not_clear_in("elf64", &source(first, last));
    assert_eq!(find("nop", "nop"), [""; 0]);
    assert_eq!(find("nop", "sub rsp, rcx"), ["f"]);
    assert_eq!(find("push rbx", "sub rsp, rcx"), [""; 0]);
    assert_eq!(find("nop", "mov r13, rsp\nsub rsp, rcx"), [""; 0]);
}

/// The old top of the stack comes back from the memory.
#[test]
fn top_in_the_memory() {
    let source = |saved: &str| {
        format!(
            "global f\nextern other\nf:\npush rbp\nmov rbp, rsp\nand rsp, -32\nsub rsp, 64\n\
                mov [rsp+32], {saved}\nmov rsp, [rsp+32]\nxor ebp, ebp\ncall other\npop rbp\nret\n"
        )
    };
    assert_eq!(not_clear(&source("rbp")), [""; 0]);
    assert_eq!(not_clear(&source("rcx")), ["f"]);
    // The call changes the only register with the old top.
    let source = "global f\nextern other\nf:\npush rbx\nmov rax, rsp\nand rsp, -32\nsub rsp, 64\n\
        mov [rsp+32], rax\ncall other\nmov rsp, [rsp+32]\npop rbx\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// The debug information and the symbols are the same with the option.
#[test]
fn debug_information() {
    let source = "global f:function (f.end - f), table:data 4\nextern other\nsection .text\n\
        f:\npush rbx\ncall other\npop rbx\nret\n.end:\n\
        section .data\ntable:\ndd 1\nplain:\ndq 2, 3\n";
    for format in ["dwarf", "stabs"] {
        let options = format!("-f elf64 -g -F {format}");
        let (plain, _) = assemble(&options, source);
        let (object, messages) = assemble(&format!("{options} --unwind"), source);
        assert_eq!(messages, "");
        assert!(!elf_section(&object, ".eh_frame").is_empty());
        let names = match format {
            "dwarf" => [".debug_line", ".debug_info", ".debug_aranges"],
            _ => [".stab", ".stabstr", ".rela.stab"],
        };
        for name in names {
            assert!(!elf_section(&plain, name).is_empty(), "{name}");
            let size = |object| elf_section(object, name).len();
            assert_eq!(size(&object), size(&plain), "{name}");
        }
        for name in [".debug_line", ".debug_info", ".stabstr"] {
            assert_eq!(elf_section(&object, name), elf_section(&plain, name));
        }
        // The name, the type and the size of every symbol that is not a section.
        let symbols = |object| {
            let symbols = elf_section(object, ".symtab").chunks(24);
            let symbols = symbols.filter(|symbol| symbol[4] & 15 != 3);
            let symbols = symbols.map(|symbol| (symbol[..5].to_vec(), symbol[8..].to_vec()));
            symbols.collect::<Vec<_>>()
        };
        assert_eq!(symbols(&object), symbols(&plain), "{format}");
    }
    let source = "global f\nextern other\nsection .text\nf:\npush rbx\ncall other\npop rbx\nret\n\
        section .data\ntable:\ndd 1\n";
    let (plain, _) = assemble("-f win64 -g -F cv8", source);
    let (object, _) = assemble("-f win64 -g -F cv8 --unwind", source);
    assert!(!section(&object, ".pdata").is_empty());
    for name in [".debug$S", ".debug$T"] {
        assert!(!section(&plain, name).is_empty(), "{name}");
        assert_eq!(section(&object, name), section(&plain, name), "{name}");
    }
}

/// Alignment, bases of segments and unknown pragmas do the same with the option.
#[test]
fn same_directives() {
    let source =
        "global f\nsection .text\nf:\nret\nalign 64\nsection .data\ndd 1\nalign 128\ndd 2\n";
    let (plain, _) = assemble("-f elf64", source);
    let (object, _) = assemble("-f elf64 --unwind", source);
    let alignment = |object: &[u8], address: u64| {
        let header = |index| &object[number(object, 40, 8) + 64 * index..][..64];
        let headers = (1..number(object, 60, 2)).map(header);
        let mut found = headers.filter(|header| number(header, 48, 8) as u64 == address);
        found.next().is_some()
    };
    for address in [64, 128] {
        assert!(alignment(&plain, address), "{address}");
        assert!(alignment(&object, address), "{address}");
    }
    for format in ["win64", "elf64"] {
        for facility in ["win", "coff", "elf", "macho", format] {
            let source = format!("%pragma {facility} nothing\nsection .text\n");
            let options = format!("-f {format} -w+all");
            let (_, plain) = assemble(&options, &source);
            let (_, messages) = assemble(&format!("{options} --unwind"), &source);
            assert_eq!(messages, plain, "{format}, {facility}");
        }
    }
}

/// Only some interrupts end the code before a label.
#[test]
fn numbers_of_interrupts() {
    let source = |line: &str| {
        format!(
            "global f\nextern other\nf:\npush rbx\ntest ecx, ecx\njz .label\nsub rsp, 8\n{line}\n\
                .label:\ncall other\npop rbx\nret\n"
        )
    };
    for line in ["int3", "int 3", "int 0x29", "int3\nnop", "db 0xCC"] {
        assert_eq!(not_clear(&source(line)), [""; 0], "{line}");
    }
    let others = [
        "nop",
        "int 0x80",
        "int 4",
        "push 3",
        "push 0x29",
        "mov eax, 3",
        "db 0x90",
        // The prefix belongs to the call after it.
        "db 0xCC, 0xF3",
    ];
    for line in others {
        assert_eq!(not_clear(&source(line)), ["f"], "{line}");
    }
    assert_eq!(not_clear_in("elf64", &source("int other+3")), ["f"]);
    assert_eq!(not_clear_in("elf64", &source("int 3")), [""; 0]);
    // The `int3` is at the end of other code.
    let source = "global f\nextern other\nf:\npush rbx\ntest ecx, ecx\njz .next\nint3\n.next:\n\
        jz .label\nsub rsp, 8\nnop\n.label:\ncall other\npop rbx\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// Bytes in the source that have no effect, and others that begin like them.
#[test]
fn bytes_like_instructions_without_an_effect() {
    let source = |bytes: &str| {
        format!("global f\nextern other\nf:\npush rbx\n{bytes}\ncall other\npop rbx\nret\n")
    };
    let clear = [
        "db 0xF3, 0x90",
        "db 0xF3, 0x90, 0xF3, 0x90, 0x90",
        "db 0xF3, 0x0F, 0x1E, 0xFA",
        "db 0xF3\ndb 0x0F\ndb 0x1E\ndb 0xFA",
        "times 14 db 0x66\ndb 0x90",
        "db 0x66, 0x2E, 0x0F, 0x1F, 0",
    ];
    for bytes in clear {
        assert_eq!(not_clear(&source(bytes)), [""; 0], "{bytes}");
    }
    let others = [
        "db 0xF3, 0x0F, 0x1E",
        "db 0xF3, 0x0F, 0x1E, 0xFB",
        "db 0xF3, 0x0F, 0x58, 0xC1",
        "db 0xF3, 0x53",
        // An instruction has at most 15 bytes.
        "times 15 db 0x66\ndb 0x90",
        "times 14 db 0x66",
        "db 0x53",
    ];
    for bytes in others {
        assert_eq!(not_clear(&source(bytes)), ["f"], "{bytes}");
    }
}

/// Bytes in the source are instructions for a 64-bit processor only.
#[test]
fn bytes_in_other_modes() {
    for (bits, names) in [(64, &[][..]), (32, &["f"]), (16, &["f"])] {
        let source = format!(
            "global f\nextern other\nf:\npush rbx\n[bits {bits}]\ndb 0x90\n[bits 64]\n\
                call other\npop rbx\nret\n"
        );
        assert_eq!(not_clear(&source), names, "{bits}");
    }
}

/// The warning has the name of the global label.
#[test]
fn name_of_a_global_label() {
    let source = "global f\nextern other\none:\nf:\ntwo:\npop rcx\ncall other\npush rcx\nret\n";
    assert_eq!(not_clear(source), ["f"]);
}

/// A table with a global label has no code, also right before a function.
#[test]
fn global_table_before_a_function() {
    let source = "global f, g, table\nextern other\nf:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n\
        table:\ndd 5\ng:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    assert_eq!(not_clear(source), [""; 0]);
}

/// A jump goes back to a section that comes earlier.
#[test]
fn jump_to_an_earlier_section() {
    let source = |first: &str, last: &str| {
        format!(
            "global g\nextern other\nsection .text\nnop\ncold:\n{last}\ncall other\n\
                add rsp, 40\nret\nsection .text$b code\ng:\nsub rsp, 40\n{first}\njmp cold\n"
        )
    };
    assert_eq!(not_clear(&source("nop", "nop")), ["cold"]);
    let clean = source("add rsp, 40", "sub rsp, 40");
    let (object, messages) = assemble("-f win64 --unwind", &clean);
    assert_eq!(messages, "");
    let lines = [
        "1..5, first",
        "5..14, add 40, after 1",
        "0..4, first",
        "4..8, add 40, after 0",
    ];
    assert_eq!(tables(&object), lines);
}

/// A jump to a place without a label.
#[test]
fn jump_over_data() {
    let source = "f:\nsub rsp, 40\njmp short $+3\ndb 6\ncall other\nadd rsp, 40\nret\n";
    check(
        source,
        &[
            "0..4, first",
            "4..6, add 40, after 0",
            "7..16, add 40, after 0",
        ],
    );
}

/// What a helper may change, with the address of the frame in a register that calls change.
#[test]
fn changes_of_a_helper() {
    let find = |frame: &str, helper: &str| {
        let source = format!(
            "default rel\nglobal f\nextern other\nf:\npush rbx\nmov {frame}, rsp\nsub rsp, rax\ncall .helper\n\
                mov rsp, {frame}\npop rbx\nret\n.helper:\n{helper}\nret\n"
        );
        not_clear(&source).iter().any(|name| name == "f")
    };
    let changes = [
        "call other",
        "call rcx",
        "call [rcx]",
        "jmp rcx",
        "jmp [rcx]",
        "jmp other",
        "jz other",
        "call $+100",
        "xor r11d, r11d",
        "call .leaf\nret\n.leaf:\nxor r11d, r11d",
        "jmp .leaf\nret\n.leaf:\nxor r11d, r11d",
        "lea rcx, [.leaf]\ncall rcx\nret\n.leaf:\nxor r11d, r11d",
        "lea rcx, [.leaf]\njmp rcx\nret\n.leaf:\nxor r11d, r11d",
    ];
    for helper in changes {
        assert!(find("r11", helper), "{helper}");
    }
    let others = [
        "nop",
        "xor r10d, r10d",
        "call .leaf\nret\n.leaf:\nxor r10d, r10d",
        "lea rcx, [.leaf]\ncall rcx\nret\n.leaf:\nxor r10d, r10d",
        "lea rcx, [.leaf]\njmp rcx\nret\n.leaf:\nxor r10d, r10d",
    ];
    for helper in others {
        assert!(!find("r11", helper), "{helper}");
    }
    assert!(!find("rbx", "call other"));
    assert!(find("rbx", "db 6"));
    assert!(find("r11", "db 6"));

    // Every way to change a register, then the same with another one.
    let ways = [
        "push rax\npop REG",
        "xchg REG, rax",
        "xchg rax, REG",
        "mov REG, rax",
        "lea REG, [rsp+8]",
        "lea REG, [.leaf]",
        "mov REG, [rsp+8]",
        "add REG, 8",
        "and REG, -8",
        "inc REG",
        "xadd [rsp-8], REG",
        "mov REG, 1",
    ];
    for way in ways {
        let helper = |register| format!("{way}\nret\n.leaf:").replace("REG", register);
        assert!(find("r11", &helper("r11")), "{way}");
        assert!(!find("r11", &helper("r10")), "{way}");
    }
    assert!(find("rcx", "loop $+2"));
    assert!(!find("rcx", "jrcxz $+2"));

    // The address of a helper with something else in it.
    let addresses = [
        ("[.leaf]", false),
        ("[rcx+.leaf]", true),
        ("[rcx*2+.leaf]", true),
        ("[abs .leaf wrt ..imagebase]", true),
        ("[spot+.leaf-f]", true),
    ];
    for (address, changes) in addresses {
        let helper = format!(
            "lea rcx, {address}\ncall rcx\nret\n.leaf:\nxor r10d, r10d\nret\n\
                [section .data]\nspot: times 200 db 0\n__?SECT?__"
        );
        assert_eq!(find("r11", &helper), changes, "{address}");
    }
}

/// A call of the next instruction only puts its address on the stack.
#[test]
fn call_of_the_next_instruction() {
    let source = "f:\nsub rsp, 32\ncall $+5\npop rax\ncall other\nadd rsp, 32\nret\ng:\nret\n";
    let lines = [
        "0..4, first",
        "4..9, add 32, after 0",
        "9..10, add 40, after 0",
        "10..19, add 32, after 0",
    ];
    check(source, &lines);
}

/// A call of one of two helpers changes what any of them changes.
#[test]
fn call_of_two_helpers() {
    let (one, two) = ("xor r11d, r11d", "nop");
    for (first, last, names) in [(one, two, &["f"][..]), (two, one, &["f"]), (two, two, &[])] {
        let source = format!(
            "default rel\nglobal f\nextern other\nf:\npush rbx\nmov r11, rsp\nsub rsp, rax\n\
                lea rax, [.first]\ntest ecx, ecx\njz .call\nlea rax, [.last]\n.call:\ncall rax\n\
                mov rsp, r11\npop rbx\nret\n.first:\n{first}\nret\n.last:\n{last}\nret\n"
        );
        assert_eq!(not_clear(&source), names, "{first}, {last}");
    }
}

/// Only a last jump into the middle of another function makes one chain.
#[test]
fn jumps_between_functions() {
    let find = |jump: &str| {
        let source = format!(
            "global f, g, h\nextern other\nf:\nsub rsp, 40\ncall other\nadd rsp, 40\n{jump}\nret\n\
                g:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n\
                h:\nmov eax, ecx\n.middle:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n"
        );
        let (object, messages) = assemble("-f win64 --unwind", &source);
        assert_eq!(messages, "", "{jump}");
        let first = |line: &String| line.ends_with("first");
        tables(&object).iter().filter(|line| first(line)).count()
    };
    assert_eq!(find("nop"), 3);
    assert_eq!(find("jmp h.middle"), 2);
    assert_eq!(find("jz h.middle"), 3);
    assert_eq!(find("jmp h"), 3);
    assert_eq!(find("jmp g"), 3);
    // The function between them has no part in it.
    let source = "global f, g, h\nextern other\nf:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n\
        g:\njmp h.middle\nh:\nmov eax, ecx\n.middle:\nsub rsp, 40\ncall other\nadd rsp, 40\nret\n";
    let (object, _) = assemble("-f win64 --unwind", source);
    let lines = tables(&object);
    let first = lines.iter().filter(|line| line.ends_with("first"));
    assert_eq!(first.count(), 2, "{lines:?}");
}

/// Nothing calls `_start` on Linux.
#[test]
fn linux_start_of_a_program() {
    let find = |labels: &str| {
        let source = format!(
            "global f, g, _start\nextern other\nf:\ncall other\nret\n{labels}\ncall other\nud2\n\
                g:\ncall other\nret\n"
        );
        let (object, _) = assemble("-f elf64 --unwind", &source);
        let data = elf_section(&object, ".eh_frame");
        data.windows(2).filter(|codes| *codes == [7, 16]).count()
    };
    assert_eq!(find("_start:"), 1);
    assert_eq!(find("one:\n_start:"), 1);
    assert_eq!(find("_start:\none:"), 1);
    assert_eq!(find("_start equ 5\none:"), 0);
    assert_eq!(find("one:\nnop\n_start.not:"), 0);
}

/// Code after a jump through a register starts with what the function saved before it.
#[test]
fn parts_after_jumps_through_registers() {
    // A helper that ends the program has its own table and its own `rbx`.
    check(
        "f:\npush rbx\nlea rbx, [rsp+16]\ncall .helper\nlea rsp, [rbx-16]\npop rbx\nret\n\
            .helper:\npush rcx\nmov rbx, rsp\nud2\n",
        &[
            "0..1, first",
            "1..16, pop rbx, after 0",
            "17..18, first",
            "18..23, add 8, after 17",
        ],
    );
    // One function jumps into the middle of the other.
    check(
        "f:\npush r13\njmp rax\n.one:\nsub rsp, 32\njmp g.part\n.two:\nadd rsp, 32\npop r13\nret\n\
            g:\npush r13\nsub rsp, 32\n.part:\nadd rsp, 32\npop r13\nret\n",
        &[
            "0..2, first",
            "2..8, pop r13, after 0",
            "8..14, add 32, pop r13, after 0",
            "14..16, pop r13, after 0",
            "17..19, after 0",
            "19..23, pop r13, after 0",
            "23..27, add 32, pop r13, after 0",
            "27..29, pop r13, after 0",
        ],
    );
    // Each function has its own registers.
    check(
        "f:\npush rdi\njmp rax\n.one:\npop rdi\nret\n\
            g:\nxor eax, eax\nret\n.one:\npush rsi\nxor esi, esi\npop rsi\nret\n",
        &[
            "0..1, first",
            "1..4, pop rdi, after 0",
            "5..9, first",
            "9..12, pop rsi, after 5",
        ],
    );
}

/// A call after a label still gives the function a table.
#[test]
fn call_after_a_label() {
    check(
        "f:\nmov eax, 1\n.one:\ncall other\nret\ng:\nmov eax, 1\n.one:\nret\n",
        &["0..11, first"],
    );
}

/// A jump to a function without a table leaves the one before it alone.
#[test]
fn jump_to_a_function_without_a_table() {
    check(
        "f:\npush rbx\npop rbx\nret\ng:\nxor eax, eax\nret\n\
            global h\nh:\nsub rsp, 40\ncall other\nadd rsp, 40\njmp g\n",
        &[
            "0..1, first",
            "1..2, pop rbx, after 0",
            "6..10, first",
            "10..19, add 40, after 6",
        ],
    );
}

/// The code after an address in a register may be more of the function than what a call returns to.
#[test]
fn part_with_the_stack_of_the_caller() {
    let source = "default rel\nglobal f\nsection .text\n\
        f:\ncall rax\nmov dword [table], 2\n.after:\nadd rsp, 8\nret\ntable:\n";
    let (object, messages) = assemble("-f win64 --unwind", source);
    assert!(messages.contains("a part of `f'"), "{messages}");
    assert_eq!(tables(&object), ["0..16, first"]);
}

/// A second place in a loop leaves the first one as it is.
#[test]
fn linux_saved_again_in_a_loop() {
    let source = "f:\nsub rsp, 40\nmov [rsp+32], rbx\n.loop:\npush rbx\ncpuid\npop rbx\ndec esi\n\
        jnz .loop\nmov rbx, rdi\ncall other\nmov rbx, [rsp+32]\nadd rsp, 40\nret\n";
    let lines = [
        "0, rsp+8",
        "4, rsp+48",
        "9, rsp+48, rbx at -16",
        "10, rsp+56, rbx at -16",
        "13, rsp+48, rbx at -16",
        "30, rsp+48",
        "34, rsp+8",
        "35, end",
    ];
    check_linux(source, &lines);
}

/// The register is back on one way only, and its place may have another value there.
#[test]
fn linux_place_free_on_one_way() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\nmov [rsp], ecx\ntest ecx, ecx\njz .change\n\
        mov rbx, rdi\nmov rbx, [rsp+16]\nxor eax, eax\nmov qword [rsp+rax*8+16], 0x5A5A5A5A\n\
        jmp .both\n.change:\nadd rsp, 24\nsub rsp, 24\nxor ebx, ebx\n.both:\ncall other\n\
        cmp dword [rsp], 0\njnz .end\nmov rbx, [rsp+16]\n.end:\nadd rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages}");
    assert!(rows.contains(&"47, end".to_string()), "{rows:?}");
}

/// One way gives the register back and uses its place for something else. The other way still
/// needs the place.
#[test]
fn linux_register_back_on_one_way_only() {
    let source = "f:\nsub rsp, 24\nmov [rsp+16], rbx\nmov [rsp], ecx\nmov rbx, rdi\ntest ecx, ecx\n\
        jz .c\nmov rbx, [rsp+16]\nxor eax, eax\nmov qword [rsp+rax*8+16], 0x5A5A5A5A\n.c:\n\
        call other\ncmp dword [rsp], 0\njnz .end\nmov rbx, [rsp+16]\n.end:\nadd rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages} {rows:?}");
    assert!(rows.contains(&"35, end".to_string()), "{rows:?}");
}

/// Nothing writes to the place before both ways read it.
#[test]
fn linux_register_back_on_one_way_before_the_end() {
    let source = "f:\nsub rsp, 24\nmov [rsp+16], rbx\nmov rbx, rdi\ntest ecx, ecx\njz .c\n\
        mov rbx, [rsp+16]\n.c:\ncall other\nmov rbx, [rsp+16]\nadd rsp, 24\nret\n";
    let lines = [
        "0, rsp+8",
        "4, rsp+32",
        "9, rsp+32, rbx at -16",
        "31, rsp+32",
        "35, rsp+8",
        "36, end",
    ];
    check_linux(source, &lines);
}

/// The first place has something else after the register went to the second one.
#[test]
fn linux_load_from_a_place_out_of_date() {
    let source = "f:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\ncall other\nmov rbx, [rsp+32]\n\
        mov [rsp+8], rbx\nmov rbx, rsi\nxor eax, eax\nmov qword [rsp+rax*8+32], 0\ncall other\n\
        mov rbx, [rsp+32]\ncall other\nmov rbx, [rsp+8]\nadd rsp, 40\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "", "{rows:?}");
    let lines = [
        "0, rsp+8",
        "4, rsp+48",
        "9, rsp+48, rbx at -16",
        "22, rsp+48",
        "27, rsp+48, rbx at -40",
        "61, rsp+48",
        "65, rsp+8",
        "66, end",
    ];
    assert_eq!(rows, lines);
}

/// The register may have a value from `helper` when it goes to the second place.
#[test]
fn linux_saved_again_after_a_call_that_may_change_the_register() {
    let source = "f:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\ncall other\nmov rbx, [rsp+32]\n\
        call helper\nmov [rsp+8], rbx\nmov rbx, rsi\nxor eax, eax\n\
        mov qword [rsp+rax*8+32], 0\ncall other\nmov rbx, [rsp+8]\nadd rsp, 40\nret\n\
        helper:\ntest esi, esi\njz .end\nxor ebx, ebx\n.end:\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages} {rows:?}");
}

/// Neither instruction changes the register, so its place is still in use.
#[test]
fn linux_register_moved_to_itself() {
    for same in ["xchg rbx, rbx", "mov rbx, rbx"] {
        let source = format!(
            "f:\npush rbx\ntest ecx, ecx\njz .c\n{same}\njmp .d\n.c:\nmov rbx, rdi\n.d:\n\
            call other\npop rbx\nret\n"
        );
        let lines = ["0, rsp+8", "1, rsp+16, rbx at -16", "19, rsp+8", "20, end"];
        check_linux(&source, &lines);
    }
}

/// The register is back from somewhere else, and the function still reads its place at the end.
#[test]
fn linux_register_back_without_its_place() {
    for back in ["xchg rbx, rdx\nxchg rbx, rdx", "push rbx\npop rbx"] {
        let source = format!(
            "f:\npush rbx\ntest ecx, ecx\njz .c\n{back}\njmp .d\n.c:\nmov rbx, rdi\n.d:\n\
            call other\npop rbx\nret\n"
        );
        let (rows, messages) = linux(&source);
        assert_eq!(messages, "", "{back} {rows:?}");
    }
}

/// One way gives up the place while the register is back from another one. The other way still
/// needs it.
#[test]
fn linux_place_given_up_after_the_register_is_back_from_another_one() {
    let source = "f:\nmov [rsp-8], rbx\nsub rsp, 24\nmov [rsp], ecx\ntest ecx, ecx\njz .change\n\
        mov r11, rbx\nmov rbx, rdi\nmov rbx, r11\nxor eax, eax\n\
        mov qword [rsp+rax*8+16], 0x5A5A5A5A\njmp .both\n.change:\nadd rsp, 24\nsub rsp, 24\n\
        xor ebx, ebx\n.both:\ncall other\ncmp dword [rsp], 0\njnz .end\nmov rbx, [rsp+16]\n\
        add rsp, 24\nret\n.end:\nadd rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages} {rows:?}");
    let lines = [
        "0, rsp+8",
        "9, rsp+32",
        "19, rsp+32, rbx at -16",
        "25, rsp+32",
        "38, rsp+32, rbx at -16",
        "42, rsp+8, rbx at -16",
        "46, rsp+32, rbx at -16",
        "48, end",
        "59, rsp+32, rbx at -16",
        "64, rsp+32",
        "68, rsp+8",
        "69, end",
    ];
    assert_eq!(rows, lines);
}

/// The function reads the first place and uses the second one for something else.
#[test]
fn linux_second_place_given_up_after_a_load_from_the_first_one() {
    let source = "f:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\ncall other\nmov rbx, [rsp+32]\n\
        mov [rsp+8], rbx\nmov rbx, rsi\ncall other\nmov rbx, [rsp+32]\nxor eax, eax\n\
        mov qword [rsp+rax*8+8], 0\ncall other\nadd rsp, 40\nret\n";
    let lines = [
        "0, rsp+8",
        "4, rsp+48",
        "9, rsp+48, rbx at -16",
        "40, rsp+48",
        "60, rsp+8",
        "61, end",
    ];
    check_linux(source, &lines);
}

/// The same with the address of the stack in `rbp`. The call may write to the first place, so the
/// value from it is not clear, and after the write the one in the second place is not either.
#[test]
fn linux_second_place_given_up_in_a_function_with_a_frame() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 48\nmov [rbp-8], rbx\nmov rbx, rdi\n\
        call other\nmov rbx, [rbp-8]\nmov [rbp-24], rbx\nmov rbx, rsi\ncall other\n\
        mov rbx, [rbp-8]\nxor eax, eax\nmov qword [rbp+rax*8-24], 0\ncall other\nleave\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "8, rsp+64, rbp at -16",
        "12, rsp+64, rbx at -24, rbp at -16",
        "40, rsp+64, rbp at -16",
        "57, rsp+8",
        "58, end",
    ];
    assert_eq!(rows, lines);
}

/// Both ways read the place at the end, so it is still right where they meet.
#[test]
fn linux_register_back_early_and_again_at_the_end() {
    let source = "f:\npush rbx\nsub rsp, 16\nmov rbx, rdi\ntest edi, edi\njz .error\ncall other\n\
        mov rbx, [rsp+16]\njmp .end\n.error:\ncall other\n.end:\ncall other\nadd rsp, 16\n\
        pop rbx\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbx at -16",
        "5, rsp+32, rbx at -16",
        "38, rsp+16, rbx at -16",
        "39, rsp+8",
        "40, end",
    ];
    check_linux(source, &lines);
}

/// The register has the result of `helper` during the last call.
#[test]
fn linux_result_of_a_local_function_in_a_saved_register() {
    let source = "helper:\nmov rbx, rdi\nret\nf:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\n\
        call other\nmov rbx, [rsp+32]\ncall helper\nmov [rsp+8], rbx\nmov rbx, rsi\ncall other\n\
        mov rbx, [rsp+8]\ncall other\nmov rbx, [rsp+32]\nadd rsp, 40\nret\n";
    let lines = [
        "0, rsp+8",
        "4, end",
        "4, rsp+8",
        "8, rsp+48",
        "13, rsp+48, rbx at -16",
        "59, rsp+48",
        "63, rsp+8",
        "64, end",
    ];
    check_linux(source, &lines);
}

/// The value comes back from its place through another register on one way only.
#[test]
fn linux_register_back_through_another_one_on_one_way() {
    let source = "f:\nsub rsp, 24\nmov [rsp+16], rbx\nmov [rsp], ecx\ntest ecx, ecx\njz .change\n\
        mov rbx, rdi\nmov rax, [rsp+16]\nmov rbx, rax\nxor eax, eax\n\
        mov qword [rsp+rax*8+16], 0x5A5A5A5A\njmp .both\n.change:\nmov rbx, rdi\n.both:\n\
        call other\ncmp dword [rsp], 0\njnz .end\nmov rbx, [rsp+16]\nadd rsp, 24\nret\n.end:\n\
        add rsp, 24\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages} {rows:?}");
    let lines = [
        "0, rsp+8",
        "4, rsp+32",
        "9, rsp+32, rbx at -16",
        "27, rsp+32",
        "40, rsp+32, rbx at -16",
        "43, end",
        "54, rsp+32, rbx at -16",
        "59, rsp+32",
        "63, rsp+8",
        "64, end",
    ];
    assert_eq!(rows, lines);
}

/// The function gives up the place, and `helper` keeps the register in another one.
#[test]
fn linux_place_given_up_around_a_local_call() {
    let helper = "helper:\nmovq xmm1, rbx\nmov rbx, rdi\nmovq rbx, xmm1\nret\n";
    // `other` may write to the place before `helper` may change the register.
    let source = format!(
        "{helper}f:\nsub rsp, 40\nmov [rsp+32], rbx\nmov rbx, rdi\ncall other\n\
            mov rbx, [rsp+32]\nlea rdi, [rsp+32]\ncall other\ncall helper\ncall other\n\
            add rsp, 40\nret\n"
    );
    let (rows, messages) = linux(&source);
    assert!(messages.contains("a part of `f'"), "{messages} {rows:?}");
    let lines = [
        "0, rsp+8",
        "14, end",
        "14, rsp+8",
        "18, rsp+48",
        "26, rsp+48, rbx at -16",
        "36, rsp+48",
        "46, end",
    ];
    assert_eq!(rows, lines);
    // Here `helper` comes first.
    let source = format!(
        "{helper}f:\nsub rsp, 24\ncall helper\nmov [rsp+16], rbx\nmov rbx, rdi\ncall other\n\
            mov rbx, [rsp+16]\nxor eax, eax\nmov qword [rsp+rax*8+16], 0\ncall other\n\
            add rsp, 24\nret\n"
    );
    let lines = [
        "0, rsp+8",
        "14, end",
        "14, rsp+8",
        "18, rsp+32",
        "28, rsp+32, rbx at -16",
        "41, rsp+32",
        "61, rsp+8",
        "62, end",
    ];
    check_linux(&source, &lines);
}

/// These instructions write to memory too, and their address may be the one of the place.
#[test]
fn linux_place_given_up_by_other_writes() {
    let writes = [
        "rep stosb",
        "movsq",
        "mov [rdi], rax",
        "mov [rdi+rax*8], al",
        "movups [rdi+rax], xmm0",
        "add [rdi], eax",
        "xchg eax, [rdi]",
        "maskmovdqu xmm0, xmm1",
        "pop qword [rdi]\nsub rsp, 8",
        "syscall",
        "call other",
    ];
    let source = |write: &str| {
        format!(
            "f:\nsub rsp, 24\nmov [rsp+16], rbx\nmov rbx, rsi\nmov rbx, [rsp+16]\n\
                lea rdi, [rsp+rcx*8+16]\n{write}\nmov r8, rbx\ncpuid\nmov rbx, r8\nadd rsp, 24\nret\n"
        )
    };
    for write in writes {
        let (rows, messages) = linux(&source(write));
        assert!(messages.contains("a part of `f'"), "{write} {rows:?}");
    }
    // These only read, or write somewhere else.
    for write in [
        "cmp [rdi], eax",
        "mov eax, [rdi]",
        "mov [rel f], eax",
        "lodsb",
    ] {
        let (rows, messages) = linux(&source(write));
        assert_eq!(messages, "", "{write} {rows:?}");
    }
}

/// A function may load its own variables into a saved register, and more than once.
#[test]
fn linux_variables_in_a_saved_register() {
    let plain = "f:\npush rbx\nsub rsp, 32\nmov [rsp+8], rdi\nmov [rsp+16], rsi\nmov rbx, [rsp+8]\n\
        mov [rbx], eax\nmov rbx, [rsp+16]\nxor eax, eax\nmov [rsp+rax*8], rdx\ncall other\n\
        add rsp, 32\npop rbx\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbx at -16",
        "5, rsp+48, rbx at -16",
        "42, rsp+16, rbx at -16",
        "43, rsp+8",
        "44, end",
    ];
    check_linux(plain, &lines);
    let start = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "5, rsp+24, rbx at -24, rbp at -16",
        "9, rsp+48, rbx at -24, rbp at -16",
    ];
    let with_frame = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 24\nmov [rbp-24], rdi\n\
        mov [rbp-32], rsi\nmov rbx, [rbp-24]\ncall other\nmov rbx, [rbp-32]\ncall other\n\
        add rsp, 24\npop rbx\npop rbp\nret\n";
    let end = [
        "39, rsp+24, rbx at -24, rbp at -16",
        "40, rsp+16, rbp at -16",
        "41, rsp+8",
        "42, end",
    ];
    check_linux(with_frame, &[&start[..], &end[..]].concat());
    let in_a_loop = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 24\nmov [rbp-24], rdi\n.loop:\n\
        mov rbx, [rbp-24]\nmov rdi, [rbx]\ncall other\ndec qword [rbx]\njnz .loop\nadd rsp, 24\n\
        pop rbx\npop rbp\nret\n";
    let end = [
        "34, rsp+24, rbx at -24, rbp at -16",
        "35, rsp+16, rbp at -16",
        "36, rsp+8",
        "37, end",
    ];
    check_linux(in_a_loop, &[&start[..], &end[..]].concat());
}

/// One load of a variable does not make the place of the register any worse.
#[test]
fn linux_variable_before_the_register_is_back() {
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 72\nmov [rbp-40], rbx\nmov rbx, [rbp-24]\n\
        mov rbx, [rbp-40]\nxor eax, eax\nmov [rbp-16+rax*8], rdi\nmov rbx, rdi\nnop\n\
        mov rbx, [rbp-40]\nleave\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "8, rsp+88, rbp at -16",
        "12, rsp+88, rbx at -56, rbp at -16",
        "35, rsp+88, rbp at -16",
        "36, rsp+8",
        "37, end",
    ];
    check_linux(source, &lines);
}

/// The caller of a function with such a loop has whole tables too.
#[test]
fn linux_caller_of_a_function_with_variables_in_a_saved_register() {
    let source = "f:\npush rbx\nsub rsp, 16\nmov rbx, rdi\nmov rbx, [rsp+16]\nxor eax, eax\n\
        mov [rsp+rax*8], rdi\ncall g\nnop\nadd rsp, 24\nret\ng:\npush rbp\nmov rbp, rsp\npush rbx\n\
        sub rsp, 24\nmov [rbp-24], rdi\n.loop:\nmov rbx, [rbp-24]\nmov rdi, [rbx]\ncall other\n\
        dec qword [rbx]\njnz .loop\nadd rsp, 24\npop rbx\npop rbp\nret\n";
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbx at -16",
        "5, rsp+32, rbx at -16",
        "13, rsp+32",
        "29, rsp+8",
        "30, end",
        "30, rsp+8",
        "31, rsp+16, rbp at -16",
        "35, rsp+24, rbx at -24, rbp at -16",
        "39, rsp+48, rbx at -24, rbp at -16",
        "64, rsp+24, rbx at -24, rbp at -16",
        "65, rsp+16, rbp at -16",
        "66, rsp+8",
        "67, end",
    ];
    check_linux(source, &lines);
}

/// The top of the stack went above the place, and the register is where it was all the time.
#[test]
fn linux_old_place_of_a_register_in_place() {
    let source = "f:\nsub rsp, 72\nmov [rsp+48], rbx\nxor eax, eax\nmov [rsp+48+rax*8], rdi\n\
        add rsp, 72\nsub rsp, 72\nnop\nmov [rsp+48], rbx\nmov rbx, rdi\nmov rbx, [rsp+48]\n\
        add rsp, 72\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(rows.contains(&"24, rsp+80".to_string()), "{rows:?}");
    // The value at -32 is from `.set`.
    let source = "f:\nsub rsp, 72\nmov [rsp+32], rbx\ncall .set\nmov [rsp+48], rbx\n.l1:\n\
        mov rbx, [rsp+32]\nmov [rsp+32], rbx\nmov [rsp+64], rbx\ndec dword [rsp+16]\njnz .l1\n\
        add rsp, 72\nret\n.set:\nmov rbx, rdi\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(
        !rows.iter().any(|row| row.contains("rbx at -32")),
        "{rows:?}"
    );
}

/// The first place of the register is too far from the frame, and the second one may have something
/// else by now.
#[test]
fn second_place_while_the_first_is_out_of_reach() {
    let head = "default rel\nglobal f\nextern other\nsection .text\nf:\npush rbp\nmov rbp, rsp\n\
        sub rsp, 288\nmov [rbp-264], rbx\n";
    let index = "mov [rbp-16], rbx\nsub rsp, rax\nmov rbx, rcx\ncall other\nmov rbx, [rbp-264]\n\
        xor eax, eax\nmov [rbp+rax*8-16], rcx\ncall other\nmov rbx, rcx\ncall other\n\
        mov rbx, [rbp-264]\nleave\nret\n";
    let local = "sub rsp, rax\ncall .set\nmov [rbp-16], rbx\nmov rbx, rcx\ncall other\n\
        mov rbx, [rbp-264]\nleave\nret\n.set:\nmov rbx, rcx\nret\n";
    for (body, last) in [(index, 25), (local, 21)] {
        let (object, messages) = assemble("-f win64 --unwind", &format!("{head}{body}"));
        assert!(messages.contains("a part of `f'"), "{messages}");
        let last = format!("18..{last}, add 24, pop rbx, add 256, pop rbp, after 0");
        let lines = [
            "0..1, first",
            "1..11, pop rbp, after 0",
            "11..18, add 288, pop rbp, after 0",
            last.as_str(),
        ];
        assert_eq!(tables(&object), lines);
    }
}

/// A call that may change the register of the frame does not hide that another one is back.
#[test]
fn linux_register_back_through_a_frame_after_a_call() {
    let start = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 40\nmov rbx, rdi\ncall .part\n\
        mov rbx, [rbp-8]\n";
    let part = ".part:\ntest esi, esi\njz .a\nmov [rsp-16], rbp\nmov rbp, rdi\n.a:\ntest esi, esi\n\
        jz .b\nmov rbp, [rsp-16]\n.b:\nret\n";
    let index = "xor eax, eax\nmov [rbp-8+rax*8], rdx\nnop\ncall other\nleave\nret\n";
    let pointer = "lea rdi, [rsp+40]\ncall other\nnop\ncall other\nleave\nret\n";
    for (write, end) in [(index, "35, end"), (pointer, "38, end")] {
        let (rows, messages) = linux(&format!("{start}{write}{part}"));
        assert!(messages.contains("a part of `f'"), "{messages}");
        assert!(rows.contains(&end.to_string()), "{end}, {rows:?}");
    }
    // This one leaves the register of the frame alone.
    let lines = [
        "0, rsp+8",
        "1, rsp+16, rbp at -16",
        "5, rsp+24, rbx at -24, rbp at -16",
        "9, rsp+64, rbx at -24, rbp at -16",
        "21, rsp+64, rbp at -16",
        "35, rsp+8",
        "36, end",
        "36, rsp+8",
        "37, end",
    ];
    check_linux(&format!("{start}{index}.part:\nret\n"), &lines);
}

/// These only read the memory.
#[test]
fn linux_reads_through_an_unknown_address() {
    for read in [
        "fild qword [rax]",
        "fadd dword [rax]",
        "ficom dword [rax]",
        "fxrstor [rax]",
        "verr word [rax]",
    ] {
        let source = format!(
            "f:\npush rbp\nmov rbp, rsp\nsub rsp, 72\nmov rax, [rdx]\nmov [rbp-40], rbx\npush rbx\n\
                pop rbx\n{read}\nmov rbx, rdi\nnop\nmov rbx, [rbp-40]\nleave\nret\n"
        );
        let (rows, messages) = linux(&source);
        assert_eq!(messages, "", "{read}, {rows:?}");
    }
}

/// With two or three operands `mul` writes to the first one.
#[test]
fn product_in_a_register() {
    for product in [
        "mul r8, rcx",
        "imul r8, rcx",
        "mul r8, rcx, 5",
        "imul r8, rcx, 5",
    ] {
        let source = format!(
            "f:\nsub rsp, 24\nmov r8, rbx\n{product}\nmov [rsp+8], r8\nmov [rsp+16], rbx\n\
                mov rbx, rdi\ncall other\nmov rbx, [rsp+16]\nadd rsp, 24\nret\n"
        );
        let lines = [
            "0, rsp+8",
            "4, rsp+32",
            "21, rsp+32, rbx at -16",
            "34, rsp+32",
            "38, rsp+8",
            "39, end",
        ];
        check_linux(&source, &lines);
        let lines = [
            "0..4, first",
            "4..21, add 24, after 0",
            "21..38, add 16, pop rbx, after 0",
        ];
        check(&source, &lines);
    }
}

/// A register that is back for a while, has a copy for a while, or gets a result from a function of
/// this file keeps its place on the stack until the end.
#[test]
fn linux_place_of_a_register_until_the_end() {
    let start = ["0, rsp+8", "1, rsp+16, rbp at -16"];
    // A copy around one call, then a write through an index.
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\nsub rsp, 40\npush rbx\nsub rsp, 8\ncall other\n\
        add rsp, 8\npop rbx\nand eax, 3\nmov [rbp-40+rax*8], rcx\nmov rbx, rax\ncall other\n\
        mov rax, rbx\nadd rsp, 40\npop rbx\npop rbp\nret\n";
    let lines = [
        "5, rsp+24, rbx at -24, rbp at -16",
        "9, rsp+64, rbx at -24, rbp at -16",
        "10, rsp+72, rbx at -24, rbp at -16",
        "14, rsp+80, rbx at -24, rbp at -16",
        "23, rsp+72, rbx at -24, rbp at -16",
        "24, rsp+64, rbx at -24, rbp at -16",
        "47, rsp+24, rbx at -24, rbp at -16",
        "48, rsp+16, rbp at -16",
        "49, rsp+8",
        "50, end",
    ];
    check_linux(source, &[&start[..], &lines[..]].concat());

    // The result of a function of this file, with a copy around another call.
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\npush r12\nmov r12d, 10\n.loop:\ncall .next\n\
        push rbx\nsub rsp, 8\nmov rdi, rbx\ncall other\nadd rsp, 8\npop rbx\nmov [rbx], rax\n\
        dec r12d\njnz .loop\npop r12\npop rbx\npop rbp\nret\n.next:\nmov rbx, [rsi]\nadd rsi, 8\nret\n";
    let lines = [
        "5, rsp+24, rbx at -24, rbp at -16",
        "7, rsp+32, rbx at -24, rbp at -16, r12 at -32",
        "19, rsp+40, rbx at -24, rbp at -16, r12 at -32",
        "23, rsp+48, rbx at -24, rbp at -16, r12 at -32",
        "35, rsp+40, rbx at -24, rbp at -16, r12 at -32",
        "36, rsp+32, rbx at -24, rbp at -16, r12 at -32",
        "46, rsp+24, rbx at -24, rbp at -16",
        "47, rsp+16, rbp at -16",
        "48, rsp+8",
        "49, end",
        "49, rsp+8",
        "57, end",
    ];
    check_linux(source, &[&start[..], &lines[..]].concat());

    // The register is back on one way only.
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\nmov [rbp-8], rbx\nmov rbx, rdi\ncall other\n\
        mov rbx, [rbp-8]\ntest eax, eax\njz .a\ncall other\njmp .b\n.a:\nmov rbx, rsi\ncall other\n\
        .b:\ncall other\nmov rbx, [rbp-8]\nleave\nret\n";
    let lines = [
        "8, rsp+48, rbp at -16",
        "12, rsp+48, rbx at -24, rbp at -16",
        "52, rsp+48, rbp at -16",
        "53, rsp+8",
        "54, end",
    ];
    check_linux(source, &[&start[..], &lines[..]].concat());

    // Another function of this file changes the register after it was back.
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\nmov [rbp-8], rbx\ncall .one\nmov rbx, [rbp-8]\n\
        call .two\nmov rbx, [rbp-8]\nleave\nret\n.one:\nmov rbx, [rbx+8]\nmov [rbx], rax\nret\n\
        .two:\nmov rbx, [rbx+16]\nmov [rbx], rax\nret\n";
    let lines = [
        "8, rsp+48, rbp at -16",
        "12, rsp+48, rbx at -24, rbp at -16",
        "30, rsp+48, rbp at -16",
        "31, rsp+8",
        "32, end",
        "32, rsp+8",
        "40, end",
        "40, rsp+8",
        "48, end",
    ];
    check_linux(source, &[&start[..], &lines[..]].concat());

    // A copy in a loop, the first time with the value of the caller.
    let source = "f:\npush rbp\nmov rbp, rsp\npush rbx\npush r12\nsub rsp, 16\nmov r12, rdi\n.loop:\n\
        push rbx\nsub rsp, 8\ncall other\nadd rsp, 8\npop rbx\ncall other\nmov rbx, rax\ndec r12\n\
        jnz .loop\nmov rdi, rbx\ncall other\nadd rsp, 16\npop r12\npop rbx\npop rbp\nret\n";
    let lines = [
        "5, rsp+24, rbx at -24, rbp at -16",
        "7, rsp+32, rbx at -24, rbp at -16, r12 at -32",
        "11, rsp+48, rbx at -24, rbp at -16, r12 at -32",
        "15, rsp+56, rbx at -24, rbp at -16, r12 at -32",
        "19, rsp+64, rbx at -24, rbp at -16, r12 at -32",
        "28, rsp+56, rbx at -24, rbp at -16, r12 at -32",
        "29, rsp+48, rbx at -24, rbp at -16, r12 at -32",
        "54, rsp+32, rbx at -24, rbp at -16, r12 at -32",
        "56, rsp+24, rbx at -24, rbp at -16",
        "57, rsp+16, rbp at -16",
        "58, rsp+8",
        "59, end",
    ];
    check_linux(source, &[&start[..], &lines[..]].concat());
}

/// Checks some of the rows for Linux.
#[track_caller]
fn has_rows(source: &str, lines: &[&str]) {
    let (rows, _) = linux(source);
    for line in lines {
        assert!(rows.contains(&line.to_string()), "{line}, {rows:?}");
    }
}

/// The code after the call is another way through the function, where the registers never changed.
#[test]
fn linux_call_that_never_returns_before_other_code() {
    let body = "call other\ntest eax, eax\njz .fail\n";
    let early = ".early:\nxor eax, eax\n";
    let frame = format!(
        "f:\ntest rdi, rdi\njz .early\npush rbp\nmov rbp, rsp\n{body}pop rbp\nret\n\
            .fail:\ncall other\n{early}ret\n"
    );
    has_rows(
        &frame,
        &[
            "6, rsp+16, rbp at -16",
            "19, rsp+8",
            "20, rsp+16, rbp at -16",
        ],
    );
    let saved = format!(
        "f:\nsub rsp, 24\ntest rdi, rdi\njz .early\nmov [rsp+16], rbx\nmov rbx, rdi\n{body}\
            mov rbx, [rsp+16]\nadd rsp, 24\nret\n.fail:\nmov rdi, rbx\ncall other\n\
            {early}add rsp, 24\nret\n"
    );
    has_rows(&saved, &["36, rsp+32, rbx at -16"]);
    let pushed = format!(
        "f:\ntest rdi, rdi\njz .early\npush rbx\nmov rbx, rdi\n{body}pop rbx\nret\n\
            .fail:\nmov edi, ebx\nmov eax, 60\nsyscall\n{early}ret\n"
    );
    has_rows(&pushed, &["20, rsp+16, rbx at -16"]);
    // One of the ways to the call never changed the register.
    let both = format!(
        "f:\nsub rsp, 24\ntest rdi, rdi\njz .early\nmov [rsp+16], rbx\ntest rsi, rsi\njz .fail\n\
            mov rbx, rdi\n{body}mov rbx, [rsp+16]\nadd rsp, 24\nret\n\
            .fail:\nmov edi, 1\ncall other\n{early}add rsp, 24\nret\n"
    );
    has_rows(&both, &["41, rsp+32, rbx at -16"]);
}

/// A function called here changes the register, and a loop then copies it to the top of the stack.
#[test]
fn linux_call_that_never_returns_after_a_copy() {
    let source = "f:\nsub rsp, 120\nmov [rsp+80], r12\nmov r12, [rsp+80]\n.again:\nmov [rsp], r12\n\
        push r12\nsub rsp, 8\nadd rsp, 8\npop r12\ncall .local\ndec dword [rdi]\njnz .again\n\
        jc .fail\nmov r12, [rsp+80]\nadd rsp, 120\nret\n.fail:\ncall other\nud2\n\
        .local:\nmov r12, 1\nret\n";
    let (rows, _) = linux(source);
    let saved = |row: &&String| row.contains("r12 at");
    assert!(rows.iter().any(|row| saved(&row)), "{rows:?}");
    let wrong = |row: &&String| saved(row) && !row.contains("r12 at -48");
    assert_eq!(rows.iter().find(wrong), None, "{rows:?}");
}

/// The register is back before the call, and its old place is a part of a buffer.
#[test]
fn linux_call_that_never_returns_after_the_register_is_back() {
    let source = "f:\npush rbx\nsub rsp, 32\nmov rbx, rdi\ncall other\ntest eax, eax\njz .fail\n\
        add rsp, 32\npop rbx\nsub rsp, 40\nlea rdi, [rsp]\ncall other\ntest eax, eax\njz .die\n\
        add rsp, 40\nret\n.die:\ncall other\n.fail:\nadd rsp, 32\npop rbx\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(rows.contains(&"44, rsp+48".to_string()), "{rows:?}");

    // Nobody knows the value after the call of `.local`.
    let source = "f:\npush rbx\npop rbx\nsub rsp, 24\nmov rdi, rsp\ncall other\ncall .local\nint3\n\
        .local:\nmov ebx, 3\nret\n";
    let (rows, messages) = linux(source);
    assert!(
        messages.contains("no unwind information for a part of `f'"),
        "{messages}"
    );
    let wrong = |row: &&String| row.contains("rsp+32, rbx");
    assert_eq!(rows.iter().find(wrong), None, "{rows:?}");
}

/// The function saves the register again at another place, and the first one is in a buffer.
#[test]
fn linux_call_that_never_returns_after_the_second_save() {
    let source = "f:\npush rbx\nsub rsp, 32\nmov rbx, rdi\ncall other\ntest eax, eax\njz .fail\n\
        add rsp, 32\npop rbx\nsub rsp, 40\nmov [rsp], rbx\nmov rbx, rsi\nlea rdi, [rsp+8]\n\
        call other\ntest eax, eax\njz .die\nmov rbx, [rsp]\nadd rsp, 40\nret\n.die:\n\
        call other\n.fail:\nadd rsp, 32\npop rbx\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "56, rsp+48, rbx at -48";
    assert!(rows.contains(&row.to_string()), "{rows:?}");

    // The same with a frame register, where the top of the stack never goes above the first place.
    let source = "f:\npush rbp\nmov rbp, rsp\nsub rsp, 48\nmov [rbp-8], rbx\nmov rbx, rdi\n\
        call other\ntest eax, eax\njz .fail\nmov rbx, [rbp-8]\nmov [rbp-16], rbx\n\
        mov rbx, rsi\nmov qword [rbp-40+rcx*8], 0\ncall other\ntest eax, eax\njz .die\n\
        mov rbx, [rbp-16]\nleave\nret\n.die:\ncall other\n.fail:\nmov rbx, [rbp-8]\nleave\n\
        ret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let row = "59, rsp+64, rbx at -32, rbp at -16";
    assert!(rows.contains(&row.to_string()), "{rows:?}");
}

/// The register comes back from its first place, so the second one may get something else.
#[test]
fn linux_call_that_never_returns_after_the_first_copy_is_back() {
    let source = "f:\nsub rsp, 40\nmov [rsp], r15\nmov r15, rdi\ncall other\nmov r15, [rsp]\n\
        mov [rsp+8], r15\nmov r15, rsi\nlea rdi, [rsp+16]\ncall other\nmov r15, [rsp]\n\
        xor eax, eax\nmov qword [rsp+8+rax*8], 1\ncall other\nud2\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("its stack is not clear"), "{messages}");
    for row in ["25, rsp+48, r15 at -40", "53, end"] {
        assert!(rows.contains(&row.to_string()), "{rows:?}");
    }
}

/// The register is back on both ways, and one of them uses its place for something else.
#[test]
fn linux_call_that_never_returns_after_a_branch() {
    let source = "f:\nsub rsp, 40\nmov [rsp+8], r15\nmov r15, rsi\ncall other\nmov r15, [rsp+8]\n\
        test eax, eax\njnz .cold\nmov r15, rcx\ncall other\nmov r15, [rsp+8]\nadd rsp, 40\nret\n\
        .cold:\nlea rdi, [rsp]\ncall other\ncall other\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    assert!(rows.contains(&"44, rsp+48".to_string()), "{rows:?}");
}

/// The register has the result of a function called here. Its copy around the next call gives back
/// that one, so the place of the first value stays.
#[test]
fn linux_loop_with_a_copy_of_a_result() {
    let source = "f:\npush rbx\nsub rsp, 16\n.again:\ncall .next\npush rbx\nsub rsp, 8\ncall other\n\
        add rsp, 8\npop rbx\nmov rdi, rbx\ncall other\njmp .again\n.next:\nmov rbx, rax\nret\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    for row in ["5, rsp+32, rbx at -16", "25, rsp+32, rbx at -16"] {
        assert!(rows.contains(&row.to_string()), "{rows:?}");
    }
}

/// The register comes back through a vector register, which nobody follows.
#[test]
fn linux_call_that_never_returns_beside_a_vector_register() {
    let source = "f:\npush rbx\nsub rsp, 32\nmov rbx, rdi\ncall other\ntest eax, eax\njz .fail\n\
        movq xmm0, [rsp+32]\nmovq rbx, xmm0\nadd rsp, 40\nret\n.fail:\nmov edi, 1\ncall other\n";
    let (rows, _) = linux(source);
    let last = rows.iter().rev().nth(1);
    let whole = |row: &String| row.ends_with("rsp+48, rbx at -16");
    assert!(last.is_some_and(whole), "{rows:?}");
}

/// The second copy is from after a function called here changed the register, so the first one counts.
#[test]
fn linux_call_that_never_returns_after_two_copies() {
    let source = "f:\npush rbp\nmov rbp, rsp\npush r12\nsub rsp, 200\nmov [rbp-152], r13\n\
        call .local\nmov [rbp-176], r13\njnc .on\njmp .next\n.on:\nmov r13, [rbp-176]\n\
        mov r12, [rbp-176]\n.next:\njc .fail\nmov r13, [rbp-152]\nadd rsp, 200\npop r12\n\
        pop rbp\nret\n.local:\nmov r13, 1\nmov r12, 1\nret\n.fail:\ncall other\nud2\n";
    let (rows, messages) = linux(source);
    assert_eq!(messages, "");
    let last = rows.iter().rev().nth(1);
    let whole = |row: &String| row.ends_with("rbp at -16, r12 at -24, r13 at -168");
    assert!(last.is_some_and(whole), "{rows:?}");
}

/// Only the data has the address of the function after the call.
#[test]
fn linux_call_that_never_returns_before_another_function() {
    let source = "f:\npush r12\nmov r12, rdi\ncall other\ntest eax, eax\njz .fail\npop r12\nret\n\
        .fail:\nmov rdi, r12\ncall other\nnext:\nxor eax, eax\nret\nsection .data\ndq next\n";
    has_rows(source, &["17, rsp+16, r12 at -16"]);
}

/// The registers are those of the other stack before the function goes to it.
#[test]
fn linux_switch_of_the_stack() {
    let source = "f:\npush rbx\npush rbp\npush r12\nmov [rdi], rsp\nmov rax, [rsi]\n\
        mov r12, [rax]\nmov rbp, [rax+8]\nmov rbx, [rax+16]\nlea rsp, [rax+24]\nret\n";
    let (rows, _) = linux(source);
    let row = "21, rsp+32, rbx at -16, rbp at -24, r12 at -32";
    assert!(rows.contains(&row.to_string()), "{rows:?}");
    let next = rows.iter().position(|one| one == row).map(|at| at + 1);
    let next = next.and_then(|at| rows.get(at)).expect("a row after it");
    assert_eq!(next, "25, end", "{rows:?}");
    // The registers are in a record, and the assembler does not know its place.
    let source = "f:\nmov [rdi], rbx\nmov [rdi+8], rsp\nmov rbx, [rsi]\nmov rsp, [rsi+8]\nret\n";
    let (rows, messages) = linux(source);
    assert!(messages.contains("a part of `f'"), "{messages}");
    assert!(rows.contains(&"10, end".to_string()), "{rows:?}");
}

/// A function of the same file gives the register of the frame back in a way that the assembler
/// does not follow.
#[test]
fn linux_frame_after_a_switch_of_the_stack() {
    let switch = "switch:\npush rbp\npush rbx\npush r13\nmov [rdi], rsp\nmov rsp, [rsi]\n\
        pop r13\npop rbx\npop rbp\nret\n";
    let back = format!(
        "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\nmov [rbp-8], edx\ntest edx, edx\njz .one\n\
            mov [rbp-16], r13\nmov r13, rdi\ntest esi, esi\njz .two\ncall switch\n\
            .two:\nmov rdi, r13\ncall other\n.one:\ncmp dword [rbp-8], 0\nje .end\n\
            mov r13, [rbp-16]\n.end:\nleave\nret\n{switch}"
    );
    has_rows(&back, &["19, rsp+48, rbp at -16, r13 at -32"]);
    // The second time the function saves the register through `rbp` after the call.
    let again = format!(
        "f:\npush rbp\nmov rbp, rsp\nsub rsp, 32\nmov [rbp-16], rbx\nmov rbx, rdi\ncall other\n\
            mov rbx, [rbp-16]\nmov ecx, 2\nmov qword [rbp-32+rcx*8], 0\ncall other\n\
            call switch\nmov [rbp-16], rbx\nmov rbx, rax\ncall other\nmov rbx, [rsp+16]\n\
            leave\nret\n{switch}"
    );
    has_rows(&again, &["24, rsp+48, rbp at -16", "43, end"]);
}
