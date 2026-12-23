//! Compares the messages for the sources in `tests/messages` with those of the original.
//!
//! The first line of a source may have options after `; options:`. The environment controls
//! the run.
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
