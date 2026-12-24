//! Runs the `travis` tests of the original against the program, by the rules
//! of its `nasm-t.py`.
//!
//! `tests/PASSING.txt` lists the tests that pass, and a listed test that fails
//! breaks the run. The environment controls the run.
//!
//! - `TRAVIS=avx` runs the tests whose names start with the text.
//! - `TRAVIS_SHOW=5` sets the number of failures to print.
//! - `TRAVIS_UPDATE=1` adds the new passing tests to the list.
//! - `TRAVIS_NASM=path` checks another program, such as the original. Then
//!   every test has to pass, except those that the original marks.

mod json;

use json::Json;
use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::io::{Read, Write as _};
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::sync::Mutex;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::thread;
use std::time::{Duration, Instant};

/// A test that runs longer than this is in an endless loop.
const TIME_LIMIT: Duration = Duration::from_secs(30);

/// Exit code of everything that is not ported, `NOT_PORTED` in the program.
const NOT_PORTED: i32 = 99;

/// Where the tests are, relative to the working directory. The expected
/// messages contain this path.
const DIR: &str = "./travis/test";

#[derive(Debug)]
struct Test {
    /// The name of the descriptor file, with a number if it has several tests.
    name: String,
    format: Option<String>,
    options: Vec<String>,
    source: Option<String>,
    environment: Vec<(String, String)>,
    /// The original does not run this test.
    disabled: bool,
    /// The run has to fail with exit code 1.
    fails: bool,
    /// The original accepts any result of this test.
    any_result: bool,
    targets: Vec<Target>,
}

#[derive(Debug)]
enum Target {
    Output { file: String, expected: String },
    Stdout { expected: String, hide_date: bool },
    Stderr { expected: String },
}

fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn originals() -> PathBuf {
    let path = root().join("upstream/nasm/travis/test");
    assert!(path.is_dir(), "run maint/fetch-upstream.sh first");
    path
}

/// Prints even when the test passes, which `eprintln!` does not.
fn report(text: &str) {
    let _ = writeln!(std::io::stderr(), "{text}");
}

fn words(text: &str) -> impl Iterator<Item = String> {
    text.split(' ').map(str::to_string)
}

fn target(json: &Json) -> Target {
    let text = |key| json.get(key).map(|value| value.text().to_string());
    let hide_date = json.get("filter").map(|filter| {
        // The only filter of the original, so there is no need for regular expressions.
        assert_eq!(filter.get("match").unwrap().text(), r"(compiled on )\S.*$");
        assert_eq!(filter.get("subst").unwrap().text(), r"\1?");
    });
    let hide_date = hide_date.is_some();
    if let Some(file) = text("output") {
        assert!(!hide_date);
        let expected = text("match").unwrap_or_else(|| format!("{file}.t"));
        Target::Output { file, expected }
    } else if let Some(expected) = text("stdout") {
        Target::Stdout {
            expected,
            hide_date,
        }
    } else {
        assert!(!hide_date);
        let expected = text("stderr").expect("the target has a kind");
        Target::Stderr { expected }
    }
}

/// Reads one descriptor. `template` supplies the keys that `own` does not have.
fn test(name: String, own: &Json, template: Option<&Json>) -> Option<Test> {
    let get = |key| own.get(key).or_else(|| template?.get(key));
    let text = |key| get(key).map(|value| value.text().to_string());
    // The original ignores entries without a description, they are only templates.
    if text("description").unwrap_or_default().is_empty() {
        return None;
    }
    let targets = get("target").map(Json::list).unwrap_or_default();
    let mut options: Vec<String> = text("option").iter().flat_map(|o| words(o)).collect();
    for target in targets {
        options.extend(target.get("option").iter().flat_map(|o| words(o.text())));
    }
    let environment = get("environ").map(Json::list).unwrap_or_default();
    let environment = environment.iter().map(|entry| {
        let (key, value) = entry.text().split_once('=').expect("a value");
        (key.to_string(), value.to_string())
    });
    let error = text("error");
    Some(Test {
        name,
        format: text("format"),
        options,
        source: text("source"),
        environment: environment.collect(),
        disabled: get("disable").is_some(),
        fails: error.as_deref() == Some("expected"),
        any_result: error.as_deref() == Some("over"),
        targets: targets.iter().map(target).collect(),
    })
}

