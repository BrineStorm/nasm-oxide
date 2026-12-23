//! Compares the messages for the sources in `tests/messages` with those of the original.
//!
//! The first line of a source may have options after `; options:`. The sources in `tests/cases`
//! consist of small sources, each after a line with `;;;;` and its options. Their listing and
//! output are compared too. A line `;;;+ NAME` starts another file for the source to include. The
//! files with names that start with `pp` go through the preprocessor. The environment controls the run.
//!
//! - `MESSAGES_NASM=path` checks another program, such as the original.
//! - `MESSAGES_UPDATE=1` writes the expected messages. Only the original may do it.

use std::fs;
use std::path::Path;
use std::process::Command;

#[test]
fn messages() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/messages");
    let other = std::env::var("MESSAGES_NASM").ok();
    let update = std::env::var_os("MESSAGES_UPDATE").is_some();
    assert!(!update || other.is_some(), "the original has to write them");
    let program = other.as_deref().unwrap_or(env!("CARGO_BIN_EXE_nasm"));
    let out = Path::new(env!("CARGO_TARGET_TMPDIR")).join("messages.bin");

    let mut sources: Vec<_> = fs::read_dir(&dir)
        .unwrap()
        .map(|entry| entry.unwrap().path())
        .filter(|path| path.extension().is_some_and(|extension| extension == "asm"))
        .collect();
    sources.sort();
    assert!(!sources.is_empty());

    let mut failures = 0;
    for source in sources {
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
        let messages = String::from_utf8_lossy(&result.stderr).replace("\r\n", "\n");
        let code = result.status.code().unwrap_or(-1);
        let messages = format!("{messages}exit code {code}\n");
        let expected = source.with_extension("txt");
        if update {
            fs::write(expected, messages).unwrap();
            continue;
        }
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

/// Assembles one source and shows all that came out of it.
fn run_case(program: &str, dir: &Path, trivial: bool, options: &str, source: &str) -> String {
    for name in ["case.bin", "case.lst"] {
        let _ = fs::remove_file(dir.join(name));
    }
    let mut files = source.split("\n;;;+ ");
    fs::write(dir.join("case.asm"), files.next().unwrap()).unwrap();
    let included: Vec<_> = files.map(|file| file.split_once('\n').unwrap()).collect();
    for (name, text) in &included {
        fs::write(dir.join(name), text).unwrap();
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
    let mut text = format!(";;;; {options}\n");
    text.push_str(&String::from_utf8_lossy(&result.stderr));
    text.push_str(&String::from_utf8_lossy(&result.stdout));
    text.push_str(&format!(
        "exit code {}\n",
        result.status.code().unwrap_or(-1)
    ));
    if let Ok(listing) = fs::read(dir.join("case.lst")) {
        text.push_str(&String::from_utf8_lossy(&listing));
    }
    let output = fs::read(dir.join("case.bin"));
    if let Ok(output) = &output
        && options.split(' ').any(|option| option == "-E")
    {
        text.push_str(&String::from_utf8_lossy(output));
    } else if let Ok(output) = output {
        text.push_str(&format!("{} bytes\n", output.len()));
        for line in output.chunks(32).take(64) {
            let line: Vec<_> = line.iter().map(|byte| format!("{byte:02x}")).collect();
            text.push_str(&format!("{}\n", line.concat()));
        }
    }
    let lines = text.lines().map(|line| {
        // The digits of the current time become zeros.
        let time = line.contains("%define __?") && (line.contains("DATE") || line.contains("TIME"));
        let digit = |c: char| if c.is_ascii_digit() { '0' } else { c };
        if let Some(start) = line.find("?__ ").filter(|_| time) {
            let (name, value) = line.split_at(start);
            format!("{name}{}\n", value.chars().map(digit).collect::<String>())
        } else {
            format!("{line}\n")
        }
    });
    lines.collect()
}

#[test]
fn cases() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/cases");
    let other = std::env::var("MESSAGES_NASM").ok();
    let update = std::env::var_os("MESSAGES_UPDATE").is_some();
    assert!(!update || other.is_some(), "the original has to write them");
    let program = other.as_deref().unwrap_or(env!("CARGO_BIN_EXE_nasm"));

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
        let results: Vec<String> = std::thread::scope(|scope| {
            let parts = cases.chunks(cases.len().div_ceil(4)).enumerate();
            let threads: Vec<_> = parts
                .map(|(number, part)| {
                    let dir = work.join(number.to_string());
                    fs::create_dir_all(&dir).unwrap();
                    let run = move |case: &&str| {
                        let (options, text) = case.split_once('\n').unwrap_or((case, ""));
                        run_case(program, &dir, trivial, options.trim(), &format!("{text}\n"))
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
        let sources = sources.filter(|path| path.extension().is_some_and(|e| e == "asm"));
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
        if !matches!(code, Some(0 | 1)) || time > 60.0 {
            failures += 1;
        }
    }
    assert_eq!(failures, 0);
}
