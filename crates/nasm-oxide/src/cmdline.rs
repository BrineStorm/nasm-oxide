//! The command line. It is read twice, because some options change the meaning of others.

use crate::bytes::{
    Char, at, bfmt, from, is_space, skip_spaces, starts_with_nocase, strtoul, upto,
};
use crate::error::{ERR_USAGE, ErrFile, Halt};
use crate::generated::directives::Directive;
use crate::host::strerror;
use crate::output::{Ofmt, default_ofmt, ofmt_find};
use crate::preproc::Predef;
use crate::quote::{quote_for_pmake, quote_for_wmake};
use crate::session::Core;
use std::collections::HashSet;
use std::sync::Arc;

pub(crate) const OPTIM_NO_JCC_RELAX: u32 = 1;
pub(crate) const OPTIM_NO_JMP_RELAX: u32 = 2;
pub(crate) const OPTIM_STRICT_INSTR: u32 = 4;
pub(crate) const OPTIM_STRICT_OPER: u32 = 8;
pub(crate) const OPTIM_DISABLE_FWREF: u32 = 16;
pub(crate) const OPTIM_STRICT_OSIZE: u32 = 32;
const OPTIM_ALL_ENABLED: u32 = 0;
const OPTIM_LEVEL_0: u32 =
    OPTIM_STRICT_INSTR | OPTIM_STRICT_OSIZE | OPTIM_STRICT_OPER | OPTIM_NO_JMP_RELAX;
const OPTIM_LEVEL_1: u32 = OPTIM_STRICT_INSTR
    | OPTIM_STRICT_OSIZE
    | OPTIM_NO_JCC_RELAX
    | OPTIM_NO_JMP_RELAX
    | OPTIM_DISABLE_FWREF;

/// The original shows the date of its build here. The name of the port comes last, because build
/// systems read the third word or the first number of the line.
pub(crate) const NASM_BUILD: &str = concat!(
    "an unknown date (nasm-oxide ",
    env!("CARGO_PKG_VERSION"),
    ")"
);

/// How many response files may be inside each other.
const MAX_RESPONSE_FILES: usize = 1000;

/// Response files are read in pieces of this size.
const RESPONSE_PIECE: usize = 2047;

#[derive(Clone, Copy, Default)]
pub(crate) struct Mode {
    pub(crate) normal: bool,
    pub(crate) preprocess: bool,
    pub(crate) depend: bool,
}

pub(crate) struct CmdLine {
    pub(crate) progname: Vec<u8>,
    pub(crate) inname: Option<Vec<u8>>,
    pub(crate) outname: Option<Vec<u8>>,
    pub(crate) listname: Option<Vec<u8>>,
    pub(crate) errname: Option<Vec<u8>>,
    pub(crate) ofmt: &'static Ofmt,
    /// The name of the format as macros see it.
    pub(crate) ofmt_name: &'static str,
    pub(crate) using_debug_info: bool,
    pub(crate) debug_format: Option<Vec<u8>>,
    pub(crate) mode: Mode,
    pub(crate) depend_emit_phony: bool,
    pub(crate) depend_missing_ok: bool,
    pub(crate) depend_target: Option<Vec<u8>>,
    pub(crate) depend_file: Option<Vec<u8>>,
    pub(crate) wmake: bool,
    /// The `OPTIM_` flags.
    pub(crate) optimizing: u32,
    pub(crate) include_path: Vec<Vec<u8>>,
    /// The same paths, to find the ones that repeat.
    include_seen: HashSet<Vec<u8>>,
    pub(crate) tasm: bool,
    /// The option `-a`, which skips the preprocessor.
    pub(crate) trivial: bool,
    pub(crate) no_line: bool,
    pub(crate) keep_all: bool,
    pub(crate) reproducible: bool,
    /// The option `--unwind`, which adds tables for the functions of a `win64` or an `elf64`
    /// object.
    pub(crate) unwind: bool,
    /// The segment size at the start.
    pub(crate) bits: u8,
    stop_options: bool,
    /// The response files in use, each inside the one before it.
    response_files: Vec<(Vec<u8>, Arc<[u8]>)>,
}

