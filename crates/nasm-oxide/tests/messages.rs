//! Compares the messages for the sources in `tests/messages` with those of the original.
//!
//! The first line of a source may have options after `; options:`. The sources in `tests/cases`
//! consist of small sources, each after a line with `;;;;` and its options. Their listing and
//! output are compared too. A line `;;;+ NAME` starts another file for the source to include. The
//! files with names that start with `pp` go through the preprocessor. So do those that start with
//! `debug`. Their output contains full paths, so the original runs in `DEBUG_DIR`, and the port gets
//! this directory from a host in memory.
//! A byte outside of UTF-8 is written as `<xFF>` in the sources and in the results of `tests/cases`.
//!
//! The environment controls the run.
//!
//! - `MESSAGES_NASM=path` checks another program, such as the original.
//! - `MESSAGES_UPDATE=1` writes the expected messages. Only the original may do it.
//! - `MESSAGES_FILES=pp1,pp2` limits `tests/cases` to these files.
//! - `MESSAGES_CASES=directory` replaces `tests/cases`.

use nasm_oxide::Host;
use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::process::Command;
use std::sync::Arc;
use std::{fs, io};

const DEBUG_DIR: &str = "/tmp/nasm-cases";

/// The text with every byte outside of UTF-8 as `<xFF>`.
fn readable(bytes: &[u8]) -> String {
    let mut text = String::new();
    for chunk in bytes.utf8_chunks() {
        text.push_str(chunk.valid());
        for byte in chunk.invalid() {
            text.push_str(&format!("<x{byte:02X}>"));
        }
    }
    text
}

/// The bytes that `readable` shows as this text.
fn raw(text: &str) -> Vec<u8> {
    let mut parts = text.split("<x");
    let mut bytes = parts.next().unwrap().as_bytes().to_vec();
    for part in parts {
        let byte = part.split_once('>').filter(|(byte, _)| byte.len() == 2);
        match byte.map(|(byte, rest)| (u8::from_str_radix(byte, 16), rest)) {
            Some((Ok(byte), rest)) => {
                bytes.push(byte);
                bytes.extend(rest.as_bytes());
            }
            _ => bytes.extend([b"<x", part.as_bytes()].concat()),
        }
    }
    bytes
}

#[test]
fn bytes_outside_of_utf8() {
    let bytes = b"a\xFFb\xC3<x>\xD0\x96<x1";
    assert_eq!(readable(bytes), "a<xFF>b<xC3><x>\u{416}<x1");
    assert_eq!(raw(&readable(bytes)), bytes);
}

#[test]
fn messages() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/messages");
    let other = std::env::var("MESSAGES_NASM").ok();
    let update = std::env::var_os("MESSAGES_UPDATE").is_some();
    assert!(!update || other.is_some(), "the original has to write them");
    let program = other.as_deref().unwrap_or(env!("CARGO_BIN_EXE_nasm"));
    // WASI finds the folder only before a slash.
    let out = PathBuf::from(concat!(env!("CARGO_TARGET_TMPDIR"), "/messages.bin"));

    let mut sources: Vec<_> = fs::read_dir(&dir)
        .unwrap()
        .map(|entry| entry.unwrap().path())
        .filter(|path| path.extension().is_some_and(|extension| extension == "asm"))
        .collect();
    sources.sort();
    assert!(!sources.is_empty());

    let mut failures = 0;
    for source in sources {
        let _ = fs::remove_file(&out);
        let text = fs::read_to_string(&source).unwrap();
        let options = text.lines().next().unwrap_or_default();
        let options = options.strip_prefix("; options:").unwrap_or_default();
        let result = Command::new(program)
            .current_dir(&dir)
            .env_remove("NASMENV")
            .args(["-a", "-f", "bin", "-o"])
            .arg(&out)
            .args(options.split_whitespace())
            .arg(source.file_name().unwrap())
            .output()
            .unwrap();
        let messages = readable(&result.stderr).replace("\r\n", "\n");
        let code = result.status.code().unwrap_or(-1);
        let messages = format!("{messages}exit code {code}\n");
        let expected = source.with_extension("txt");
        if update {
            fs::write(expected, messages).unwrap();
            continue;
        }
        let name = source.display();
        assert_eq!(readable(&result.stdout), "", "stdout of {name}");
        assert_eq!(out.exists(), code == 0, "output of {name}");
        let expected = fs::read_to_string(expected).unwrap_or_default();
        if messages == expected {
            continue;
        }
        failures += 1;
        eprintln!("{}", source.display());
        // One missing line would make all the later ones different.
        for line in messages
            .lines()
            .filter(|line| !expected.lines().any(|other| other == *line))
            .take(40)
        {
            eprintln!("  new:     {line}");
        }
        for line in expected
            .lines()
            .filter(|line| !messages.lines().any(|other| other == *line))
            .take(40)
        {
            eprintln!("  missing: {line}");
        }
    }
    assert_eq!(failures, 0);
}

