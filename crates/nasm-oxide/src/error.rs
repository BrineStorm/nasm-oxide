//! Errors and warnings.

use crate::bytes::{at, bfmt, from, skip_spaces, starts_with_nocase};
use crate::generated::warnings::{
    NUM_WARNINGS, WARN_UNKNOWN_WARNING, WARN_WARN_STACK_EMPTY, WARNING_ALIAS, WARNING_DEFAULT,
    WARNING_NAMES,
};
use crate::host::strerror;
use crate::session::{Core, Pass};
use std::io;

/// The class of a warning starts at this bit of the severity.
pub(crate) const WARN_SHR: u32 = 16;

/// The warning is on.
pub(crate) const WARN_ST_ENABLED: u8 = 1;
/// The warning counts as an error.
pub(crate) const WARN_ST_ERROR: u8 = 2;

pub(crate) const WARN_INIT_OFF: u8 = 0;
pub(crate) const WARN_INIT_ON: u8 = WARN_ST_ENABLED;
pub(crate) const WARN_INIT_ERR: u8 = WARN_ST_ENABLED | WARN_ST_ERROR;

/// For the listing only.
pub(crate) const ERR_LISTMSG: u32 = 0x0;
pub(crate) const ERR_NOTE: u32 = 0x1;
pub(crate) const ERR_DEBUG: u32 = 0x4;
pub(crate) const ERR_INFO: u32 = 0x5;
pub(crate) const ERR_WARNING: u32 = 0x6;
/// The pass goes on to its end, and no output appears.
pub(crate) const ERR_NONFATAL: u32 = 0x8;
/// Stops at once.
pub(crate) const ERR_FATAL: u32 = 0xc;
pub(crate) const ERR_CRITICAL: u32 = 0xe;
/// An error in the assembler itself.
pub(crate) const ERR_PANIC: u32 = 0xf;
pub(crate) const ERR_MASK: u32 = 0xf;
/// Skipped after the first error.
pub(crate) const ERR_UNDEAD: u32 = 0x10;
pub(crate) const ERR_NOFILE: u32 = 0x20;
/// The message ends with the place.
pub(crate) const ERR_HERE: u32 = 0x40;
pub(crate) const ERR_USAGE: u32 = 0x80;
/// Only in the last pass.
pub(crate) const ERR_PASS2: u32 = 0x100;
pub(crate) const ERR_NO_SEVERITY: u32 = 0x200;
pub(crate) const ERR_PP_PRECOND: u32 = 0x400;
pub(crate) const ERR_PP_LISTMACRO: u32 = 0x800;
pub(crate) const ERR_HOLD: u32 = 0x1000;
pub(crate) const ERR_PERROR: u32 = 0x2000;

/// The program ends now with this exit code.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct Halt {
    pub(crate) code: u8,
}

/// Where the messages go.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) enum ErrFile {
    #[default]
    Stderr,
    Stdout,
    /// The file of the option `-Z`.
    File,
}

/// The form of the messages, from the option `-X`.
#[derive(Clone, Copy, PartialEq, Eq)]
enum ErrFormat {
    Gnu,
    Msvc,
    /// One object on a line. The original does not have it.
    Json,
}

struct ErrText {
    msg: Vec<u8>,
    place: Place,
    severity: u32,
    true_type: u32,
    errno: String,
}

/// The place of a message. The name may come from the command line.
struct Place {
    filename: Option<Vec<u8>>,
    lineno: i32,
}

pub(crate) type WarningState = [u8; NUM_WARNINGS];

pub(crate) struct ErrState {
    pub(crate) file: ErrFile,
    /// The contents of the file of the option `-Z`.
    pub(crate) file_text: Vec<u8>,
    pub(crate) worst: u32,
    /// Messages with one of these flags are skipped.
    pub(crate) never: u32,
    pub(crate) verbose_info: u32,
    pub(crate) debug_nasm: u32,
    format: ErrFormat,
    /// The session ends at the first error after this many. Zero means no limit.
    pub(crate) max_errors: u64,
    errors: u64,
    pub(crate) warnings: WarningState,
    /// The first entry is the state after the command line and never goes away.
    warning_stack: Vec<WarningState>,
    /// Warnings of a pass that is not the last one.
    warn_list: Option<Vec<Vec<u8>>>,
    holds: Vec<Vec<ErrText>>,
    /// The text was read before, so its messages appeared already.
    pub(crate) quiet: bool,
}