impl CmdLine {
    pub(crate) fn new(progname: &[u8]) -> CmdLine {
        let ofmt = default_ofmt();
        CmdLine {
            progname: progname.to_vec(),
            inname: None,
            outname: None,
            listname: None,
            errname: None,
            ofmt,
            ofmt_name: ofmt.shortname,
            using_debug_info: false,
            debug_format: None,
            mode: Mode {
                normal: true,
                ..Mode::default()
            },
            depend_emit_phony: false,
            depend_missing_ok: false,
            depend_target: None,
            depend_file: None,
            wmake: false,
            optimizing: OPTIM_ALL_ENABLED,
            include_path: Vec::new(),
            include_seen: HashSet::new(),
            tasm: false,
            trivial: false,
            no_line: false,
            keep_all: false,
            reproducible: false,
            unwind: false,
            bits: 16,
            stop_options: false,
            response_files: Vec::new(),
        }
    }

    pub(crate) fn quote_for_make(&self, name: &[u8]) -> Vec<u8> {
        if self.wmake {
            quote_for_wmake(name)
        } else {
            quote_for_pmake(name)
        }
    }
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum TextOption {
    Bogus,
    Version,
    Help,
    AbortOnPanic,
    Mangle(Directive),
    Include,
    Pragma,
    Before,
    Limit,
    KeepAll,
    NoLine,
    Debug,
    Info,
    Reproducible,
    Bits,
    MaxErrors,
    Unwind,
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum NeedArg {
    No,
    Yes,
    /// Only after `=`.
    Maybe,
}

const TEXT_OPTIONS: [(&str, TextOption, NeedArg); 26] = {
    use Directive as D;
    use NeedArg::{Maybe, No, Yes};
    use TextOption as O;
    [
        ("v", O::Version, No),
        ("version", O::Version, No),
        ("help", O::Help, Maybe),
        ("abort-on-panic", O::AbortOnPanic, No),
        ("prefix", O::Mangle(D::D_PREFIX), Yes),
        ("postfix", O::Mangle(D::D_POSTFIX), Yes),
        ("suffix", O::Mangle(D::D_SUFFIX), Yes),
        ("gprefix", O::Mangle(D::D_GPREFIX), Yes),
        ("gpostfix", O::Mangle(D::D_GPOSTFIX), Yes),
        ("gsuffix", O::Mangle(D::D_GSUFFIX), Yes),
        ("lprefix", O::Mangle(D::D_LPREFIX), Yes),
        ("lpostfix", O::Mangle(D::D_LPOSTFIX), Yes),
        ("lsuffix", O::Mangle(D::D_LSUFFIX), Yes),
        ("include", O::Include, Yes),
        ("pragma", O::Pragma, Yes),
        ("before", O::Before, Yes),
        ("limit-", O::Limit, Yes),
        ("keep-all", O::KeepAll, No),
        ("no-line", O::NoLine, No),
        ("info", O::Info, Maybe),
        ("verbose", O::Info, Maybe),
        ("debug", O::Debug, Maybe),
        ("reproducible", O::Reproducible, No),
        // Not in the original.
        ("max-errors", O::MaxErrors, Yes),
        ("bits", O::Bits, Yes),
        ("unwind", O::Unwind, No),
    ]
};

fn before_nul(text: &[u8]) -> &[u8] {
    text.split(|byte| *byte == 0).next().unwrap_or_default()
}

/// The parameter of an option, and whether it is the next argument.
fn opt_param<'a>(arg: &'a [u8], next: Option<&'a [u8]>) -> Option<(&'a [u8], bool)> {
    if arg.len() > 2 {
        return Some((skip_spaces(from(arg, 2)), false));
    }
    next.filter(|next| !next.is_empty())
        .map(|next| (next, true))
}

impl Core<'_> {
    fn usage_error(&mut self, msg: Vec<u8>) -> Result<(), Halt> {
        self.nonfatalf(ERR_USAGE, msg)
    }

    /// Prints the text and ends the session without an error.
    fn answer(&mut self, text: &[u8]) -> Halt {
        self.host.stdout(text);
        Halt { code: 0 }
    }

    fn show_version(&mut self) -> Halt {
        let text = bfmt!(
            "NASM version ",
            crate::NASM_VERSION,
            " compiled on ",
            NASM_BUILD,
            "\n"
        );
        self.answer(&text)
    }

