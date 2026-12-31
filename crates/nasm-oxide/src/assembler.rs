//! A call from a source in memory to the bytes.

use crate::session::run_named;
use crate::{Budget, Host};
use std::collections::HashMap;
use std::fmt;
use std::io;
use std::sync::Arc;

const SOURCE: &str = "source.asm";
const OUTPUT: &[u8] = b"output";

/// Assembles sources in memory. The system stays out of it, so a source can include only the files
/// that [`Assembler::file`] adds, and it sees no variables of the environment and no date.
///
/// ```
/// use nasm_oxide::Assembler;
///
/// let program = Assembler::new("bin").assemble("bits 64\nmov eax, 1\nret\n")?;
/// assert_eq!(program.bytes, [0xb8, 1, 0, 0, 0, 0xc3]);
///
/// let error = Assembler::new("bin").assemble("mov eax,\n").unwrap_err();
/// assert_eq!(error.messages[0].line, Some(1));
/// # Ok::<(), nasm_oxide::AssembleError>(())
/// ```
#[derive(Clone, Debug)]
pub struct Assembler {
    args: Vec<Vec<u8>>,
    files: HashMap<Vec<u8>, Arc<[u8]>>,
    budget: Budget,
}

impl Assembler {
    /// Starts with the name of an output format, such as `bin`, `elf64` or `win64`.
    pub fn new(format: &str) -> Assembler {
        let args = ["nasm", "-Xjson", "-o"].map(|arg| arg.as_bytes().to_vec());
        let mut args = Vec::from(args);
        args.push(OUTPUT.to_vec());
        args.push([b"-f", format.as_bytes()].concat());
        Assembler {
            args,
            files: HashMap::new(),
            budget: Budget::default(),
        }
    }

    /// Adds an option of the program `nasm`, such as `-O0` or `-dNAME=1`. An option and its value
    /// may also be two arguments. The names of the source and of the output are already set.
    ///
    /// The option `-Z` moves the messages to a file. If there is an error, they are in
    /// [`AssembleError::messages`] all the same, otherwise the file is in [`Assembled::files`].
    ///
    /// The output has the name `output`, so no option may give that name to another file.
    #[must_use]
    pub fn arg(mut self, arg: impl Into<Vec<u8>>) -> Assembler {
        self.args.push(arg.into());
        self
    }

    /// Adds a file for `%include` and `incbin`. The source has to use the same name, or the rest of
    /// it after a folder from the option `-I`.
    #[must_use]
    pub fn file(mut self, name: impl Into<Vec<u8>>, contents: impl AsRef<[u8]>) -> Assembler {
        self.files.insert(name.into(), contents.as_ref().into());
        self
    }

    /// Replaces the limits on the memory, the steps and the time, which are [`Budget::default`].
    #[must_use]
    pub fn budget(mut self, budget: Budget) -> Assembler {
        self.budget = budget;
        self
    }

    /// Assembles a source. Messages call it `source.asm`.
    pub fn assemble(&self, source: impl AsRef<[u8]>) -> Result<Assembled, AssembleError> {
        let mut args = self.args.clone();
        args.push(SOURCE.into());
        let mut memory = Memory {
            source: source.as_ref().into(),
            files: &self.files,
            written: HashMap::new(),
            first: None,
            opened: false,
            done: false,
            taken: false,
            started: false,
            messages: Vec::new(),
            printed: Vec::new(),
        };
        let (mut code, name) = run_named(&args, &mut memory, &self.budget);
        // With an option such as `-M` the session never opens the output, so the file of the option
        // `-Z` got the name without an error.
        let alone = memory.opened && !memory.taken && name.as_deref() == Some(OUTPUT);
        memory.taken |= alone;
        if code != 0 || alone {
            memory.read_messages();
        }
        if code == 0 && alone {
            code = 1;
            memory.messages.push(Message {
                file: None,
                line: None,
                severity: Severity::Fatal,
                text: "unable to open output file `output'".into(),
                warning: None,
            });
        }
        let Memory {
            mut written,
            mut messages,
            printed,
            ..
        } = memory;
        if code == 0 {
            return Ok(Assembled {
                bytes: written.remove(OUTPUT).unwrap_or_default(),
                messages,
                files: written,
                printed,
            });
        }
        if messages
            .iter()
            .all(|message| message.severity < Severity::Error)
        {
            // The reason has another form, for example after another option `-X`.
            let mut text = String::from_utf8_lossy(&printed).trim_end().to_owned();
            if text.is_empty() {
                text = format!("the session ended with the code {code}");
            }
            messages.push(Message {
                file: None,
                line: None,
                severity: Severity::Fatal,
                text,
                warning: None,
            });
        }
        Err(AssembleError { messages })
    }
}

