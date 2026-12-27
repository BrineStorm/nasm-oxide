//! With debug assertions the preprocessor checks that nothing uses a token after its end. Here
//! every function and directive gets arguments with macros that are empty.

use nasm_oxide::{Budget, Host, run_with};
use std::fmt::Write;
use std::io;
use std::panic::AssertUnwindSafe;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};

/// Every file exists. The flag is set when the file `end` is read.
struct AnyHost<'a>(&'a str, &'a AtomicBool);

impl Host for AnyHost<'_> {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        self.1.fetch_or(path == b"end", Ordering::Relaxed);
        let source = if path == b"a.asm" { self.0 } else { "db 1\n" };
        Ok(source.as_bytes().into())
    }

    fn write(&mut self, _path: &[u8], _contents: &[u8]) -> io::Result<()> {
        Ok(())
    }

    fn remove(&mut self, _path: &[u8]) -> io::Result<()> {
        Ok(())
    }

    fn getenv(&mut self, _name: &[u8]) -> Option<Vec<u8>> {
        None
    }

    fn stdout(&mut self, _text: &[u8]) {}

    fn stderr(&mut self, _text: &[u8]) {}

    fn canonical(&mut self, path: &[u8]) -> Vec<u8> {
        path.to_vec()
    }

    fn windows_paths(&self) -> bool {
        false
    }
}

const NAMES: &str = "\
%define e
%define f(x) x
%define g(x)
%define h(=x, &y, !z, w+) x y z w
%define s 'ab'
";

const ARGUMENTS: [&str; 16] = [
    "",
    "e",
    "'ab'",
    "1",
    "x",
    ",",
    "f(e)",
    "g(1)",
    "%[e]",
    "%[s]",
    "s",
    "{e}",
    "f( e 'ab')",
    "h(e,e 1,,e)",
    "%?",
    "%str(e)",
];

const FUNCTIONS: &str = "abs chr count depend eval hs2b map null pathsearch realpath selbits str \
    strcat strlen tok hex sel cond num substr ord b2hs limit env findi find is isn isctx isdef \
    isdefalias isdifi isdirective isempty isenv isfile isid isidn isidni ismacro isnum isstr \
    istoken isusable isusing";

const DIRECTIVES: &str = "aliases arg assign clear defalias define defstr deftok depend error \
    exitmacro exitrep iassign idefalias idefine idefstr ideftok include ipathsearch istrcat \
    istrlen isubstr ixdefine line local note null pathsearch pop pragma push repl require rotate \
    stacksize strcat strlen substr undef undefalias unimacro unmacro use warning xdefine";

const CONDITIONS: &str = "if ifn ifctx ifdef ifdefalias ifdifi ifdirective ifempty ifenv iffile \
    ifid ifidn ifidni ifmacro ifnum ifstr iftoken ifusable ifusing";

/// Whether nothing uses a token after its end, and whether all lines were read.
fn passes(source: &str) -> (bool, bool) {
    let source = format!("{source}%include 'end'\n");
    let mut budget = Budget::default();
    budget.steps = 1_000_000;
    let end = AtomicBool::new(false);
    let args = ["nasm", "-w-all", "-o", "a.out", "a.asm"];
    let args: Vec<_> = args.iter().map(|arg| arg.as_bytes().to_vec()).collect();
    let run = || run_with(&args, &mut AnyHost(&source, &end), &budget);
    let passed = std::panic::catch_unwind(AssertUnwindSafe(run)).is_ok_and(|code| code < 4);
    (passed, end.load(Ordering::Relaxed))
}

fn lists() -> Vec<String> {
    let mut lists = Vec::new();
    for first in ARGUMENTS {
        for second in ARGUMENTS {
            for join in ["", " ", ",", " , e "] {
                lists.push(format!("{first}{join}{second}"));
            }
        }
    }
    lists.sort_unstable();
    lists.dedup();
    lists
}

/// Assembles one source for all lists, and one for each of them if that ends early.
fn check(lists: &[String], lines: impl Fn(&str) -> String, failed: &mut String) {
    let one = |list: &String| format!("{NAMES}{}", lines(list));
    if passes(&lists.iter().map(one).collect::<String>()) == (true, true) {
        return;
    }
    let found = lists.iter().filter(|list| !passes(&one(list)).0);
    let found: Vec<_> = found.map(|list| lines(list)).collect();
    if let Some(first) = found.first() {
        writeln!(failed, "{} of {}, {first:?}", found.len(), lists.len()).unwrap();
    }
}

#[test]
fn functions() {
    let (lists, mut failed) = (lists(), String::new());
    for name in FUNCTIONS.split_whitespace() {
        check(&lists, |list| format!("db %{name}({list})\n"), &mut failed);
        check(
            &lists,
            |list| format!("%xdefine r %{name}({list}) e\ndb r\n"),
            &mut failed,
        );
    }
    assert!(failed.is_empty(), "{failed}");
}

#[test]
fn directives() {
    let (lists, mut failed) = (lists(), String::new());
    for name in DIRECTIVES.split_whitespace() {
        check(&lists, |list| format!("%{name} {list}\n"), &mut failed);
        check(
            &lists,
            |list| format!("%{name} n {list}\ndb n\n"),
            &mut failed,
        );
        check(
            &lists,
            |list| format!("%{name} n(a,b) {list}\ndb n(e,e 1)\n"),
            &mut failed,
        );
    }
    for name in CONDITIONS.split_whitespace() {
        check(
            &lists,
            |list| format!("%{name} {list}\n%el{name} {list}\n%endif\n"),
            &mut failed,
        );
    }
    assert!(failed.is_empty(), "{failed}");
}

#[test]
fn macros() {
    let (lists, mut failed) = (lists(), String::new());
    let body =
        "db %1, %{2}, %{-1}\n%rotate 1\ndb %{1:2}, %{-1:1}, %{1:-1}, %0\n%{1}%+%2: %00 nop\n";
    check(
        &lists,
        |list| format!("%macro m 0-*\n{body}%endmacro\nm {list}\nl: m {list}\n%unmacro m 0-*\n"),
        &mut failed,
    );
    check(
        &lists,
        |list| format!("%macro m 1-3+.nolist {list}\n{body}%endmacro\nm e\n%unmacro m 1-3+\n"),
        &mut failed,
    );
    check(
        &lists,
        |list| format!("%macro {list}\n%endmacro\n"),
        &mut failed,
    );
    check(
        &lists,
        |list| format!("%rep {list}\ndb e\n%exitrep\n%endrep\n"),
        &mut failed,
    );
    check(&lists, |list| format!("{list}\n"), &mut failed);
    check(&lists, |list| format!("times 2 db {list}\n"), &mut failed);
    check(
        &lists,
        |list| format!("%push {list}\n%define %$a {list}\ndb %$a\n%pop\n"),
        &mut failed,
    );
    assert!(failed.is_empty(), "{failed}");
}