    /// Two names for the same purpose are an error.
    fn check_filename(&mut self, old: bool, name: &[u8], what: &str) -> Result<Vec<u8>, Halt> {
        if old {
            let msg = bfmt!("more than one ", what, " file specified: ", name, "\n");
            return Err(self.fatal(msg));
        }
        Ok(name.to_vec())
    }

    fn set_optimizing(&mut self, mut param: &[u8]) -> Result<(), Halt> {
        if param.is_empty() {
            self.cmd.optimizing = OPTIM_ALL_ENABLED;
        }
        while let Some(&letter) = param.first() {
            let mut used = 1;
            match letter {
                b'0'..=b'9' => {
                    let level;
                    (level, used) = strtoul(param);
                    // The level has 32 bits.
                    self.cmd.optimizing = match level as i32 {
                        0 => OPTIM_LEVEL_0,
                        1 => OPTIM_LEVEL_1,
                        _ => OPTIM_ALL_ENABLED,
                    };
                }
                b'v' | b'+' => {
                    self.err.verbose_info = self.err.verbose_info.wrapping_add(1);
                }
                b'x' => self.cmd.optimizing = OPTIM_ALL_ENABLED,
                _ => {
                    let msg = bfmt!("unknown optimization option -O", Char(letter), "\n");
                    return Err(self.fatalf(ERR_USAGE, msg));
                }
            }
            param = from(param, used);
        }
        Ok(())
    }

    /// Options that start with `-M`. Returns whether the next argument is used.
    fn depend_option(&mut self, letter: u8, next: Option<&[u8]>, pass: u8) -> Result<bool, Halt> {
        let mut advance = false;
        let value = next.map(<[u8]>::to_vec);
        if pass == 1 {
            match letter {
                b'W' => self.cmd.wmake = true,
                b'D' | b'F' | b'T' | b'Q' => advance = true,
                _ => {}
            }
        } else {
            let depend_only = Mode {
                depend: true,
                ..Mode::default()
            };
            match letter {
                0 => self.cmd.mode = depend_only,
                b'G' => {
                    self.cmd.mode = depend_only;
                    self.cmd.depend_missing_ok = true;
                }
                b'P' => self.cmd.depend_emit_phony = true,
                b'D' => {
                    self.cmd.mode.depend = true;
                    if next.is_some_and(|next| at(next, 0) != b'-' || next.len() == 1) {
                        self.cmd.depend_file = value;
                        advance = true;
                    }
                }
                b'F' => {
                    self.cmd.depend_file = value;
                    advance = true;
                }
                b'T' => {
                    self.cmd.depend_target = value;
                    advance = true;
                }
                b'Q' => {
                    self.cmd.depend_target = value.map(|name| self.cmd.quote_for_make(&name));
                    advance = true;
                }
                b'W' => {}
                _ => {
                    let msg = bfmt!("unknown dependency option `-M", Char(letter), "'");
                    self.usage_error(msg)?;
                }
            }
        }
        if advance && next.is_none_or(<[u8]>::is_empty) {
            let msg = bfmt!("option `-M", Char(letter), "' requires a parameter");
            self.usage_error(msg)?;
        }
        Ok(advance)
    }

