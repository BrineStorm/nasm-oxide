//! Sources that need too much memory or time end with an error. The budgets here are small.

use nasm_oxide::{Budget, Host, StdHost, run_with};
use std::collections::HashMap;
use std::io;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::time::{Duration, Instant};

const MEMORY: u64 = 1 << 20;
const STEPS: u64 = 1_000_000;

#[derive(Default)]
struct MemoryHost {
    files: HashMap<Vec<u8>, Arc<[u8]>>,
    messages: Vec<u8>,
    cancel: Arc<AtomicBool>,
}

impl Host for MemoryHost {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        let file = self.files.get(path);
        file.cloned().ok_or(io::ErrorKind::NotFound.into())
    }

    fn read_limited(&mut self, path: &[u8], limit: u64) -> io::Result<Arc<[u8]>> {
        if path == b"endless" {
            return Ok(vec![0; usize::try_from(limit).unwrap()].into());
        }
        self.read(path)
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

    fn canonical(&mut self, path: &[u8]) -> Vec<u8> {
        path.to_vec()
    }

    fn windows_paths(&self) -> bool {
        false
    }

    fn cancelled(&self) -> bool {
        self.cancel.load(Ordering::Relaxed)
    }
}

fn budget(memory: u64, steps: u64) -> Budget {
    let mut budget = Budget::default();
    budget.memory = memory;
    budget.steps = steps;
    budget
}

/// The exit code and the last message.
fn assemble(options: &str, source: &str, budget: &Budget) -> (u8, String) {
    let mut host = MemoryHost::default();
    host.write(b"a.asm", source.as_bytes()).unwrap();
    host.write(b"data", &[7; 100_000]).unwrap();
    let args = ["nasm", "-o", "a.out"].into_iter();
    let args = args.chain(options.split_whitespace()).chain(["a.asm"]);
    let args: Vec<_> = args.map(|arg| arg.as_bytes().to_vec()).collect();
    let code = run_with(&args, &mut host, budget);
    let messages = String::from_utf8_lossy(&host.messages);
    let last = messages.lines().next_back().unwrap_or_default().to_string();
    (code, last)
}

#[test]
fn version() {
    let port = env!("CARGO_PKG_VERSION");
    let version = nasm_oxide::NASM_VERSION;
    let expected =
        format!("NASM version {version} compiled on an unknown date (nasm-oxide {port})");
    let printed = assemble("-v", "", &Budget::default());
    assert_eq!(printed, (0, expected));
}

#[test]
fn repeated_nothing() {
    let source = "times 0x7fffffff\nx: times 0x7fffffff\n";
    let (code, _) = assemble("-f bin", source, &budget(MEMORY, STEPS));
    assert_eq!(code, 0);
}