/// What [`Assembler::assemble`] made from a source.
#[derive(Clone, Debug, PartialEq, Eq)]
#[non_exhaustive]
pub struct Assembled {
    /// The contents of the output file.
    pub bytes: Vec<u8>,
    /// Warnings and other messages that are no errors. With the option `-Z` they are in `files`.
    pub messages: Vec<Message>,
    /// Other files by their names, such as the listing of the option `-l`.
    pub files: HashMap<Vec<u8>, Vec<u8>>,
    /// What the options print apart from the messages, such as the rules of the option `-M`.
    pub printed: Vec<u8>,
}

/// A source or an option has an error.
#[derive(Clone, Debug, PartialEq, Eq)]
#[non_exhaustive]
pub struct AssembleError {
    /// All messages in their order, including the warnings. At least one of them is an error.
    pub messages: Vec<Message>,
}

impl fmt::Display for AssembleError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        for (index, message) in self.messages.iter().enumerate() {
            let separator = if index == 0 { "" } else { "\n" };
            write!(f, "{separator}{message}")?;
        }
        Ok(())
    }
}

impl std::error::Error for AssembleError {}

/// A message of the assembler. It prints like in the program `nasm`.
#[derive(Clone, Debug, PartialEq, Eq)]
#[non_exhaustive]
pub struct Message {
    /// The source, an included file or a name from `%line`. Messages about the options may have
    /// none.
    pub file: Option<String>,
    /// The line, starting from 1, if the message belongs to one.
    pub line: Option<u32>,
    pub severity: Severity,
    pub text: String,
    /// The name of the warning for the options `-w+name` and `-w-name`.
    pub warning: Option<String>,
}

impl fmt::Display for Message {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(self.file.as_deref().unwrap_or("nasm"))?;
        if let Some(line) = self.line {
            write!(f, ":{line}")?;
        }
        write!(f, ": {}: {}", self.severity, self.text)?;
        match &self.warning {
            Some(name) if self.severity >= Severity::Error => write!(f, " [-w+error={name}]"),
            Some(name) => write!(f, " [-w+{name}]"),
            None => Ok(()),
        }
    }
}

/// How bad a [`Message`] is, from the least to the most.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord, Hash)]
#[non_exhaustive]
pub enum Severity {
    /// Explains the message before it.
    Note,
    Debug,
    Info,
    Warning,
    Error,
    /// The assembler stopped here.
    Fatal,
}

impl fmt::Display for Severity {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(match self {
            Severity::Note => "note",
            Severity::Debug => "debug",
            Severity::Info => "info",
            Severity::Warning => "warning",
            Severity::Error => "error",
            Severity::Fatal => "fatal",
        })
    }
}

struct Memory<'a> {
    source: Arc<[u8]>,
    files: &'a HashMap<Vec<u8>, Arc<[u8]>>,
    written: HashMap<Vec<u8>, Vec<u8>>,
    /// The file that the session opened before any other.
    first: Option<Vec<u8>>,
    /// Whether the session has opened a file with the name of the output. It does so only once, and
    /// never with an option such as `-M`, where the rules for `make` cannot take the name either.
    opened: bool,
    /// Whether the output is complete. A file of rules for `make` with the same name comes later.
    done: bool,
    /// Whether the file of the option `-Z` took that name.
    taken: bool,
    /// Whether the session has read the source. Messages before that are about the options.
    started: bool,
    messages: Vec<Message>,
    printed: Vec<u8>,
}