/// Assembles one source and shows all that came out of it. Without a program the library does it
/// in memory, because thousands of processes take minutes.
fn run_case(
    program: Option<&str>,
    dir: &Path,
    trivial: bool,
    options: &str,
    source: &str,
) -> String {
    let Some(program) = program else {
        let mut args = vec!["nasm", "-o", "case.bin", "-l", "case.lst"];
        args.extend(trivial.then_some("-a"));
        args.extend(options.split_whitespace());
        args.push("case.asm");
        let (messages, code, listing, output) = run_library(&args, source);
        return show_case(
            options,
            &messages,
            code,
            listing.as_deref(),
            output.as_deref(),
            64,
        );
    };
    for name in ["case.bin", "case.lst"] {
        let _ = fs::remove_file(dir.join(name));
    }
    let mut files = source.split("\n;;;+ ");
    fs::write(dir.join("case.asm"), raw(files.next().unwrap())).unwrap();
    let included: Vec<_> = files.map(|file| file.split_once('\n').unwrap()).collect();
    for (name, text) in &included {
        fs::create_dir_all(dir.join(name).parent().unwrap()).unwrap();
        fs::write(dir.join(name), raw(text)).unwrap();
    }
    let result = Command::new(program)
        .current_dir(dir)
        .env_remove("NASMENV")
        .args(["-o", "case.bin", "-l", "case.lst"])
        .args(trivial.then_some("-a"))
        .args(options.split_whitespace())
        .arg("case.asm")
        .output()
        .unwrap();
    for (name, _) in &included {
        fs::remove_file(dir.join(name)).unwrap();
    }
    let messages = [result.stderr, result.stdout].concat();
    let [listing, output] = ["case.lst", "case.bin"].map(|name| fs::read(dir.join(name)).ok());
    let code = result.status.code().unwrap_or(-1);
    show_case(
        options,
        &messages,
        code,
        listing.as_deref(),
        output.as_deref(),
        64,
    )
}

/// The text to compare. The output has no more than `limit` lines.
fn show_case(
    options: &str,
    messages: &[u8],
    code: i32,
    listing: Option<&[u8]>,
    output: Option<&[u8]>,
    limit: usize,
) -> String {
    let mut text = format!(";;;; {options}\n");
    text.push_str(&readable(messages));
    text.push_str(&format!("exit code {code}\n"));
    if let Some(listing) = listing {
        text.push_str(&readable(listing));
    }
    if let Some(output) = output
        && options.split(' ').any(|option| option == "-E")
    {
        text.push_str(&readable(output));
    } else if let Some(output) = output
        && ["-f dbg", "-f ieee"]
            .iter()
            .any(|format| options.contains(format))
    {
        // These formats are text. The date and the first checksum depend on the time.
        let mut checksum = true;
        let output = readable(output);
        let lines = output.lines().map(|line| {
            if line.starts_with("DT") {
                "DT\n".to_string()
            } else if line.starts_with("CS") && std::mem::take(&mut checksum) {
                "CS\n".to_string()
            } else {
                without_time(line)
            }
        });
        let lines: Vec<_> = lines.collect();
        if lines.len() > limit {
            let hash = fnv(lines.concat().as_bytes());
            text.push_str(&format!("{} lines\nhash {hash:016x}\n", lines.len()));
        }
        text.extend(lines.into_iter().take(limit));
    } else if let Some(output) = output {
        text.push_str(&format!("{} bytes\n", output.len()));
        if output.len() > limit.saturating_mul(32) {
            // Only the first lines are shown.
            text.push_str(&format!("hash {:016x}\n", fnv(output)));
        }
        let zeros = |line: &[u8]| limit == usize::MAX && line.iter().all(|byte| *byte == 0);
        let lines: Vec<_> = output.chunks(32).take(limit).collect();
        for part in lines.chunk_by(|a, b| zeros(a) && zeros(b)) {
            if part.len() > 1 {
                text.push_str(&format!("{} lines of zeros\n", part.len()));
                continue;
            }
            let line: Vec<_> = part[0].iter().map(|byte| format!("{byte:02x}")).collect();
            text.push_str(&format!("{}\n", line.concat()));
        }
    }
    text.lines().map(without_time).collect()
}