const SOURCES: &[(&str, &str, &str)] = &[
    // Output.
    ("-f bin", "memory", "times 150000 dq 1\n"),
    ("-f bin", "memory", "times 50000 dq 1, 2, 3\n"),
    ("-f bin", "memory", "db 100000000 dup (1, 2)\n"),
    ("-f bin", "steps", "times 1 << 30 db 0\n"),
    ("-f bin", "memory", "dd 1\nresb 1 << 30\ndb 1\n"),
    ("-f bin", "memory", "times 1000000 incbin \"data\"\n"),
    ("-f ith", "memory", "times 50000 dq 1\n"),
    ("-f srec", "memory", "times 50000 dq 1\n"),
    ("-f elf64", "memory", "extern a\ntimes 50000 dq a\n"),
    ("-f win64", "memory", "extern a\ntimes 50000 dq a\n"),
    ("-f macho64", "memory", "extern a\ntimes 50000 dq a\n"),
    ("-f elf64 -g", "memory", "%rep 25000\nnop\nret\n%endrep\n"),
    ("-f bin -l a.lst", "memory", "%rep 40000\nnop\n%endrep\n"),
    // Macros.
    (
        "-f bin",
        "steps",
        "%pragma limit rep 1000000000\n%rep 1000000000\n%endrep\n",
    ),
    (
        "-f bin",
        "steps",
        "%rep 1000000\n%rep 1000000\n%endrep\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000000\n%assign i i+1\na%[i]: equ i\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000000\n%assign i i+1\n%define a%[i] i\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000000\n%assign i i+1\n%macro a%[i] 0\nnop\n%endmacro\n%endrep\n",
    ),
    ("-f bin", "memory", "%rep 1000000\n%push a\n%endrep\n"),
    (
        "-f bin",
        "memory",
        "%rep 1000000\n[warning push]\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%define t 'a long message'\n%rep 5\n%strcat t t, t\n%endrep\n%rep 3000\n%warning t\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%define t 'a long message'\n%rep 5\n%strcat t t, t\n%endrep\n%rep 3000\n%error t\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%xdefine a 1,2\n%rep 100\n%xdefine a a,a\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%define a 'abcdefgh'\n%rep 100\n%strcat a a, a\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%define a(x) x,x,x,x,x,x,x,x\n%define b(x) a(x),a(x),a(x),a(x),a(x),a(x)\n%define c(x) b(x),b(x),b(x),b(x),b(x),b(x)\n%define d(x) c(x),c(x),c(x),c(x),c(x),c(x)\n%define e(x) d(x),d(x),d(x),d(x),d(x),d(x)\n%define f(x) e(x),e(x),e(x),e(x),e(x),e(x),e(x),e(x),e(x),e(x),e(x),e(x)\ndb f(1)\n",
    ),
    (
        "-f bin",
        "memory",
        "%macro a 1+\n%endmacro\n\
         %macro b 1+\na %1 %1 %1 %1\n%endmacro\n\
         %macro c 1+\nb %1 %1 %1 %1\n%endmacro\n\
         %macro d 1+\nc %1 %1 %1 %1\n%endmacro\n\
         %macro e 1+\nd %1 %1 %1 %1\n%endmacro\n\
         %macro f 1+\ne %1 %1 %1 %1\n%endmacro\n\
         %macro g 1+\nf %1 %1 %1 %1\n%endmacro\n\
         %macro h 1+\ng %1 %1 %1 %1\n%endmacro\n\
         %macro i 1+\nh %1 %1 %1 %1\n%endmacro\n\
         i 1 2 3\n",
    ),
    (
        "-f bin",
        "memory",
        "%macro a 1-*\n%endmacro\n\
         %macro b 1-*\na %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro c 1-*\nb %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro d 1-*\nc %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro e 1-*\nd %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro f 1-*\ne %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro g 1-*\nf %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro h 1-*\ng %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         %macro i 1-*\nh %{1:-1}, %{1:-1}, %{1:-1}, %{1:-1}\n%endmacro\n\
         i 1, 2, 3\n",
    ),
    ("-E", "memory", "%rep 100000\nmov eax, ebx\n%endrep\n"),
    // Files without an end.
    ("-f bin", "memory", "%include \"endless\"\n"),
    ("-f bin -p endless", "memory", "db 1\n"),
    ("-f bin @endless", "memory", "db 1\n"),
    ("-f bin -@ endless", "memory", "db 1\n"),
    // Work without new tokens.
    ("-f bin", "steps", "times 1000000 db 'LONG'\n"),
    ("-f bin", "steps", "%define f(x) x\ndb NEST\n"),
    // Long names.
    ("-f bin", "memory", "%rep 1000\n%push LONG\n%endrep\n"),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\n%macro LONG%[i] 0\n%endmacro\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\n%define LONG%[i]\n%undef LONG%[i]\n%endrep\n",
    ),
    (
        "-f elf32",
        "memory",
        "%pragma output lprefix LONG\n%assign i 0\n%rep 1000\n%assign i i+1\nname%[i]:\n%endrep\n",
    ),
    (
        "-f elf64",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nsection LONG%[i]\n%endrep\n",
    ),
    (
        "-f win64",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nsection LONG%[i]\n%endrep\n",
    ),
    // Names that only directives keep.
    (
        "-f win64",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nexport LONG%[i]\n%endrep\n",
    ),
    (
        "-f win64",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nsection s%[i] text comdat=2:LONG%[i]\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nsection s%[i] follows=LONG\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nsection s%[i] vfollows=LONG\n%endrep\n",
    ),
    (
        "-f bin",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\n%define d%[i](LONG) 1\n%endrep\n",
    ),
    (
        "-f elf32",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\nextern q%[i]:x\nglobal q%[i]:function LONG\n%endrep\n",
    ),
    (
        "-f bin -MD a.d",
        "memory",
        "%assign i 0\n%rep 1000\n%assign i i+1\n%depend %str(LONG%[i])\n%endrep\n",
    ),
    // Work that grows with the number of names.
    (
        "-f bin",
        "steps",
        "%assign i 3000\n%rep 3000\n%assign j i-1\nsection s%[i] progbits follows=s%[j]\n%assign i j\n%endrep\nsection s0 progbits\n",
    ),
    (
        "-f bin",
        "steps",
        "%assign i 3000\n%rep 3000\n%assign j i-1\nsection s%[i] progbits vfollows=s%[j]\n%assign i j\n%endrep\nsection s0 vstart=0\n",
    ),
    (
        "-f bin",
        "steps",
        "%assign i 0\n%rep 3000\n%assign i i+1\nsection s%[i] progbits start=i*16\n%endrep\n",
    ),
    ("-f obj", "steps", "common foo 4:FAR\n"),
    (
        "-f bin",
        "steps",
        "%assign i 0\n%rep 2000\n%assign i i+1\n%macro m i\n%endmacro\n%endrep\n",
    ),
    (
        "-f bin",
        "steps",
        "%assign i 0\n%rep 2000\n%assign i i+1\n%define d%[i]\n%endrep\n%rep 2000\n%clear define\n%endrep\n",
    ),
    (
        "-f win32",
        "steps",
        "%assign i 0\n%rep 3000\n%assign i i+1\nn%[i]:\nsafeseh n%[i]\n%endrep\n",
    ),
    ("-f bin", "steps", "%rep 1\nCLEAR%endrep\n"),
];