impl Memory<'_> {
    /// Takes the messages from the file of the option `-Z`. The session opens it first. Without
    /// the option the first file is the output.
    fn read_messages(&mut self) {
        let taken = self.taken;
        let name = self.first.take().filter(|name| taken || name != OUTPUT);
        let text = name.and_then(|name| self.written.remove(&name));
        for line in text.unwrap_or_default().split_inclusive(|b| *b == b'\n') {
            self.stderr(line);
        }
    }
}

impl Host for Memory<'_> {
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        let file = if path == SOURCE.as_bytes() {
            self.started = true;
            Some(&self.source)
        } else {
            self.files.get(path)
        };
        file.cloned().ok_or(io::ErrorKind::NotFound.into())
    }

    fn open(&mut self, path: &[u8]) -> io::Result<()> {
        if path == OUTPUT {
            if self.opened {
                // The session opens the output before it reads the source, and other files later.
                self.taken |= !self.started;
                return Err(io::ErrorKind::AlreadyExists.into());
            }
            self.opened = true;
        }
        if self.first.is_none() {
            self.first = Some(path.to_vec());
        }
        self.written.insert(path.to_vec(), Vec::new());
        Ok(())
    }

    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        if path == OUTPUT && (!self.opened || std::mem::replace(&mut self.done, true)) {
            return Err(io::ErrorKind::AlreadyExists.into());
        }
        self.written.insert(path.to_vec(), contents.to_vec());
        Ok(())
    }

    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
        self.written.remove(path);
        Ok(())
    }

    fn getenv(&mut self, _name: &[u8]) -> Option<Vec<u8>> {
        None
    }

    fn stdout(&mut self, text: &[u8]) {
        self.stderr(text);
    }

    fn stderr(&mut self, text: &[u8]) {
        // Every message comes in a call of its own.
        match message(text) {
            Some(mut message) => {
                // A message about the options has the name of the output in place of a file.
                if !self.started && message.file.as_deref().map(str::as_bytes) == Some(OUTPUT) {
                    message.file = None;
                }
                self.messages.push(message);
            }
            None => self.printed.extend_from_slice(text),
        }
    }

    fn windows_paths(&self) -> bool {
        false
    }
}

/// Reads a message in the form of the option `-X json`.
fn message(line: &[u8]) -> Option<Message> {
    let rest = std::str::from_utf8(line).ok()?;
    let rest = rest.strip_prefix("{\"file\":")?;
    let (file, rest) = match rest.strip_prefix("null") {
        Some(rest) => (None, rest),
        None => string(rest).map(|(name, rest)| (Some(name), rest))?,
    };
    let (line, rest) = rest.strip_prefix(",\"line\":")?.split_once(',')?;
    // The number after `%line` may be below zero.
    let line: i32 = line.parse().ok()?;
    let (severity, rest) = string(rest.strip_prefix("\"severity\":")?)?;
    let (text, rest) = string(rest.strip_prefix(",\"message\":")?)?;
    let (warning, rest) = match rest.strip_prefix(",\"warning\":") {
        Some(rest) => string(rest).map(|(name, rest)| (Some(name), rest))?,
        None => (None, rest),
    };
    if rest != "}\n" {
        return None;
    }
    Some(Message {
        file,
        line: u32::try_from(line).ok().filter(|line| *line != 0),
        severity: match severity.as_str() {
            "debug" => Severity::Debug,
            "info" => Severity::Info,
            "warning" => Severity::Warning,
            "error" => Severity::Error,
            "fatal" | "critical" | "panic" | "internal error" => Severity::Fatal,
            _ => Severity::Note,
        },
        text,
        warning,
    })
}

/// Reads a string in quotes and returns the text after it.
fn string(text: &str) -> Option<(String, &str)> {
    let mut out = String::new();
    let mut letters = text.strip_prefix('"')?.chars();
    loop {
        match letters.next()? {
            '"' => return Some((out, letters.as_str())),
            '\\' => match letters.next()? {
                'u' => {
                    let digits = letters.as_str().get(..4)?;
                    out.push(char::from_u32(u32::from_str_radix(digits, 16).ok()?)?);
                    letters = letters.as_str().get(4..)?.chars();
                }
                letter => out.push(letter),
            },
            letter => out.push(letter),
        }
    }
}