/// The line with zeros for the digits of the current time.
fn without_time(line: &str) -> String {
    let define = line.contains("%define __?") || line.contains("define  [__?");
    let time = define && (line.contains("DATE") || line.contains("TIME"));
    let digit = |c: char| if c.is_ascii_digit() { '0' } else { c };
    if let Some(start) = line.find("?__ ").filter(|_| time) {
        let (name, value) = line.split_at(start);
        format!("{name}{}\n", value.chars().map(digit).collect::<String>())
    } else {
        format!("{line}\n")
    }
}

/// FNV-1a over all bytes.
fn fnv(bytes: &[u8]) -> u64 {
    bytes.iter().fold(0xcbf2_9ce4_8422_2325, |hash, &byte| {
        (hash ^ u64::from(byte)).wrapping_mul(0x100_0000_01b3)
    })
}

/// Files in memory with the paths of Linux. The current directory is `DEBUG_DIR`.
#[derive(Default)]
struct MemoryHost {
    files: HashMap<String, Arc<[u8]>>,
    messages: Vec<u8>,
}

/// The full path without `.` and `..`.
fn full_path(path: &[u8]) -> String {
    let path = String::from_utf8_lossy(path);
    let base = if path.starts_with('/') { "" } else { DEBUG_DIR };
    let mut parts = Vec::new();
    for part in base.split('/').chain(path.split('/')) {
        match part {
            "" | "." => {}
            ".." => drop(parts.pop()),
            _ => parts.push(part),
        }
    }
    format!("/{}", parts.join("/"))
}

impl MemoryHost {
    /// Whether some file is below this full path.
    fn is_dir(&self, full: &str) -> bool {
        let dir = format!("{}/", full.trim_end_matches('/'));
        self.files.keys().any(|name| name.starts_with(&dir))
    }
}

impl Host for MemoryHost {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        let full = full_path(path);
        match self.files.get(&full) {
            Some(file) => Ok(file.clone()),
            None if self.is_dir(&full) => Err(io::ErrorKind::IsADirectory.into()),
            None => Err(io::ErrorKind::NotFound.into()),
        }
    }

    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        self.files.insert(full_path(path), contents.into());
        Ok(())
    }

    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
        self.files.remove(&full_path(path));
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
        let full = full_path(path);
        if self.files.contains_key(&full) || self.is_dir(&full) {
            full.into_bytes()
        } else {
            path.to_vec()
        }
    }

    fn windows_paths(&self) -> bool {
        false
    }

    fn now(&mut self) -> Option<(i64, i64)> {
        Some((1_700_000_000, 0))
    }
}

type Results = (Vec<u8>, i32, Option<Arc<[u8]>>, Option<Arc<[u8]>>);

/// The messages, the exit code, the listing and the output of the library.
fn run_library(args: &[&str], source: &str) -> Results {
    let mut host = MemoryHost::default();
    let source = format!("case.asm\n{source}");
    for file in source.split("\n;;;+ ") {
        let (name, text) = file.split_once('\n').unwrap();
        host.write(name.as_bytes(), &raw(text)).unwrap();
    }
    let args: Vec<_> = args.iter().map(|arg| arg.as_bytes().to_vec()).collect();
    let code = nasm_oxide::run(&args, &mut host);
    let [listing, output] = [b"case.lst", b"case.bin"].map(|name| host.read(name).ok());
    (host.messages, code.into(), listing, output)
}

/// Assembles one source with debug information, by the original or by the library.
fn run_debug_case(original: Option<&str>, options: &str, source: &str) -> String {
    let mut args = vec!["nasm", "-o", "case.bin"];
    args.extend(options.split_whitespace());
    args.push("case.asm");
    if let Some(original) = original {
        let source = format!("case.asm\n{source}");
        let files = source
            .split("\n;;;+ ")
            .map(|file| file.split_once('\n').unwrap());
        let dir = Path::new(DEBUG_DIR);
        let _ = fs::remove_dir_all(dir);
        for (name, text) in files {
            let path = dir.join(name);
            fs::create_dir_all(path.parent().unwrap()).unwrap();
            fs::write(path, raw(text)).unwrap();
        }
        let result = Command::new(original)
            .current_dir(dir)
            .env_remove("NASMENV")
            .args(&args[1..])
            .output()
            .unwrap();
        let messages = [result.stderr, result.stdout].concat();
        let output = fs::read(dir.join("case.bin")).ok();
        let code = result.status.code().unwrap_or(-1);
        return show_case(
            options,
            &messages,
            code,
            None,
            output.as_deref(),
            usize::MAX,
        );
    }
    let (messages, code, _, output) = run_library(&args, source);
    show_case(
        options,
        &messages,
        code,
        None,
        output.as_deref(),
        usize::MAX,
    )
}