    /// Options that start with `--`. Returns whether the next argument is used.
    fn text_option(&mut self, text: &[u8], next: Option<&[u8]>, pass: u8) -> Result<bool, Halt> {
        let found = TEXT_OPTIONS.iter().find(|(label, ..)| {
            starts_with_nocase(text, label)
                && (label.ends_with('-') || matches!(at(text, label.len()), 0 | b'='))
        });
        let (label, mut option, need) = match found {
            Some(found) => *found,
            None => {
                self.usage_error(bfmt!("unrecognized option `--", text, "'"))?;
                ("", TextOption::Bogus, NeedArg::No)
            }
        };
        let rest = from(text, label.len());
        // The parameter of an unknown option starts after its first letters.
        let skipped = if found.is_some() { 0 } else { "bits".len() };
        let equals = from(rest, skipped).iter().position(|byte| *byte == b'=');
        let equals = equals.map(|offset| offset.wrapping_add(skipped));
        let mut param = equals.map(|offset| from(rest, offset.wrapping_add(1)));
        // The name without the parameter, which messages show and `--limit-` needs.
        let tail = upto(rest, equals.unwrap_or(rest.len()));
        let shown = upto(text, label.len().wrapping_add(tail.len()));
        let mut advance = false;
        match need {
            NeedArg::Yes => {
                if param.is_none() {
                    param = next;
                    advance = true;
                }
                if param.is_none() {
                    self.usage_error(bfmt!("option `--", shown, "' requires an argument"))?;
                    option = TextOption::Bogus;
                }
            }
            NeedArg::No if param.is_some() => {
                self.usage_error(bfmt!("option `--", shown, "' does not take an argument"))?;
                option = TextOption::Bogus;
            }
            _ => {}
        }

        let value = param.unwrap_or_default();
        let level = |old: u32| match param {
            Some(param) => strtoul(param).0 as u32,
            None => old.wrapping_add(1),
        };
        match option {
            TextOption::Bogus | TextOption::AbortOnPanic => {}
            TextOption::Version => return Err(self.show_version()),
            TextOption::Help => {
                let text = self.help(param.or(next));
                return Err(self.answer(&text));
            }
            TextOption::KeepAll => self.cmd.keep_all = true,
            TextOption::NoLine => self.cmd.no_line = true,
            TextOption::Reproducible => self.cmd.reproducible = true,
            TextOption::Unwind => self.cmd.unwind = true,
            TextOption::Limit if pass == 1 => {
                self.set_limit(tail, value)?;
            }
            TextOption::Debug if pass == 1 => {
                self.err.debug_nasm = level(self.err.debug_nasm);
            }
            TextOption::Info if pass == 1 => {
                self.err.verbose_info = level(self.err.verbose_info);
            }
            TextOption::MaxErrors if pass == 1 => {
                let number = std::str::from_utf8(value).ok();
                match number.and_then(|number| number.parse().ok()) {
                    Some(number) => self.err.max_errors = number,
                    None => self.usage_error(bfmt!("invalid number of errors `", value, "'"))?,
                }
            }
            _ if pass == 1 => {}
            TextOption::Mangle(how) => self.labels.set_mangle(how, value),
            // The name is the next argument, even after `=`.
            TextOption::Include => {
                let name = next.unwrap_or_default().to_vec();
                self.pp.predef.push(Predef::Include(name));
            }
            TextOption::Pragma => {
                let command = Predef::Command(Some("%pragma"), value.to_vec());
                self.add_predef(command)?;
            }
            TextOption::Bits => {
                let command = Predef::Command(Some("BITS"), value.to_vec());
                self.add_predef(command)?;
            }
            TextOption::Before => {
                let command = Predef::Command(None, value.to_vec());
                self.add_predef(command)?;
            }
            TextOption::Limit | TextOption::Debug | TextOption::Info | TextOption::MaxErrors => {}
        }
        Ok(advance)
    }

    /// Applies one argument. Returns whether the next one is used as well.
    fn process_arg(&mut self, arg: &[u8], next: Option<&[u8]>, pass: u8) -> Result<bool, Halt> {
        if arg.is_empty() {
            return Ok(false);
        }
        if at(arg, 0) != b'-' || self.cmd.stop_options {
            if pass == 2 {
                let old = self.cmd.inname.is_some();
                self.cmd.inname = Some(self.check_filename(old, arg, "input")?);
            }
            return Ok(false);
        }
        let letter = at(arg, 1);
        let mut param: &[u8] = b"";
        let mut advance = false;
        if b"oOfpPdDiIlLFXuUZwW@".contains(&letter) {
            let Some(found) = opt_param(arg, next) else {
                let msg = bfmt!("option `-", Char(letter), "' requires an argument");
                self.usage_error(msg)?;
                return Ok(false);
            };
            (param, advance) = found;
        }
        match letter {
            b'-' => {
                let text = from(arg, 2);
                if text.is_empty() {
                    self.cmd.stop_options = true;
                } else {
                    advance = self.text_option(text, next, pass)?;
                }
            }
            b'@' => self.open_and_process_respfile(param, pass)?,
            b'M' => advance = self.depend_option(at(arg, 2), next, pass)?,
            b'h' | b'?' => {
                let text = self.help(opt_param(arg, next).map(|(topic, _)| topic));
                return Err(self.answer(&text));
            }
            b'y' => {
                let text = self.help(Some(b"-F"));
                return Err(self.answer(&text));
            }
            b'v' => return Err(self.show_version()),
            b's' | b'f' | b'O' | b'i' | b'I' | b'Z' | b'F' | b'X' | b'g' | b't' | b'e' | b'E'
            | b'a' => {
                if pass == 1 {
                    self.first_pass_option(letter, arg, param)?;
                }
            }
            b'o' | b'p' | b'P' | b'd' | b'D' | b'u' | b'U' | b'l' | b'L' | b'w' | b'W' => {
                if pass == 2 {
                    self.second_pass_option(letter, param)?;
                }
            }
            // The message ends at the null character.
            0 => self.usage_error(bfmt!("unrecognised option `-"))?,
            _ => self.usage_error(bfmt!("unrecognised option `-", Char(letter), "'"))?,
        }
        Ok(advance)
    }