#[test]
fn sources() {
    let mut failures = 0;
    for (options, reason, source) in SOURCES {
        // The output grows in the last pass only, after many steps.
        let budget = match *reason {
            "memory" => budget(MEMORY, 10 * STEPS),
            _ => budget(10 * MEMORY, STEPS),
        };
        let text = source.replace("LONG", &"n".repeat(20_000));
        let text = text.replace("NEST", &"f(".repeat(5000));
        let text = text.replace("FAR", &"1 ".repeat(20_000));
        let text = text.replace("CLEAR", &"%clear\n".repeat(5000));
        let (code, last) = assemble(options, &text, &budget);
        let expected = match *reason {
            "memory" => format!("the source needs more than {MEMORY} bytes of memory"),
            _ => format!("the source needs more than {STEPS} steps"),
        };
        if code != 1 || !last.contains(&expected) {
            eprintln!("code {code}, {last}\n    {source:?}");
            failures += 1;
        }
    }

    // A small source needs little.
    let (code, last) = assemble("-f elf64", "global a\na: ret\n", &budget(MEMORY, STEPS));
    assert_eq!((code, last.as_str()), (0, ""));
    assert_eq!(failures, 0);
}

const ENDLESS: &str = "%pragma limit rep 1000000000\n%rep 1000000000\n%endrep\n";

#[test]
fn time() {
    let mut budget = Budget::UNLIMITED;
    budget.time = Some(Duration::from_millis(50));
    let start = Instant::now();
    let (code, last) = assemble("-f bin", ENDLESS, &budget);
    assert_eq!(code, 1);
    assert!(
        last.ends_with("the source needs more than 50ms of time"),
        "{last}"
    );
    assert!(start.elapsed() < Duration::from_secs(20));
}