#[test]
fn cases() {
    let usual = || Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/cases");
    let dir = std::env::var_os("MESSAGES_CASES").map_or_else(usual, PathBuf::from);
    let other = std::env::var("MESSAGES_NASM").ok();
    let update = std::env::var_os("MESSAGES_UPDATE").is_some();
    assert!(!update || other.is_some(), "the original has to write them");
    let original = other.as_deref();
    let run = |source: &Path| {
        let name = source.file_stem().unwrap();
        let trivial = !name.to_str().unwrap().starts_with("pp");
        let work = Path::new(env!("CARGO_TARGET_TMPDIR"))
            .join("cases")
            .join(name);
        fs::create_dir_all(&work).unwrap();
        let text = fs::read_to_string(source).unwrap().replace("\r\n", "\n");
        let text = format!("\n{text}");
        let cases: Vec<_> = text.split("\n;;;;").skip(1).collect();
        let debug = name.to_str().unwrap().starts_with("debug");
        let results: Vec<String> = std::thread::scope(|scope| {
            // The original runs in one directory here, so only one at a time.
            let parts = if debug && original.is_some() { 1 } else { 4 };
            let parts = cases.chunks(cases.len().div_ceil(parts)).enumerate();
            let threads: Vec<_> = parts
                .map(|(number, part)| {
                    let dir = work.join(number.to_string());
                    fs::create_dir_all(&dir).unwrap();
                    let run = move |case: &&str| {
                        let (options, text) = case.split_once('\n').unwrap_or((case, ""));
                        if debug {
                            let text = format!("{text}\n");
                            return run_debug_case(original, options.trim(), &text);
                        }
                        run_case(
                            original,
                            &dir,
                            trivial,
                            options.trim(),
                            &format!("{text}\n"),
                        )
                    };
                    scope.spawn(move || part.iter().map(run).collect::<Vec<_>>())
                })
                .collect();
            threads
                .into_iter()
                .flat_map(|thread| thread.join().unwrap())
                .collect()
        });
        let expected = source.with_extension("txt");
        if update {
            fs::write(expected, results.concat()).unwrap();
            return 0;
        }
        fs::write(work.join("actual.txt"), results.concat()).unwrap();
        let expected = fs::read_to_string(expected).unwrap_or_default();
        let expected = format!("\n{}", expected.replace("\r\n", "\n"));
        let expected: Vec<_> = expected.split("\n;;;;").skip(1).collect();
        assert_eq!(
            expected.len(),
            results.len(),
            "cases of {}",
            source.display()
        );
        let mut failures = 0;
        for (number, (new, old)) in results.iter().zip(expected).enumerate() {
            let new = new.trim_start_matches(";;;;").trim_end();
            if new != old.trim_end() {
                failures += 1;
                if failures <= 5 {
                    eprintln!(
                        "{} case {number}\nnew:{new}\nexpected:{old}",
                        source.display()
                    );
                }
            }
        }
        failures
    };
    let failures: usize = std::thread::scope(|scope| {
        let sources = fs::read_dir(&dir)
            .unwrap()
            .map(|entry| entry.unwrap().path());
        let only = std::env::var("MESSAGES_FILES").ok();
        let chosen = |path: &Path| {
            let name = path.file_stem().unwrap().to_str().unwrap();
            only.as_ref()
                .is_none_or(|only| only.split(',').any(|file| file == name))
        };
        let sources = sources.filter(|path| path.extension().is_some_and(|e| e == "asm"));
        let sources = sources.filter(|path| chosen(path));
        let threads: Vec<_> = sources
            .map(|path| scope.spawn(move || run(&path)))
            .collect();
        assert!(!threads.is_empty());
        threads
            .into_iter()
            .map(|thread| thread.join().unwrap())
            .sum()
    });
    assert_eq!(failures, 0);
}

/// Runs the program with an expression that repeats `open` and `close` around a number.
fn nested(open: &str, close: &str, depth: usize, options: &[&str]) -> (Option<i32>, String) {
    let dir = Path::new(env!("CARGO_TARGET_TMPDIR"));
    let test = std::thread::current().name().unwrap().to_string();
    let name = format!("{test}.asm");
    let text = format!(
        "[sectalign {}1{}]\n",
        open.repeat(depth),
        close.repeat(depth)
    );
    fs::write(dir.join(&name), text).unwrap();
    let result = Command::new(env!("CARGO_BIN_EXE_nasm"))
        .current_dir(dir)
        .env_remove("NASMENV")
        .args(["-a", "-f", "bin", "-o", &format!("{test}.bin")])
        .args(options)
        .arg(&name)
        .output()
        .unwrap();
    let messages = String::from_utf8_lossy(&result.stderr).trim().to_string();
    let messages = messages.replace(&format!("{name}:1: error: "), "");
    (result.status.code(), messages)
}