    fn first_pass_option(&mut self, letter: u8, arg: &[u8], param: &[u8]) -> Result<(), Halt> {
        match letter {
            b's' => self.err.file = ErrFile::Stdout,
            b'f' => {
                let Some((ofmt, name)) = ofmt_find(param) else {
                    let msg = bfmt!(
                        "unrecognised output format `",
                        param,
                        "' - use -hf for a list"
                    );
                    return Err(self.fatalf(ERR_USAGE, msg));
                };
                self.cmd.ofmt = ofmt;
                self.cmd.ofmt_name = name;
            }
            b'O' => self.set_optimizing(param)?,
            b'i' | b'I' => {
                if self.cmd.include_seen.insert(param.to_vec()) {
                    self.cmd.include_path.push(param.to_vec());
                }
            }
            b'Z' => {
                let old = self.cmd.errname.is_some();
                self.cmd.errname = Some(self.check_filename(old, param, "error")?);
            }
            b'F' => {
                self.cmd.using_debug_info = true;
                self.cmd.debug_format = Some(param.to_vec());
            }
            b'X' => {
                if !self.err.set_format(param) {
                    let msg = bfmt!("unrecognized error reporting format `", param, "'");
                    return Err(self.fatalf(ERR_USAGE, msg));
                }
            }
            b'g' => {
                self.cmd.using_debug_info = true;
                if arg.len() > 2 {
                    self.cmd.debug_format = Some(skip_spaces(from(arg, 2)).to_vec());
                }
            }
            b't' => self.cmd.tasm = true,
            b'e' | b'E' => {
                self.cmd.mode = Mode {
                    preprocess: true,
                    ..Mode::default()
                };
            }
            b'a' => self.cmd.trivial = true,
            _ => {}
        }
        Ok(())
    }

    fn second_pass_option(&mut self, letter: u8, param: &[u8]) -> Result<(), Halt> {
        match letter {
            b'o' => {
                let old = self.cmd.outname.is_some();
                self.cmd.outname = Some(self.check_filename(old, param, "output")?);
            }
            b'l' => {
                let old = self.cmd.listname.is_some();
                self.cmd.listname = Some(self.check_filename(old, param, "listing")?);
            }
            b'p' | b'P' => self.pp.predef.push(Predef::Include(param.to_vec())),
            b'd' | b'D' => self.add_predef(Predef::Define(param.to_vec()))?,
            b'u' | b'U' => self.add_predef(Predef::Undefine(param.to_vec()))?,
            b'L' => self.list.update_options(param, true),
            b'w' | b'W' => {
                self.set_warning_status(param)?;
            }
            _ => {}
        }
        Ok(())
    }

