//! The disassembler, with results that follow from the source of the original.

use std::fs::File;
use std::path::Path;

/// Runs `ndisasm` for a file with these bytes. Returns the exit code, the output and the messages.
fn run(name: &str, data: &[u8], args: &[&str]) -> (u8, String, String) {
    let path = Path::new(env!("CARGO_TARGET_TMPDIR")).join(name);
    std::fs::write(&path, data).unwrap();
    let mut all = vec![b"ndisasm".to_vec()];
    all.extend(args.iter().map(|arg| arg.as_bytes().to_vec()));
    let (mut out, mut messages) = (Vec::new(), Vec::new());
    let stdin = Some(File::open(&path).unwrap());
    let code = nasm_oxide::ndisasm(&all, stdin, &mut out, &mut messages);
    let text = |bytes| String::from_utf8(bytes).unwrap();
    (code, text(out), text(messages))
}

const CODE: &[u8] = b"\xb8\x01\x00\xcd\x21\xe8\x05\x00\xeb\xfe\x90";

#[test]
fn lines() {
    let (code, out, messages) = run("lines", CODE, &["-"]);
    let expected = "\
00000000  B80100            mov ax,0x1
00000003  CD21              int byte 0x21
00000005  E80500            call 0xd
00000008  EBFE              jmp 0x8
0000000A  90                nop
";
    assert_eq!((code, out.as_str(), messages.as_str()), (0, expected, ""));
}

#[test]
fn version() {
    let (code, out, messages) = run("version", b"", &["-v"]);
    let expected = concat!(
        "NDISASM version 3.02 compiled on an unknown date (nasm-oxide ",
        env!("CARGO_PKG_VERSION"),
        ")\n"
    );
    let printed = [out, messages].concat();
    assert_eq!((code, printed.as_str()), (0, expected));
}

#[test]
fn long_instructions_continue() {
    let data = b"\x90\x48\xb8\x11\x22\x33\x44\x55\x66\x77\x88";
    let (_, out, _) = run("long", data, &["-l", "-e", "1", "-o0x100", "-"]);
    let expected = "\
00000100  48B8112233445566  mov rax,0x8877665544332211
         -7788
";
    assert_eq!(out, expected);
    let (_, out, _) = run("wide", data, &["-lw", "-e1", "-"]);
    assert_eq!(
        out,
        "00000000  48B81122334455667788              mov rax,0x8877665544332211\n"
    );
}

#[test]
fn sync_points() {
    let (_, out, _) = run("sync", CODE, &["-s", "6", "-z8", "-"]);
    let expected = "\
00000000  B80100            mov ax,0x1
00000003  CD21              int byte 0x21
00000005  E8                db 0xe8
00000006  05                db 0x05
00000007  00                db 0x00
";
    assert_eq!(out, expected);
    // The output ends after a region that is skipped.
    let (_, out, _) = run("region", CODE, &["-k", "3,2", "-"]);
    let expected = "\
00000000  B80100            mov ax,0x1
00000003  skipping 0x2 bytes
";
    assert_eq!(out, expected);
}

/// The files in `disasm` have one instruction of each kind and codes close to them, as the
/// original prints them with `-w`. The bytes are taken from the lines.
#[test]
fn instructions() {
    for bits in ["16", "32", "64"] {
        let path = Path::new(env!("CARGO_MANIFEST_DIR")).join(format!("tests/disasm/{bits}.txt"));
        let expected = std::fs::read_to_string(path).unwrap().replace("\r\n", "\n");
        let mut data = Vec::new();
        for line in expected.lines() {
            let bytes = line.split_whitespace().nth(1).unwrap().as_bytes();
            data.extend(
                bytes.chunks(2).map(|pair| {
                    u8::from_str_radix(std::str::from_utf8(pair).unwrap(), 16).unwrap()
                }),
            );
        }
        let (code, out, messages) = run(bits, &data, &["-w", "-b", bits, "-"]);
        assert_eq!((code, messages.as_str()), (0, ""));
        for (ours, line) in out.lines().zip(expected.lines()) {
            assert_eq!(ours, line, "{bits} bits");
        }
        assert_eq!(out.len(), expected.len(), "{bits} bits");
    }
}

#[test]
fn mistakes() {
    let mistake = |args: &[&str]| {
        let (code, out, messages) = run("mistakes", CODE, args);
        assert_eq!((code, out.as_str()), (1, ""));
        messages
    };
    assert_eq!(mistake(&["-q"]), "ndisasm: unrecognised option `-q'\n");
    assert_eq!(mistake(&["-O"]), "ndisasm: `-o' requires an argument\n");
    assert_eq!(
        mistake(&["-k5", "-"]),
        "ndisasm: `-k' requires two numbers separated by a comma\n"
    );
    assert_eq!(
        mistake(&["-", "b"]),
        "ndisasm: more than one filename specified\n"
    );
    assert!(mistake(&[]).starts_with("usage: ndisasm "));
}