#[test]
fn response_file_without_name() {
    let (messages, code, _, _) = run_library(&["nasm", "@", "case.asm"], "");
    let messages = String::from_utf8(messages).unwrap();
    assert_eq!((messages.contains(": "), code), (false, 255), "{messages}");
}

#[test]
fn nested_expressions() {
    assert_eq!(nested("(", ")", 1000, &[]), (Some(0), String::new()));
}

#[test]
#[ignore = "heavy"]
fn deeply_nested_expressions() {
    let long = (Some(1), "expression too long".to_string());
    // The deepest expression that the default limit allows, then one more.
    assert_eq!(nested("(", ")", 8191, &[]), (Some(0), String::new()));
    assert_eq!(nested("(", ")", 8192, &[]), long);

    let shapes = [
        ("(", ")"),
        ("+", ""),
        ("-", ""),
        ("~", ""),
        ("seg ", ""),
        ("__?ilog2e?__ ", ""),
        ("1 ? 1 : ", ""),
        ("1 ? ", " : 1"),
        ("1||1^^1&&1==1|1^1&1<<1+1*(", ")"),
    ];
    for (open, close) in shapes {
        let options = ["--limit-eval", "unlimited"];
        let result = nested(open, close, 200_000, &options);
        assert_eq!(result, long, "{open}");
    }
}

/// Deep or long sources have to end with a normal exit code.
#[test]
#[ignore = "heavy"]
fn deep_macros() {
    let dir = Path::new(env!("CARGO_TARGET_TMPDIR"));
    let chain = |count: usize, link: fn(usize) -> String| (1..count).map(link).collect::<String>();
    let repeat = |open: &str, close: &str, count: usize| {
        format!("{}1{}", open.repeat(count), close.repeat(count))
    };
    let macros = chain(20_000, |i| format!("%define a{i} a{}\n", i - 1));
    let functions = chain(20_000, |i| format!("%define a{i}(x) a{}(x)\n", i - 1));
    let multi = chain(20_000, |i| {
        format!("%macro m{i} 0\n m{}\n%endmacro\n", i - 1)
    });
    // The memory for nested `%eval` and `%rep` grows with the square of the depth.
    let sources = [
        ("chain", format!("%define a0 1\n{macros} db a19999\n")),
        (
            "calls",
            format!("%define a0(x) x\n{functions} db a19999(1)\n"),
        ),
        (
            "multi",
            format!("%macro m0 0\n db 1\n%endmacro\n{multi} m19999\n"),
        ),
        (
            "raised",
            format!("%pragma limit macro-levels 1000000\n%define a0 1\n{macros} db a19999\n"),
        ),
        ("eval", format!(" db {}\n", repeat("%eval(", ")", 2_000))),
        ("indirect", format!(" db {}\n", repeat("%[", "]", 12_000))),
        (
            "braces",
            format!(
                "%macro m 1\n db %1\n%endmacro\n m {}\n",
                repeat("{", "}", 50_000)
            ),
        ),
        (
            "if",
            format!("{}{}", "%if 1\n".repeat(50_000), "%endif\n".repeat(50_000)),
        ),
        ("rep", "%rep 1000000\n%endrep\n".to_string()),
        (
            "reps",
            format!(
                "{} db 1\n{}",
                "%rep 1\n".repeat(2_000),
                "%endrep\n".repeat(2_000)
            ),
        ),
        ("include", "%include 'deep-include.asm'\n".to_string()),
    ];
    let mut failures = 0;
    for (name, source) in sources {
        let file = format!("deep-{name}.asm");
        fs::write(dir.join(&file), source).unwrap();
        let start = std::time::Instant::now();
        let result = Command::new(env!("CARGO_BIN_EXE_nasm"))
            .current_dir(dir)
            .env_remove("NASMENV")
            .args(["-f", "bin", "-o", "deep.bin", &file])
            .output()
            .unwrap();
        let messages = String::from_utf8_lossy(&result.stderr);
        let first: String = messages.chars().take(200).collect();
        let (code, time) = (result.status.code(), start.elapsed().as_secs_f32());
        eprintln!("{name}: {code:?} in {time:.1} s, {first}");
        // The limit finds hangs. Slow CI machines need more than a minute for `reps`.
        if !matches!(code, Some(0 | 1)) || time > 180.0 {
            failures += 1;
        }
    }
    assert_eq!(failures, 0);
}