    /// Applies a file with one argument on a line.
    fn open_and_process_respfile(&mut self, name: &[u8], pass: u8) -> Result<(), Halt> {
        let msg = bfmt!("unable to open response file `", name, "'");
        if self.cmd.response_files.len() >= MAX_RESPONSE_FILES {
            return Err(self.fatal(bfmt!(msg, ":Too many open files")));
        }
        // A file that includes itself is kept in memory once.
        let mut files = self.cmd.response_files.iter();
        let text = match files.find(|file| file.0 == name) {
            Some((_, text)) => Arc::clone(text),
            None => match self.read_file(name)? {
                Ok(text) => text,
                Err(error) => return Err(self.fatal_errno(msg, &error)),
            },
        };
        let file = (name.to_vec(), Arc::clone(&text));
        self.cmd.response_files.push(file);
        let mut previous: &[u8] = b"";
        for line in text.split_inclusive(|byte| *byte == b'\n') {
            let end = line
                .iter()
                .position(|byte| matches!(byte, b'\r' | b'\n' | 0x1a | 0));
            let line = upto(line, end.unwrap_or(line.len()));
            let end = line.iter().rposition(|byte| !is_space(*byte));
            let line = upto(line, end.map_or(0, |end| end.wrapping_add(1)));
            let line = skip_spaces(line);
            let used = self.process_arg(previous, Some(line), pass)?;
            previous = if used { b"" } else { line };
        }
        self.process_arg(previous, None, pass)?;
        self.cmd.response_files.pop();
        Ok(())
    }

    /// Applies a string of arguments. Its first character separates them, unless it is a dash.
    fn process_args(&mut self, text: &[u8], pass: u8) -> Result<(), Halt> {
        let (separator, mut rest) = match text.split_first() {
            Some((&first, rest)) if first != b'-' => (first, rest),
            _ => (b' ', text),
        };
        let mut arg = None;
        while !rest.is_empty() {
            let end = rest.iter().position(|byte| *byte == separator);
            let next = upto(rest, end.unwrap_or(rest.len()));
            rest = from(rest, next.len());
            let skip = rest.iter().take_while(|byte| **byte == separator).count();
            rest = from(rest, skip);
            let used = match arg {
                Some(arg) => self.process_arg(arg, Some(next), pass)?,
                None => false,
            };
            arg = if used { None } else { Some(next) };
        }
        if let Some(arg) = arg {
            self.process_arg(arg, None, pass)?;
        }
        Ok(())
    }

    /// Applies a file of argument strings, given as `@file`.
    fn process_response_file(&mut self, name: &[u8], pass: u8) -> Result<(), Halt> {
        let text = match self.read_file(name)? {
            Ok(text) => text,
            Err(error) => {
                let colon = if name.is_empty() { "" } else { ": " };
                let msg = bfmt!(name, colon, strerror(&error));
                let mut line = self.err.response_file(msg);
                line.push(b'\n');
                self.host.stderr(&line);
                return Err(Halt { code: 255 });
            }
        };
        for line in text.split_inclusive(|byte| *byte == b'\n') {
            for piece in line.chunks(RESPONSE_PIECE) {
                // The end of the line stays in the last argument.
                self.process_args(before_nul(piece), pass)?;
            }
        }
        Ok(())
    }

    pub(crate) fn parse_cmdline(&mut self, args: &[Vec<u8>], pass: u8) -> Result<(), Halt> {
        self.err.warnings = crate::generated::warnings::WARNING_DEFAULT;
        if let Some(text) = self.host.getenv(b"NASMENV") {
            self.process_args(before_nul(&text), pass)?;
        }
        let mut args = args.iter().map(|arg| before_nul(arg)).peekable();
        while let Some(mut arg) = args.next() {
            if at(arg, 0) == b'@' {
                self.process_response_file(from(arg, 1), pass)?;
                let Some(next) = args.next() else {
                    break;
                };
                arg = next;
            }
            let next = args.peek().copied();
            if self.process_arg(arg, next, pass)? {
                args.next();
            }
        }
        if pass != 2 {
            return Ok(());
        }

        let cmd = &self.cmd;
        let Some(inname) = &cmd.inname else {
            return Err(self.fatalf(ERR_USAGE, "no input file specified"));
        };
        let others = [&cmd.errname, &cmd.outname, &cmd.listname, &cmd.depend_file];
        if others.into_iter().flatten().any(|name| name == inname) {
            return Err(self.fatal("will not overwrite input file"));
        }
        if let Some(name) = self.cmd.errname.clone() {
            // Without the file the messages stay on the standard error stream.
            if self.host.open(&name).is_ok() {
                self.err.file = ErrFile::File;
            }
        }
        Ok(())
    }
}