fn tests_of_file(path: &Path) -> Vec<Test> {
    let name = path.file_stem().unwrap().to_str().unwrap();
    let json = json::parse(&String::from_utf8_lossy(&fs::read(path).unwrap()));
    let Json::List(entries) = &json else {
        return test(name.to_string(), &json, None).into_iter().collect();
    };
    let templates: BTreeMap<&str, &Json> = entries
        .iter()
        .filter_map(|entry| Some((entry.get("id")?.text(), entry)))
        .collect();
    let tests = entries.iter().enumerate().filter_map(|(index, entry)| {
        let template = entry.get("ref").and_then(|id| templates.get(id.text()));
        test(format!("{name}.{}", index + 1), entry, template.copied())
    });
    tests.collect()
}

/// The tests by descriptor file. Tests of one file can write the same output.
fn all_tests() -> Vec<Vec<Test>> {
    let entries = fs::read_dir(originals()).unwrap();
    let mut files: Vec<PathBuf> = entries.map(|entry| entry.unwrap().path()).collect();
    files.retain(|path| path.extension().is_some_and(|e| e == "json"));
    files.sort();
    let groups: Vec<Vec<Test>> = files.iter().map(|path| tests_of_file(path)).collect();

    let mut owners = BTreeMap::new();
    for (index, test) in groups
        .iter()
        .enumerate()
        .flat_map(|(i, g)| g.iter().map(move |t| (i, t)))
    {
        for target in &test.targets {
            if let Target::Output { file, .. } = target {
                let owner = *owners.entry(file).or_insert(index);
                assert_eq!(owner, index, "two descriptor files write {file}");
            }
        }
    }
    groups
}

/// Copies the tests of the original, since the outputs go next to the sources.
fn prepare(work: &Path) {
    let dir = work.join(DIR);
    fs::create_dir_all(&dir).unwrap();
    for entry in fs::read_dir(originals()).unwrap() {
        let path = entry.unwrap().path();
        fs::copy(&path, dir.join(path.file_name().unwrap())).unwrap();
    }
    // The only file outside the tests that they include.
    fs::create_dir_all(work.join("misc")).unwrap();
    let macros = root().join("upstream/nasm/misc/exebin.mac");
    fs::copy(macros, work.join("misc/exebin.mac")).unwrap();
}

struct Finished {
    stdout: Vec<u8>,
    stderr: Vec<u8>,
}

fn read_all(mut stream: impl Read) -> Vec<u8> {
    let mut data = Vec::new();
    stream.read_to_end(&mut data).expect("the pipe works");
    data
}

fn assemble(program: &Path, work: &Path, test: &Test, output: &str) -> Result<Finished, String> {
    let mut command = Command::new(program);
    if let Some(format) = &test.format {
        command.args(["-f", format]);
    }
    command.args(&test.options);
    let listing = format!("{output}.lst");
    command.args(["-o", output, "-L+", "-l", &listing]);
    if let Some(source) = &test.source {
        command.arg(format!("{DIR}/{source}"));
    }
    let mut child = command
        .current_dir(work)
        .env("NASMENV", "--reproducible")
        .envs(test.environment.iter().map(|(key, value)| (key, value)))
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .map_err(|e| format!("cannot start the program: {e}"))?;
    let (stdout, stderr) = (child.stdout.take().unwrap(), child.stderr.take().unwrap());
    let start = Instant::now();
    let (status, stdout, stderr) = thread::scope(|scope| {
        let stdout = scope.spawn(|| read_all(stdout));
        let stderr = scope.spawn(|| read_all(stderr));
        let status = loop {
            if let Some(status) = child.try_wait().expect("the program can be watched") {
                break Some(status);
            }
            if start.elapsed() > TIME_LIMIT {
                child.kill().expect("the program can be stopped");
                child.wait().expect("the program ends");
                break None;
            }
            thread::sleep(Duration::from_millis(2));
        };
        (status, stdout.join().unwrap(), stderr.join().unwrap())
    });
    let status = status.ok_or("does not end")?;
    if status.code() == Some(NOT_PORTED) {
        return Err("not ported".to_string());
    }
    if status.code() != Some(i32::from(test.fails)) {
        let stderr = stderr.escape_ascii();
        return Err(format!("{status}, stderr \"{stderr}\""));
    }
    Ok(Finished { stdout, stderr })
}