#[test]
fn cancelled() {
    let mut host = MemoryHost::default();
    host.write(b"a.asm", ENDLESS.as_bytes()).unwrap();
    let args = ["nasm", "a.asm"].map(|arg| arg.as_bytes().to_vec());
    let cancel = Arc::clone(&host.cancel);
    let stop = move || {
        std::thread::sleep(Duration::from_millis(50));
        cancel.store(true, Ordering::Relaxed);
    };
    if cfg!(target_family = "wasm") {
        stop();
    } else {
        std::thread::spawn(stop);
    }
    assert_eq!(run_with(&args, &mut host, &Budget::UNLIMITED), 1);
    let messages = String::from_utf8_lossy(&host.messages);
    assert!(messages.contains("the session was cancelled"), "{messages}");
}

#[test]
fn part_of_a_file() {
    let path = concat!(env!("CARGO_MANIFEST_DIR"), "/Cargo.toml");
    let whole = StdHost::default().read(path.as_bytes()).unwrap();
    let read = |limit| StdHost::default().read_limited(path.as_bytes(), limit);
    assert_eq!(read(5).unwrap()[..], whole[..5]);
    assert_eq!(read(u64::MAX).unwrap(), whole);
}

/// The exit code and all messages of a run with these options.
fn messages(options: &str, source: &str) -> (u8, String) {
    let mut host = MemoryHost::default();
    host.write(b"a.asm", source.as_bytes()).unwrap();
    let args = ["nasm", "-o", "a.out"].into_iter();
    let args = args.chain(options.split_whitespace()).chain(["a.asm"]);
    let args: Vec<_> = args.map(|arg| arg.as_bytes().to_vec()).collect();
    let code = run_with(&args, &mut host, &Budget::default());
    (code, String::from_utf8(host.messages).unwrap())
}

#[test]
fn json() {
    let source = "%macro m 1\n%error %1\n%endmacro\n%warning 'one \"\\\t'\nm 'two'\n";
    let (code, text) = messages("-X json", source);
    let expected = r#"{"file":"a.asm","line":4,"severity":"warning","message":"one \"\\\u0009","warning":"user"}
{"file":"a.asm","line":5,"severity":"error","message":"two"}
{"file":"a.asm","line":2,"severity":"note","message":"... from macro `m' defined here"}
"#;
    assert_eq!((code, text.as_str()), (1, expected));
    let (_, text) = messages("-X json -w+error=user", "%warning 'one'\n");
    let expected = r#"{"file":"a.asm","line":1,"severity":"error","message":"one","warning":"user"}
"#;
    assert_eq!(text, expected);
    // The text about the usage is no JSON, so it is left out.
    let (code, text) = messages("-X json @none", "");
    let expected = r#"{"file":null,"line":0,"severity":"fatal","message":"none: No such file or directory"}
"#;
    assert_eq!((code, text.as_str()), (255, expected));
    let (code, text) = messages("-X json -f none", "");
    assert_eq!((code, text.lines().count()), (1, 1), "{text}");
    assert!(
        text.starts_with(r#"{"file":null,"line":0,"severity":"fatal","#),
        "{text}"
    );
}

#[test]
fn max_errors() {
    let source = "bogus 1\nbogus 2\nbogus 3\n";
    let errors = |options| {
        let (code, text) = messages(options, source);
        assert_eq!(code, 1);
        let last = text.lines().next_back().unwrap_or_default().to_owned();
        (text.matches("error: ").count(), last)
    };
    let all = errors("");
    assert_eq!(all.0, 3);
    assert_eq!(errors("--max-errors=3"), all);
    assert_eq!(errors("--max-errors 0"), all);
    let (count, last) = errors("--max-errors=2");
    assert_eq!(
        (count, last.as_str()),
        (2, "a.asm:3: fatal: more than 2 errors")
    );
    // The lines about the macros belong to their error.
    let source = "%macro m 0\nbogus 1\n%endmacro\n%macro n 0\nm\n%endmacro\nn\n";
    let all = messages("", source);
    assert_eq!(all.1.lines().count(), 3, "{}", all.1);
    assert_eq!(messages("--max-errors=1", source), all);
    let (_, text) = messages("--max-errors=x", source);
    assert!(text.contains("invalid number of errors `x'"), "{text}");
}