impl Default for ErrState {
    fn default() -> ErrState {
        ErrState {
            file: ErrFile::Stderr,
            file_text: Vec::new(),
            worst: 0,
            never: 0,
            verbose_info: 0,
            debug_nasm: 0,
            format: ErrFormat::Gnu,
            max_errors: 0,
            errors: 0,
            warnings: WARNING_DEFAULT,
            warning_stack: Vec::new(),
            warn_list: None,
            holds: Vec::new(),
            quiet: false,
        }
    }
}

/// A message as a JSON object, with the class of a warning.
fn json(place: &Place, severity: u32, msg: &[u8], class: &str) -> Vec<u8> {
    let name = place.filename.as_deref();
    let name = name.map_or(b"null".to_vec(), json_string);
    let kind = error_pfx(severity).trim_end_matches([':', ' ']);
    let mut line = bfmt!(
        "{\"file\":",
        name,
        ",\"line\":",
        place.lineno,
        ",\"severity\":\"",
        kind,
        "\",\"message\":",
        json_string(msg)
    );
    if !class.is_empty() {
        line.extend(bfmt!(",\"warning\":\"", class, "\""));
    }
    line.push(b'}');
    line
}

/// JSON is always UTF-8, so other bytes become U+FFFD.
fn json_string(text: &[u8]) -> Vec<u8> {
    let mut out = String::from("\"");
    for letter in String::from_utf8_lossy(text).trim_end_matches('\n').chars() {
        match letter {
            '"' | '\\' => out.extend(['\\', letter]),
            '\0'..='\x1f' => out.push_str(&format!("\\u{:04x}", u32::from(letter))),
            _ => out.push(letter),
        }
    }
    out.push('"');
    out.into_bytes()
}

fn error_pfx(severity: u32) -> &'static str {
    match severity & ERR_MASK {
        ERR_LISTMSG => ";;; ",
        ERR_NOTE => "note: ",
        ERR_DEBUG => "debug: ",
        ERR_INFO => "info: ",
        ERR_WARNING => "warning: ",
        ERR_NONFATAL => "error: ",
        ERR_FATAL => "fatal: ",
        ERR_CRITICAL => "critical: ",
        ERR_PANIC => "panic: ",
        _ => "internal error: ",
    }
}

/// The class of a warning, or the level of an informational message.
fn warn_idx(severity: u32) -> usize {
    (severity >> WARN_SHR) as usize
}

impl ErrState {
    fn warning(&self, class: usize) -> u8 {
        self.warnings.get(class).copied().unwrap_or(0)
    }

    /// The severity of a message after `-w+error` had its say.
    fn true_type(&self, severity: u32) -> u32 {
        let kind = severity & ERR_MASK;
        if kind == ERR_WARNING && self.warning(warn_idx(severity)) & WARN_INIT_ERR == WARN_INIT_ERR
        {
            return ERR_NONFATAL;
        }
        kind
    }

    /// Called after the command line and before the first pass.
    pub(crate) fn init(&mut self) {
        self.worst = 0;
        self.push_warnings();
    }

    pub(crate) fn pass_start(&mut self, last: bool) {
        self.worst = 0;
        self.warn_list = if last { None } else { Some(Vec::new()) };
    }

    /// Keeps `worst` for the caller.
    pub(crate) fn pass_end(&mut self) {
        self.warn_list = None;
        self.warning_stack.truncate(1);
        if let Some(state) = self.warning_stack.first() {
            self.warnings = *state;
        }
    }

    pub(crate) fn push_warnings(&mut self) {
        self.warning_stack.push(self.warnings);
    }

    /// Later messages wait until `error_hold_pop` decides about them.
    pub(crate) fn hold_push(&mut self) {
        self.holds.push(Vec::new());
    }