/// Describes the first line that differs.
fn compare_text(what: &str, expected: &[u8], actual: &[u8]) -> Result<(), String> {
    let mut want = expected.split_inclusive(|&b| b == b'\n');
    let mut have = actual.split_inclusive(|&b| b == b'\n');
    let mut number = 1;
    loop {
        let (a, b) = (want.next(), have.next());
        if a.is_none() && b.is_none() {
            return Ok(());
        }
        if a != b {
            let show = |line: Option<&[u8]>| {
                line.map_or("end of output".to_string(), |line| {
                    format!("\"{}\"", line.escape_ascii())
                })
            };
            let (a, b) = (show(a), show(b));
            return Err(format!("{what}, line {number}\n    want {a}\n    have {b}"));
        }
        number += 1;
    }
}

/// Describes the first byte that differs.
fn compare_bytes(what: &str, expected: &[u8], actual: &[u8]) -> Result<(), String> {
    if expected == actual {
        return Ok(());
    }
    let same = expected.iter().zip(actual).take_while(|(a, b)| a == b);
    let at = same.count();
    let show = |data: &[u8]| {
        let line = data[at..].iter().take(16);
        line.map(|b| format!(" {b:02x}")).collect::<String>()
    };
    Err(format!(
        "{what}, offset {at:#x}, {} bytes instead of {}\n    want{}\n    have{}",
        actual.len(),
        expected.len(),
        show(expected),
        show(actual)
    ))
}

/// Replaces the date in every line as the filter of the original does.
fn hide_dates(text: &[u8]) -> Vec<u8> {
    let text = String::from_utf8_lossy(text);
    let lines = text
        .split('\n')
        .map(|line| match line.split_once("compiled on ") {
            Some((start, date)) if date.starts_with(|c: char| !c.is_whitespace()) => {
                format!("{start}compiled on ?")
            }
            _ => line.to_string(),
        });
    lines.collect::<Vec<_>>().join("\n").into_bytes()
}

fn run(program: &Path, work: &Path, test: &Test) -> Result<(), String> {
    let mut output = format!("{DIR}/{}.out", test.name);
    for target in &test.targets {
        if let Target::Output { file, .. } = target {
            output = format!("{DIR}/{file}");
        }
    }
    // Without this an output of the previous run could pass.
    let outputs = test.targets.iter().filter_map(|target| match target {
        Target::Output { file, .. } => Some(format!("{DIR}/{file}")),
        _ => None,
    });
    for file in outputs.chain([output.clone()]) {
        match fs::remove_file(work.join(&file)) {
            Err(e) if e.kind() != std::io::ErrorKind::NotFound => {
                return Err(format!("cannot remove {file}: {e}"));
            }
            _ => {}
        }
    }
    let mut finished = assemble(program, work, test, &output)?;
    if cfg!(windows) {
        // The original writes text through the C library, which adds these.
        for text in [&mut finished.stdout, &mut finished.stderr] {
            let next = text.iter().skip(1).copied().chain([0]);
            let pairs = text.iter().copied().zip(next);
            let kept = pairs.filter(|pair| *pair != (b'\r', b'\n'));
            *text = kept.map(|(byte, _)| byte).collect();
        }
    }
    let expected = |name: &str| {
        if name == "_version.stdout" {
            // The makefile of the original writes this file.
            let version = fs::read_to_string(root().join("upstream/nasm/version")).unwrap();
            let text = format!("NASM version {} compiled on ?\n", version.trim_end());
            return Ok(text.into_bytes());
        }
        let path = originals().join(name);
        fs::read(path).map_err(|e| format!("{name}: {e}"))
    };
    for target in &test.targets {
        match target {
            Target::Output { .. } if test.fails => {}
            Target::Output {
                file,
                expected: name,
            } => {
                let actual = fs::read(work.join(DIR).join(file));
                let actual = actual.map_err(|e| format!("{file}: {e}"))?;
                compare_bytes(file, &expected(name)?, &actual)?;
            }
            Target::Stdout {
                expected: name,
                hide_date,
            } => {
                let mut actual = std::mem::take(&mut finished.stdout);
                if *hide_date {
                    actual = hide_dates(&actual);
                }
                compare_text("stdout", &expected(name)?, &actual)?;
            }
            Target::Stderr { expected: name } => {
                let actual = std::mem::take(&mut finished.stderr);
                compare_text("stderr", &expected(name)?, &actual)?;
            }
        }
    }
    compare_text("stdout", b"", &finished.stdout)?;
    compare_text("stderr", b"", &finished.stderr)
}

