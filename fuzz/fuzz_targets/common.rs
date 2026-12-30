//! What the targets share. A session gets its files from memory and has a small budget.
//!
//! An input starts with one file, and a line `;;;+ NAME` starts another one, as in the sources of
//! `crates/nasm-oxide/tests/cases`. `seeds.py` writes the first inputs.

// No target uses all of it.
#![allow(dead_code)]

use nasm_oxide::{run_with, Budget, Host};
use std::alloc::{GlobalAlloc, Layout, System};
use std::collections::BTreeMap;
use std::io;
use std::sync::atomic::{AtomicUsize, Ordering::Relaxed};
use std::sync::Arc;

pub const MEMORY: u64 = 16 << 20;
pub const STEPS: u64 = 1_000_000;

/// What a session may use on top of ten times its memory limit. The tables and the messages are
/// in it.
const SPARE: u64 = 64 << 20;

/// Counts the memory of the program.
struct Counter;

static NOW: AtomicUsize = AtomicUsize::new(0);
static PEAK: AtomicUsize = AtomicUsize::new(0);

// SAFETY: every call goes to the allocator of the system with the same arguments.
unsafe impl GlobalAlloc for Counter {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        let before = NOW.fetch_add(layout.size(), Relaxed);
        PEAK.fetch_max(before.saturating_add(layout.size()), Relaxed);
        System.alloc(layout)
    }

    unsafe fn dealloc(&self, place: *mut u8, layout: Layout) {
        NOW.fetch_sub(layout.size(), Relaxed);
        System.dealloc(place, layout);
    }
}

#[global_allocator]
static ALLOCATOR: Counter = Counter;

pub type Files = BTreeMap<Vec<u8>, Arc<[u8]>>;

/// All that a session leaves behind.
#[derive(Clone, Default, PartialEq)]
pub struct Outcome {
    pub code: u8,
    pub files: Files,
    pub stdout: Vec<u8>,
    pub stderr: Vec<u8>,
}

impl Host for Outcome {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        let file = self.files.get(path);
        file.cloned().ok_or(io::ErrorKind::NotFound.into())
    }

    fn read_limited(&mut self, path: &[u8], limit: u64) -> io::Result<Arc<[u8]>> {
        let file = self.read(path)?;
        let limit = usize::try_from(limit).unwrap_or(usize::MAX);
        Ok(file.get(..limit).map_or(file.clone(), Arc::from))
    }

    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        self.files.insert(path.to_vec(), contents.into());
        Ok(())
    }

    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
        let file = self.files.remove(path);
        file.map(drop).ok_or(io::ErrorKind::NotFound.into())
    }

    /// A file can set the only variable that the assembler reads for its options.
    fn getenv(&mut self, name: &[u8]) -> Option<Vec<u8>> {
        let file = self.files.get(name).filter(|_| name == b"NASMENV");
        file.map(|text| text.to_vec())
    }

    fn stdout(&mut self, text: &[u8]) {
        self.stdout.extend_from_slice(text);
    }

    fn stderr(&mut self, text: &[u8]) {
        self.stderr.extend_from_slice(text);
    }

    fn now(&mut self) -> Option<(i64, i64)> {
        Some((1_700_000_000, 0))
    }

    fn modified(&mut self, _path: &[u8]) -> Option<(i64, i64)> {
        self.now()
    }

    fn windows_paths(&self) -> bool {
        false
    }
}

pub fn budget(memory: u64, steps: u64) -> Budget {
    let mut budget = Budget::default();
    budget.memory = memory;
    budget.steps = steps;
    budget
}

/// The first file of an input under this name, and the others.
pub fn files(first: &str, input: &[u8]) -> Files {
    const NEXT: &[u8] = b"\n;;;+ ";
    let mut files = Files::new();
    let mut name = first.as_bytes();
    let mut rest = input;
    loop {
        let end = rest.windows(NEXT.len()).position(|part| part == NEXT);
        let text = &rest[..end.unwrap_or(rest.len())];
        files.entry(name.to_vec()).or_insert(text.into());
        let Some(end) = end else {
            return files;
        };
        rest = &rest[end + NEXT.len()..];
        let line = rest.iter().position(|byte| *byte == b'\n');
        name = &rest[..line.unwrap_or(rest.len())];
        rest = &rest[line.map_or(rest.len(), |line| line + 1)..];
    }
}

/// One session, whose memory has to stay below the promise in `.github/SECURITY.md`.
pub fn session(args: &[Vec<u8>], files: &Files, budget: &Budget) -> Outcome {
    let mut host = Outcome {
        files: files.clone(),
        ..Outcome::default()
    };
    let before = NOW.load(Relaxed);
    PEAK.store(before, Relaxed);
    host.code = run_with(args, &mut host, budget);
    let used = PEAK.load(Relaxed).saturating_sub(before) as u64;
    let most = budget.memory * 10 + SPARE;
    assert!(used <= most, "the session used {used} bytes of memory");
    host
}

/// Two sessions, which have to end in the same way.
pub fn check(args: &[Vec<u8>], files: &Files) -> Outcome {
    let budget = budget(MEMORY, STEPS);
    let first = session(args, files, &budget);
    let second = session(args, files, &budget);
    assert!(first == second, "the second session differs");
    first
}

pub fn words(text: &str) -> Vec<Vec<u8>> {
    let words = text.split_whitespace();
    words.map(|word| word.as_bytes().to_vec()).collect()
}