    /// Returns whether the name of the format is known.
    pub(crate) fn set_format(&mut self, name: &[u8]) -> bool {
        match name.to_ascii_lowercase().as_slice() {
            b"vc" | b"msvc" | b"ms" => self.format = ErrFormat::Msvc,
            b"gnu" | b"gcc" => self.format = ErrFormat::Gnu,
            b"json" => self.format = ErrFormat::Json,
            _ => return false,
        }
        true
    }

    /// The message about a response file that cannot be read, which has no place.
    pub(crate) fn response_file(&self, msg: Vec<u8>) -> Vec<u8> {
        if self.format != ErrFormat::Json {
            return msg;
        }
        let place = Place {
            filename: None,
            lineno: 0,
        };
        json(&place, ERR_FATAL, &msg, "")
    }

    fn line(&self, lineno: i32) -> Vec<u8> {
        match (lineno, self.format) {
            (0, _) => Vec::new(),
            (_, ErrFormat::Msvc) => bfmt!("(", lineno, ")"),
            _ => bfmt!(":", lineno),
        }
    }

    fn before_msg(&self) -> &'static str {
        if self.format == ErrFormat::Msvc {
            " : "
        } else {
            ": "
        }
    }
}

impl Core<'_> {
    /// Prints to where the messages go.
    pub(crate) fn put_error(&mut self, text: &[u8]) {
        // The host may collect the messages.
        self.meter.keep(text.len());
        match self.err.file {
            ErrFile::Stderr => self.host.stderr(text),
            ErrFile::Stdout => self.host.stdout(text),
            ErrFile::File => self.err.file_text.extend_from_slice(text),
        }
    }

    pub(crate) fn pop_warnings(&mut self) -> Result<(), Halt> {
        if let Some(state) = self.err.warning_stack.last() {
            self.err.warnings = *state;
        }
        if self.err.warning_stack.len() > 1 {
            self.err.warning_stack.pop();
            Ok(())
        } else {
            self.warn(WARN_WARN_STACK_EMPTY, "warning stack empty")
        }
    }

    /// Applies an option `-w` or a directive `[WARNING]`. Returns whether anything was found.
    pub(crate) fn set_warning_status(&mut self, value: &[u8]) -> Result<bool, Halt> {
        #[derive(Clone, Copy)]
        enum Action {
            Off,
            On,
            Reset,
        }
        let mut value = skip_spaces(value);
        let mut every = false;
        let action = match at(value, 0) {
            b'-' => {
                value = from(value, 1);
                Action::Off
            }
            b'+' => {
                value = from(value, 1);
                Action::On
            }
            b'*' => {
                value = from(value, 1);
                Action::Reset
            }
            _ if starts_with_nocase(value, "no-") => {
                value = from(value, 3);
                Action::Off
            }
            _ if value.eq_ignore_ascii_case(b"none") => {
                every = true;
                Action::Off
            }
            _ => Action::On,
        };
        let mut mask = WARN_ST_ENABLED;
        if !every && starts_with_nocase(value, "error") {
            match at(value, 5) {
                b'=' => {
                    mask = WARN_ST_ERROR;
                    value = from(value, 6);
                }
                0 => {
                    mask = WARN_ST_ERROR;
                    every = true;
                }
                // The name only starts with the same letters.
                _ => {}
            }
        }
        if value.eq_ignore_ascii_case(b"all") {
            every = true;
        }

        let initial = self.err.warning_stack.first().copied();
        let initial = initial.unwrap_or(WARNING_DEFAULT);
        let mut found = false;
        // The first alias is "all".
        for (name, class) in WARNING_ALIAS.iter().skip(1) {
            if !every {
                let name = name.as_bytes();
                let prefix = name.get(..value.len());
                let same = prefix.is_some_and(|prefix| prefix.eq_ignore_ascii_case(value));
                if !same || !matches!(at(name, value.len()), 0 | b'-') {
                    continue;
                }
            }
            found = true;
            let first = initial.get(*class).copied().unwrap_or(0);
            if let Some(state) = self.err.warnings.get_mut(*class) {
                match action {
                    Action::Off => *state &= !mask,
                    Action::On => *state |= mask,
                    Action::Reset => *state = (*state & !mask) | (first & mask),
                }
            }
        }
        if !found && !every {
            self.warn(WARN_UNKNOWN_WARNING, bfmt!("unknown warning name: ", value))?;
        }
        Ok(found)
    }

    fn skip_this_pass(&self, severity: u32) -> bool {
        let kind = severity & ERR_MASK;
        if kind >= ERR_FATAL {
            return false;
        }
        // The listing receives these messages from elsewhere.
        if kind <= ERR_NOTE {
            return true;
        }
        severity & ERR_PASS2 != 0 && !self.pass_final_or_preproc()
    }

    fn is_suppressed(&self, flags: u32) -> bool {
        let severity = flags & ERR_MASK;
        if severity >= ERR_FATAL {
            return false;
        }
        if flags & self.err.never != 0 {
            return true;
        }
        let level = flags >> WARN_SHR;
        let off = match severity {
            ERR_WARNING => self.err.warning(warn_idx(flags)) & WARN_ST_ENABLED == 0,
            ERR_INFO => level > self.err.verbose_info,
            ERR_DEBUG => level > self.err.debug_nasm,
            _ => false,
        };
        off || (flags & ERR_PP_LISTMACRO == 0 && self.pp_suppress_error(flags))
    }

    fn error_where(&self, severity: u32) -> Place {
        let nowhere = Place {
            filename: None,
            lineno: 0,
        };
        if severity & ERR_NOFILE != 0 {
            return nowhere;
        }
        let place = self.src.place_error();
        if let Some(name) = place.filename {
            return Place {
                filename: Some(self.src.name(name).to_vec()),
                lineno: place.lineno,
            };
        }
        let named = |name: &&Vec<u8>| !name.is_empty();
        let name = self.cmd.inname.as_ref().filter(named);
        let name = name.or(self.cmd.outname.as_ref().filter(named));
        Place {
            filename: name.cloned(),
            ..nowhere
        }
    }

    /// Ends the session after an error that cannot be survived.
    fn die_hard(&mut self, true_type: u32, severity: u32) -> Halt {
        if true_type < ERR_CRITICAL {
            // The session ends in any case, with the code of the first error.
            let _ = self.print_final_report(true);
            self.list_cleanup();
        } else {
            self.list_abandon();
        }
        self.close_output(true);
        if severity & ERR_USAGE != 0 && self.err.format != ErrFormat::Json {
            let name = &self.cmd.progname;
            let text = bfmt!(
                "Usage: ",
                name,
                " [-@ response_file] [options...] [--] filename\n",
                "   For additional help:\n",
                "       ",
                name,
                " -h [run|topics|all|-option]\n"
            );
            self.put_error(&text);
        }
        Halt {
            code: true_type.wrapping_sub(ERR_FATAL).wrapping_add(1) as u8,
        }
    }

    fn critical(&mut self, severity: u32, msg: &[u8]) -> Halt {
        let true_type = severity & ERR_MASK;
        self.err.worst = true_type;
        let place = self.error_where(severity);
        let mut text = if self.err.format == ErrFormat::Json {
            json(&place, severity, msg, "")
        } else {
            bfmt!(
                error_pfx(severity),
                place.filename.as_deref().unwrap_or(b"nasm"),
                self.err.line(place.lineno),
                self.err.before_msg(),
                msg
            )
        };
        text.push(b'\n');
        self.put_error(&text);
        self.die_hard(true_type, severity)
    }

    /// Reports a message. The result is an error when the session has to end.
    pub(crate) fn error<M: AsRef<[u8]>>(&mut self, severity: u32, msg: M) -> Result<(), Halt> {
        self.error_with(severity, msg.as_ref(), String::new())
    }

    fn error_with(&mut self, severity: u32, msg: &[u8], errno: String) -> Result<(), Halt> {
        let true_type = self.err.true_type(severity);
        if true_type >= ERR_CRITICAL {
            return Err(self.critical(severity, msg));
        }
        if true_type < ERR_FATAL {
            self.meter.step(20);
            self.check_budget()?;
        }
        if self.err.quiet || self.is_suppressed(severity) {
            return Ok(());
        }
        let text = ErrText {
            msg: msg.to_vec(),
            place: self.error_where(severity),
            severity,
            true_type,
            errno,
        };
        match self.err.holds.last_mut() {
            Some(hold) if true_type <= ERR_NONFATAL => {
                self.meter.add((text.msg.len() as u64).saturating_add(100));
                hold.push(text);
            }
            _ => self.issue_error(text)?,
        }
        // The listing appears in the last pass only, so this check comes after the message.
        if self.skip_this_pass(severity) || severity & (ERR_HERE | ERR_PP_LISTMACRO) != 0 {
            return Ok(());
        }
        self.pp_error_list_macros(severity)
    }

    /// Prints the messages held since `hold_push` or drops them. Returns the worst severity.
    pub(crate) fn error_hold_pop(&mut self, issue: bool) -> Result<u32, Halt> {
        let Some(hold) = self.err.holds.pop() else {
            return Ok(0);
        };
        if issue {
            if let Some(up) = self.err.holds.last_mut() {
                up.extend(hold);
                return Ok(0);
            }
        }
        let mut worst = 0;
        for text in hold {
            worst = worst.max(text.true_type);
            if issue {
                self.issue_error(text)?;
            }
        }
        Ok(worst)
    }

    fn issue_error(&mut self, text: ErrText) -> Result<(), Halt> {
        let ErrText {
            msg,
            place,
            severity,
            true_type,
            errno,
        } = text;
        let mut buffer = true_type < ERR_NONFATAL || severity & ERR_HOLD != 0;
        let pfx = if severity & ERR_NO_SEVERITY != 0 {
            ""
        } else {
            error_pfx(true_type)
        };
        let mut suffix = Vec::new();
        let mut class = "";
        let mut cause = Vec::new();
        if severity & (ERR_HERE | ERR_PP_LISTMACRO) == 0 {
            match severity & ERR_MASK {
                ERR_WARNING => {
                    // A warning without a class has this name.
                    let name = WARNING_NAMES.get(warn_idx(severity));
                    let name = name.map_or("", |name| name.0);
                    let name = if name.is_empty() { "(null)" } else { name };
                    let error = if true_type >= ERR_NONFATAL {
                        "error="
                    } else {
                        ""
                    };
                    suffix = bfmt!(" [-w+", error, name, "]");
                    class = name;
                }
                ERR_DEBUG => suffix = bfmt!(" [--debug=", self.err.debug_nasm, "]"),
                ERR_INFO => suffix = bfmt!(" [--info=", self.err.verbose_info, "]"),
                _ => {}
            }
            if severity & ERR_PERROR != 0 {
                cause = bfmt!(":", errno);
            }
        }
        let skip = self.skip_this_pass(severity);
        // A line about a macro belongs to the error before it.
        let counts = severity & ERR_PP_LISTMACRO == 0;
        if !skip && true_type == ERR_NONFATAL && !buffer && counts {
            let most = self.err.max_errors;
            if most != 0 && self.err.errors >= most {
                let plural = if most == 1 { "" } else { "s" };
                return Err(self.fatal(format!("more than {most} error{plural}")));
            }
            self.err.errors = self.err.errors.saturating_add(1);
        }
        if !skip {
            let here = match (severity & ERR_HERE != 0, &place.filename) {
                (false, _) => "",
                (true, Some(_)) => " here",
                (true, None) => " in an unknown location",
            };
            let kind = if severity & ERR_PP_LISTMACRO != 0 {
                ERR_NOTE
            } else {
                true_type
            };
            let mut line = if self.err.format == ErrFormat::Json {
                json(&place, kind, &bfmt!(msg, cause, here), class)
            } else {
                bfmt!(
                    place.filename.as_deref().unwrap_or(b"nasm"),
                    self.err.line(place.lineno),
                    self.err.before_msg(),
                    pfx,
                    msg,
                    cause,
                    here,
                    suffix
                )
            };
            match &mut self.err.warn_list {
                Some(list) if buffer => {
                    self.meter.add((line.len() as u64).saturating_add(24));
                    list.push(line);
                }
                _ => {
                    buffer = false;
                    // The first error prints the warnings that waited for it.
                    for mut warning in self.err.warn_list.take().unwrap_or_default() {
                        warning.push(b'\n');
                        self.put_error(&warning);
                    }
                    line.push(b'\n');
                    self.put_error(&line);
                }
            }
        }
        if severity & ERR_PP_LISTMACRO != 0 {
            return Ok(());
        }

        // Skipped messages of early passes appear in the listing as well.
        let line = match (severity & ERR_HERE != 0, &place.filename) {
            (false, _) => bfmt!(pfx, msg, suffix),
            (true, Some(name)) if place.lineno != 0 => {
                bfmt!(pfx, msg, " at ", name, ":", place.lineno, suffix)
            }
            (true, Some(name)) => bfmt!(pfx, msg, " in file ", name, suffix),
            (true, None) => bfmt!(pfx, msg, " in an unknown location", suffix),
        };
        self.list_error(severity, line);

        if skip {
            return Ok(());
        }
        if true_type >= ERR_FATAL {
            return Err(self.die_hard(true_type, severity));
        }
        if !buffer {
            self.err.worst = self.err.worst.max(true_type);
            if true_type >= ERR_NONFATAL {
                self.err.never |= ERR_UNDEAD;
            }
        }
        Ok(())
    }

    /// The class is one of the `WARN_` numbers, with flags if needed.
    pub(crate) fn warn<M: AsRef<[u8]>>(&mut self, class: u32, msg: M) -> Result<(), Halt> {
        self.error(ERR_WARNING | class, msg)
    }

    pub(crate) fn nonfatal<M: AsRef<[u8]>>(&mut self, msg: M) -> Result<(), Halt> {
        self.error(ERR_NONFATAL, msg)
    }

    pub(crate) fn nonfatalf<M: AsRef<[u8]>>(&mut self, flags: u32, msg: M) -> Result<(), Halt> {
        self.error(ERR_NONFATAL | flags, msg)
    }

    pub(crate) fn nonfatal_errno<M: AsRef<[u8]>>(
        &mut self,
        msg: M,
        errno: &io::Error,
    ) -> Result<(), Halt> {
        self.error_with(ERR_NONFATAL | ERR_PERROR, msg.as_ref(), strerror(errno))
    }

    pub(crate) fn info<M: AsRef<[u8]>>(&mut self, level: u32, msg: M) -> Result<(), Halt> {
        self.error(ERR_INFO | level.wrapping_shl(WARN_SHR), msg)
    }

    pub(crate) fn fatal<M: AsRef<[u8]>>(&mut self, msg: M) -> Halt {
        self.fatalf(0, msg)
    }

    pub(crate) fn fatalf<M: AsRef<[u8]>>(&mut self, flags: u32, msg: M) -> Halt {
        // An error of this severity always ends the session.
        match self.error(ERR_FATAL | flags, msg) {
            Err(halt) => halt,
            Ok(()) => Halt { code: 1 },
        }
    }

    pub(crate) fn fatal_errno<M: AsRef<[u8]>>(&mut self, msg: M, errno: &io::Error) -> Halt {
        match self.error_with(ERR_FATAL | ERR_PERROR, msg.as_ref(), strerror(errno)) {
            Err(halt) => halt,
            Ok(()) => Halt { code: 1 },
        }
    }

    pub(crate) fn out_of_memory(&mut self) -> Halt {
        self.critical(ERR_CRITICAL, b"out of memory!")
    }

    /// An error in the assembler itself.
    pub(crate) fn panic<M: AsRef<[u8]>>(&mut self, msg: M) -> Halt {
        self.critical(ERR_PANIC, msg.as_ref())
    }

    pub(crate) fn terminate_after_phase(&self) -> bool {
        self.err.worst >= ERR_NONFATAL
    }

    pub(crate) fn pass_final_or_preproc(&self) -> bool {
        matches!(self.pass, Pass::Final | Pass::Preproc)
    }
}