/// Runs the groups on several threads and returns the results in order.
fn run_all(program: &Path, work: &Path, groups: &[Vec<Test>]) -> Vec<Result<(), String>> {
    let threads = std::env::var("RUST_TEST_THREADS")
        .ok()
        .and_then(|n| n.parse().ok())
        .or_else(|| thread::available_parallelism().ok().map(usize::from))
        .unwrap_or(1)
        .max(1);
    let next = AtomicUsize::new(0);
    let results = Mutex::new(vec![Vec::new(); groups.len()]);
    thread::scope(|scope| {
        for _ in 0..threads {
            scope.spawn(|| {
                while let Some(index) = Some(next.fetch_add(1, Ordering::Relaxed))
                    && let Some(group) = groups.get(index)
                {
                    let group = group.iter().map(|test| run(program, work, test));
                    let group = group.collect();
                    results.lock().unwrap()[index] = group;
                }
            });
        }
    });
    results
        .into_inner()
        .unwrap()
        .into_iter()
        .flatten()
        .collect()
}

/// Prints how many tests pass by output format.
fn print_table(tests: &[&Test], results: &[Result<(), String>]) {
    let mut groups: BTreeMap<&str, (usize, usize)> = BTreeMap::new();
    let mut total = (0, 0);
    for (test, result) in tests.iter().zip(results) {
        let format = test.format.as_deref().unwrap_or("no format");
        for cell in [groups.entry(format).or_default(), &mut total] {
            cell.0 += usize::from(result.is_ok());
            cell.1 += 1;
        }
    }
    let mut text = String::new();
    for (group, cell) in groups.into_iter().chain([("total", total)]) {
        text += &format!("\n{group:12}{:>4} of {:>3}", cell.0, cell.1);
    }
    report(&text);
}

#[test]
fn travis() {
    let var = |name| std::env::var(name).unwrap_or_default();
    let other = std::env::var_os("TRAVIS_NASM").map(PathBuf::from);
    let program = other.clone();
    let program = program.unwrap_or_else(|| env!("CARGO_BIN_EXE_nasm").into());
    let work = Path::new(env!("CARGO_TARGET_TMPDIR")).join("travis-work");
    prepare(&work);

    let mut groups = all_tests();
    let list = root().join("tests/PASSING.txt");
    let text = fs::read_to_string(&list).unwrap();
    let mut passing: BTreeSet<String> = text.lines().map(str::to_string).collect();
    let known: BTreeSet<String> = groups.iter().flatten().map(|t| t.name.clone()).collect();
    let unknown: Vec<_> = passing.difference(&known).collect();
    assert!(
        unknown.is_empty(),
        "unknown tests in PASSING.txt: {unknown:?}"
    );

    let prefix = var("TRAVIS");
    for group in &mut groups {
        group.retain(|test| !test.disabled && test.name.starts_with(&prefix));
    }
    let results = run_all(&program, &work, &groups);
    let tests: Vec<&Test> = groups.iter().flatten().collect();
    assert!(!tests.is_empty(), "no test matches the filter");
    print_table(&tests, &results);

    // Lost tests are more important than those that never passed.
    let must_pass = |test: &Test| match other {
        Some(_) => !test.any_result,
        None => passing.contains(&test.name),
    };
    let mut failed: Vec<(bool, &str, &String)> = tests
        .iter()
        .zip(&results)
        .filter_map(|(test, result)| {
            let error = result.as_ref().err()?;
            Some((!must_pass(test), test.name.as_str(), error))
        })
        .collect();
    failed.sort_by_key(|f| f.0);
    let lost = failed.iter().filter(|f| !f.0).count();
    let show = var("TRAVIS_SHOW").parse().unwrap_or(5);
    for (new, name, error) in failed.iter().take(show) {
        let mark = if *new { "" } else { "LOST " };
        report(&format!("{mark}{name}: {error}"));
    }
    assert_eq!(lost, 0, "tests that have to pass fail");
    if other.is_some() {
        return;
    }

    let before = passing.len();
    let passed = tests.iter().zip(&results).filter(|(_, r)| r.is_ok());
    passing.extend(passed.map(|(test, _)| test.name.clone()));
    let grown = passing.len() - before;
    if grown > 0 && var("TRAVIS_UPDATE") == "1" {
        let text: String = passing.iter().map(|name| format!("{name}\n")).collect();
        fs::write(&list, text).unwrap();
        report(&format!("{grown} tests added to PASSING.txt"));
    } else if grown > 0 {
        report(&format!(
            "{grown} new tests pass, TRAVIS_UPDATE=1 adds them"
        ));
    }
}
