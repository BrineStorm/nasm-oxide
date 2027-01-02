//! One run of the assembler, from the command line to the output file.

use crate::budget::{Budget, Meter};
use crate::bytes::bfmt;
use crate::cmdline::CmdLine;
use crate::directiv::cpu_level;
use crate::error::{ERR_PASS2, ERR_UNDEAD, ERR_USAGE, ErrFile, ErrState, Halt};
use crate::exprlib::NO_SEG;
use crate::floats::FloatState;
use crate::generated::iflags::{IF_386, IF_DEFAULT, IF_X86_64};
use crate::generated::warnings::{WARN_OTHER, WARN_PHASE};
use crate::host::Host;
use crate::labels::Labels;
use crate::limits::{LIMIT_LINES, LIMIT_MAX, LIMIT_PASSES, LIMIT_STALLED, Limits, default_limits};
use crate::listing::Listing;
use crate::output::dbg::MacroTrace;
use crate::output::{Backend, Dfmt, NULL_DEBUG, backend, dfmt_find};
use crate::parser::ParserState;
use crate::path::set_extension;
use crate::preproc::{PpMode, Predef, Preproc, Tokens};
use crate::quote::quote_filename;
use crate::srcfile::{SrcFile, SrcLocation};
use crate::stdscan::Scan;
use crate::token::{EAF_FS, EAF_GS};
use crate::unwind::{Abi, Unwind};
use crate::x86::tables::Iflags;
use std::collections::{HashMap, HashSet};
use std::io;
use std::sync::Arc;

/// Enough for the deepest nesting that the limits allow, also without optimization. The system
/// gives the memory only when it is used.
const STACK_SIZE: usize = if cfg!(target_pointer_width = "64") {
    128 << 20
} else {
    64 << 20
};

/// Exit code after an error in the assembler itself.
const EXIT_PANIC: u8 = 4;

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum Pass {
    Init,
    /// Only the preprocessor runs.
    Preproc,
    First,
    /// Repeats until the offsets stop changing.
    Opt,
    /// The offsets should not change any more.
    Stab,
    /// Writes the output.
    Final,
}

/// Settings that directives change and every pass starts anew.
pub(crate) struct Globals {
    pub(crate) bits: u8,
    pub(crate) bnd: bool,
    /// The kinds of addresses that are relative without a word about it. These are `EAF_FS`,
    /// `EAF_GS` and `EAF_NOTFSGS` for the rest.
    pub(crate) rel: u32,
    /// The kinds of addresses that a directive decided about.
    pub(crate) reldef: u32,
    pub(crate) dollarhex: bool,
}

impl Globals {
    fn new(bits: u8) -> Globals {
        Globals {
            bits,
            bnd: false,
            rel: 0,
            reldef: EAF_FS | EAF_GS,
            dollarhex: true,
        }
    }
}

/// A segment and an offset in it.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct Location {
    pub(crate) offset: i64,
    pub(crate) segment: i32,
    /// Whether there is a location at all. The preprocessor alone has none.
    pub(crate) known: bool,
}

/// What the assembler knows about debug information.
pub(crate) struct DebugState {
    pub(crate) on: bool,
    pub(crate) format: &'static str,
    /// The line of the source and the segment of the last data.
    pub(crate) place: SrcLocation,
    pub(crate) segment: i32,
    /// The output format is `dbg` and writes debug information.
    pub(crate) trace: bool,
    /// The segment where a pass starts in the format `dbg`.
    pub(crate) init_seg: i32,
    pub(crate) macros: MacroTrace,
}

/// The whole state of a session, which the original keeps in global variables.
pub(crate) struct Core<'h> {
    pub(crate) host: &'h mut (dyn Host + Send),
    pub(crate) cmd: CmdLine,
    pub(crate) err: ErrState,
    pub(crate) src: SrcFile,
    pub(crate) list: Listing,
    pub(crate) debug: DebugState,
    pub(crate) scan: Scan,
    pub(crate) parser: ParserState,
    pub(crate) float: FloatState,
    pub(crate) labels: Labels,
    /// The end of the special text of a symbol, when the scanner has changed the strings in it.
    /// The number is the length that it had before.
    pub(crate) scanned: Option<(usize, Vec<u8>)>,
    pub(crate) pp: Preproc,
    pub(crate) tk: Tokens,
    pub(crate) meter: Meter,
    pub(crate) limits: Limits,
    pub(crate) cmdline_limits: Limits,
    pub(crate) pass: Pass,
    /// The number of the pass.
    passn: i64,
    /// The time of the start in seconds, for the file header.
    pub(crate) start_time: i64,
    pub(crate) local_time: i64,
    pub(crate) globl: Globals,
    pub(crate) cpu: Iflags,
    pub(crate) cmd_cpu: Iflags,
    next_seg: i32,
    /// The current place in the output.
    pub(crate) location: Location,
    pub(crate) in_absolute: bool,
    /// The place after the directive `ABSOLUTE`.
    pub(crate) absolute: Location,
    /// The ends of the segments.
    offsets: HashMap<i32, i64>,
    /// Labels that moved in this pass.
    pub(crate) global_offset_changed: u64,
    /// The text after the bracket of the directive.
    pub(crate) directive_tail: Vec<u8>,
    /// The contents of the output file while it is open.
    pub(crate) out: Option<Vec<u8>>,
    pub(crate) depend_list: Option<Vec<Vec<u8>>>,
    /// The same names, to find the ones that repeat.
    pub(crate) depend_seen: HashSet<Vec<u8>>,
    /// The name and the contents of the last file of `INCBIN`.
    pub(crate) incbin: Option<(Vec<u8>, Arc<[u8]>)>,
    /// The output format while the preprocessor reads a line of a pass.
    pub(crate) lent: Option<Box<dyn Backend>>,
}

/// Year, month and day, then hour, minute and second.
pub(crate) fn date_and_time(time: i64) -> ([i64; 3], [i64; 3]) {
    // 400 years always have the same number of days.
    let days = time.div_euclid(86_400);
    let mut year = days
        .div_euclid(146_097)
        .wrapping_mul(400)
        .wrapping_add(1970);
    let mut days = days.rem_euclid(146_097);
    let leap = |year: i64| year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
    loop {
        let length = if leap(year) { 366 } else { 365 };
        if days < length {
            break;
        }
        days = days.wrapping_sub(length);
        year = year.wrapping_add(1);
    }
    let february = if leap(year) { 29 } else { 28 };
    let mut month = 1i64;
    for length in [31, february, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31] {
        if days < length {
            break;
        }
        days = days.wrapping_sub(length);
        month = month.wrapping_add(1);
    }
    let seconds = time.rem_euclid(86_400);
    let time = [seconds / 3600, seconds / 60 % 60, seconds % 60];
    ([year, month, days.wrapping_add(1)], time)
}

/// Runs the assembler like the program `nasm` and returns its exit code. The first argument is
/// the name of the program. The memory and the steps have the limits of [`Budget::default`].
pub fn run(args: &[Vec<u8>], host: &mut (dyn Host + Send)) -> u8 {
    run_with(args, host, &Budget::default())
}

/// The same as [`run`] with other limits.
///
/// The session has a thread of its own with a large stack. WebAssembly has no threads, so the
/// session uses the stack of the caller there, and deep nesting needs a larger one than the
/// default. The linker option `-zstack-size` sets it.
pub fn run_with(args: &[Vec<u8>], host: &mut (dyn Host + Send), budget: &Budget) -> u8 {
    run_named(args, host, budget).0
}

/// The same, with the name from the option `-Z`.
pub(crate) fn run_named(
    args: &[Vec<u8>],
    host: &mut (dyn Host + Send),
    budget: &Budget,
) -> (u8, Option<Vec<u8>>) {
    if cfg!(target_family = "wasm") {
        return session(args, host, budget);
    }
    let code = std::thread::scope(|scope| {
        std::thread::Builder::new()
            .stack_size(STACK_SIZE)
            .spawn_scoped(scope, || session(args, host, budget))
            .map(|thread| thread.join().unwrap_or((EXIT_PANIC, None)))
    });
    code.unwrap_or_else(|error| {
        let text = format!("nasm: fatal: unable to start a thread: {error}\n");
        host.stderr(text.as_bytes());
        (EXIT_PANIC, None)
    })
}

fn session(
    args: &[Vec<u8>],
    host: &mut (dyn Host + Send),
    budget: &Budget,
) -> (u8, Option<Vec<u8>>) {
    let cpu = cpu_level(IF_DEFAULT);
    let progname = args.first().filter(|name| !name.is_empty());
    let mut cx = Core {
        host,
        cmd: CmdLine::new(progname.map_or(b"nasm", |name| name)),
        err: ErrState::default(),
        src: SrcFile::default(),
        list: Listing::default(),
        debug: DebugState {
            on: false,
            format: NULL_DEBUG.shortname,
            place: SrcLocation::default(),
            segment: NO_SEG,
            trace: false,
            init_seg: 0,
            macros: MacroTrace::default(),
        },
        scan: Scan::default(),
        parser: ParserState::default(),
        float: FloatState::default(),
        labels: Labels::default(),
        scanned: None,
        pp: Preproc::default(),
        tk: Tokens::default(),
        meter: Meter::new(*budget),
        limits: default_limits(),
        cmdline_limits: [0; LIMIT_MAX],
        pass: Pass::Init,
        passn: 0,
        start_time: 0,
        local_time: 0,
        globl: Globals::new(0),
        cpu,
        cmd_cpu: cpu,
        next_seg: 2,
        location: Location::default(),
        in_absolute: false,
        absolute: Location::default(),
        offsets: HashMap::new(),
        global_offset_changed: 0,
        directive_tail: Vec::new(),
        out: None,
        depend_list: None,
        depend_seen: HashSet::new(),
        incbin: None,
        lent: None,
    };
    let code = match cx.main(args.get(1..).unwrap_or_default()) {
        Ok(()) => u8::from(cx.terminate_after_phase()),
        Err(halt) => halt.code,
    };
    if cx.err.file == ErrFile::File {
        if let Some(name) = &cx.cmd.errname {
            // There is no place left to report a failure.
            let _ = cx.host.write(name, &cx.err.file_text);
        }
    }
    (code, cx.cmd.errname)
}

impl Core<'_> {
    pub(crate) fn pass_count(&self) -> i64 {
        self.passn
    }

    /// A number for a new segment. The number after it is the base of the segment.
    pub(crate) fn seg_alloc(&mut self) -> i32 {
        let segment = self.next_seg;
        self.next_seg = segment.wrapping_add(2);
        self.meter.keep(1024);
        segment
    }

    /// Goes to the end of a segment and returns the offset there.
    pub(crate) fn switch_segment(&mut self, segment: i32) -> i64 {
        self.in_absolute = segment == NO_SEG;
        self.location.segment = segment;
        self.location.offset = if self.in_absolute {
            self.absolute.offset
        } else {
            self.offsets.get(&segment).copied().unwrap_or(0)
        };
        self.location.offset
    }

    pub(crate) fn increment_offset(&mut self, delta: i64) -> i64 {
        let offset = self.location.offset.wrapping_add(delta);
        if delta != 0 {
            self.location.offset = offset;
            if self.in_absolute {
                self.absolute.offset = offset;
            } else {
                self.offsets.insert(self.location.segment, offset);
            }
        }
        offset
    }

    fn main(&mut self, args: &[Vec<u8>]) -> Result<(), Halt> {
        self.parse_cmdline(args, 1)?;
        if self.terminate_after_phase() {
            return Ok(());
        }
        let ofmt = self.cmd.ofmt;
        let dfmt = match &self.cmd.debug_format {
            _ if !self.cmd.using_debug_info => &NULL_DEBUG,
            None => ofmt.debug_formats.first().unwrap_or(&NULL_DEBUG),
            Some(name) => match dfmt_find(ofmt, name) {
                Some(format) => format,
                None => {
                    let msg = bfmt!(
                        "unrecognized debug format `",
                        name,
                        "' for output format `",
                        ofmt.shortname,
                        "'"
                    );
                    return Err(self.fatalf(ERR_USAGE, msg));
                }
            },
        };

        self.define_macros(dfmt);
        self.parse_cmdline(args, 2)?;
        if self.terminate_after_phase() {
            return Ok(());
        }
        self.err.init();
        self.cmdline_limits = self.limits;

        let mode = self.cmd.mode;
        let windows = self.host.windows_paths();
        let inname = self.cmd.inname.clone().unwrap_or_default();
        if self.cmd.depend_file.is_none() && (mode.normal || mode.preprocess) {
            self.cmd.depend_file = Some(match &self.cmd.outname {
                Some(name) => bfmt!(name, ".d"),
                None => set_extension(&inname, ".d", windows),
            });
        }
        if self.cmd.outname.is_none() && !mode.preprocess {
            let mut name = set_extension(&inname, ofmt.extension, windows);
            let same = name == inname;
            if same {
                name = b"nasm.out".to_vec();
            }
            self.cmd.outname = Some(name.clone());
            if same {
                let msg = bfmt!(
                    "default output file same as input, using `",
                    name,
                    "' for output\n"
                );
                self.warn(WARN_OTHER, msg)?;
            }
        }
        if mode.depend {
            self.depend_list = Some(Vec::new());
        }
        if self.cmd.depend_target.is_none() {
            let name = self.cmd.outname.as_deref();
            self.cmd.depend_target = name.map(|name| self.cmd.quote_for_make(name));
        }
        self.globl = Globals::new(self.cmd.bits);

        if !mode.normal {
            if mode.preprocess {
                self.preprocess_file(&inname)?;
            } else {
                self.err.pass_start(true);
                if self.cmd.depend_missing_ok {
                    // The missing files may be generated later, so only the names count.
                    self.cmd.include_path.clear();
                }
                self.pp_reset(&inname, PpMode::Deps)?;
                while self.pp_getline()?.is_some() {}
                self.pp_cleanup_pass()?;
                self.err.pass_end();
            }
            return self.finish_dependencies();
        }
        let Some(mut backend) = backend(ofmt) else {
            return Err(self.panic("output format without a backend"));
        };
        if self.cmd.unwind {
            let abi = match ofmt.shortname {
                "win64" => Some(Abi::Windows),
                "elf64" => Some(Abi::SystemV),
                _ => None,
            };
            if let Some(abi) = abi {
                backend = Box::new(Unwind::new(backend, abi));
            } else {
                let msg = "`--unwind' has no effect on formats other than `win64' and `elf64'";
                self.warn(WARN_OTHER, msg)?;
            }
        }

        let outname = self.cmd.outname.clone().unwrap_or_default();
        if let Err(error) = self.host.open(&outname) {
            let msg = bfmt!("unable to open output file `", outname, "'");
            return Err(self.fatal_errno(msg, &error));
        }
        self.out = Some(Vec::new());
        backend.init(self)?;
        if !dfmt.is_null() {
            self.debug.on = true;
            self.debug.trace = ofmt.traces;
            self.debug.format = dfmt.shortname;
            backend.debug_init(self, dfmt)?;
        }
        let mut backend = self.assemble_file(backend, &inname)?;
        if !self.terminate_after_phase() {
            backend.cleanup(self)?;
            if let Err(error) = self.write_output() {
                let msg = bfmt!("write error on output file `", outname, "'");
                self.nonfatal_errno(msg, &error)?;
            }
        }
        self.close_output(self.terminate_after_phase());
        self.finish_dependencies()
    }

    fn finish_dependencies(&mut self) -> Result<(), Halt> {
        if let Some(list) = self.depend_list.take() {
            if !self.terminate_after_phase() {
                self.emit_dependencies(&list)?;
            }
        }
        Ok(())
    }

    /// The name of the assembler in debug information.
    pub(crate) fn signature(&self) -> &'static str {
        if self.cmd.reproducible {
            "NASM"
        } else {
            "NASM 3.02"
        }
    }

    /// The name of the assembler in comments of object files.
    pub(crate) fn comment(&self) -> &'static str {
        if self.cmd.reproducible {
            "The Netwide Assembler"
        } else {
            "The Netwide Assembler 3.02"
        }
    }

    /// Defines the macros with the time and the formats.
    fn define_macros(&mut self, dfmt: &Dfmt) {
        let mut macros = Vec::new();
        if let Some((now, zone)) = self.host.now() {
            self.start_time = now;
            self.local_time = now.saturating_add(zone);
            for (prefix, time) in [("", now.saturating_add(zone)), ("UTC_", now)] {
                let ([year, month, day], [hour, minute, second]) = date_and_time(time);
                macros.push(format!(
                    "__?{prefix}DATE?__=\"{year:04}-{month:02}-{day:02}\""
                ));
                macros.push(format!(
                    "__?{prefix}DATE_NUM?__={year:04}{month:02}{day:02}"
                ));
                macros.push(format!(
                    "__?{prefix}TIME?__=\"{hour:02}:{minute:02}:{second:02}\""
                ));
                macros.push(format!(
                    "__?{prefix}TIME_NUM?__={hour:02}{minute:02}{second:02}"
                ));
            }
            macros.push(format!("__?POSIX_TIME?__={now}"));
        }
        macros.push(format!("__?OUTPUT_FORMAT?__={}", self.cmd.ofmt_name));
        if !dfmt.is_null() {
            macros.push(format!("__?DEBUG_FORMAT?__={}", dfmt.shortname));
        }
        let macros = macros.into_iter().map(|text| Predef::Define(text.into()));
        self.pp.predef.extend(macros);
    }

    /// Writes the source after the preprocessor.
    fn preprocess_file(&mut self, inname: &[u8]) -> Result<(), Halt> {
        if let Some(name) = self.cmd.outname.clone() {
            if let Err(error) = self.host.open(&name) {
                let msg = bfmt!("unable to open output file `", name, "'");
                return Err(self.fatal_errno(msg, &error));
            }
            self.out = Some(Vec::new());
        }
        self.location.known = false;
        self.pass = Pass::Preproc;
        self.pp_reset(inname, PpMode::Preproc)?;
        self.err.pass_start(true);

        let mut file = None;
        let mut quoted = quote_filename(b"");
        let mut lineno = 0i32;
        let mut lineinc = 0i32;
        while let Some(line) = self.pp_getline()? {
            let place = self.src.place();
            let mut text = Vec::new();
            if file != place.filename {
                file = place.filename;
                lineno = -1;
                lineinc = i32::from(file.is_some());
                quoted = quote_filename(file.map_or(b"", |file| self.src.name(file)));
            } else if lineinc != 0 {
                if lineno.wrapping_add(lineinc) == place.lineno {
                    // An empty line stands for the one that is missing.
                    text.push(b'\n');
                    lineno = lineno.wrapping_add(lineinc);
                } else if lineno.wrapping_sub(lineinc) == place.lineno {
                    // Probably a macro.
                    lineinc = 0;
                }
            } else if lineno.wrapping_add(1) == place.lineno {
                lineinc = 1;
            }
            if !line.is_empty() || lineno != -1 {
                if lineno != place.lineno {
                    let sign = if lineinc < 0 { "" } else { "+" };
                    #[rustfmt::skip]
                    text.extend(bfmt!("%line ", place.lineno, sign, lineinc, " ", quoted, "\n"));
                }
                lineno = place.lineno.wrapping_add(lineinc);
                text.extend_from_slice(&line);
                text.push(b'\n');
            }
            self.meter.add(text.len() as u64);
            match &mut self.out {
                Some(out) => out.extend(text),
                None => self.host.stdout(&text),
            }
        }
        self.pp_cleanup_pass()?;
        self.err.pass_end();
        let failed = self.terminate_after_phase();
        if !failed {
            if let Err(error) = self.write_output() {
                let name = self.cmd.outname.clone().unwrap_or_default();
                self.nonfatal_errno(bfmt!("write error on output file `", name, "'"), &error)?;
            }
        }
        self.close_output(failed);
        Ok(())
    }

    /// Takes the contents of the output file. The file stays open, so that it goes away after a
    /// fatal error.
    pub(crate) fn take_out(&mut self) -> Vec<u8> {
        self.out.as_mut().map(std::mem::take).unwrap_or_default()
    }

    fn write_output(&mut self) -> io::Result<()> {
        match (&self.cmd.outname, &self.out) {
            (Some(name), Some(contents)) => self.host.write(name, contents),
            _ => Ok(()),
        }
    }

    /// After an error the output file goes away, unless an option keeps it.
    pub(crate) fn close_output(&mut self, error: bool) {
        if self.out.is_some() && error {
            // The error that led here is already reported.
            let _ = match &self.cmd.outname {
                Some(name) if !self.cmd.keep_all => self.host.remove(name),
                _ => self.write_output(),
            };
        }
        self.out = None;
    }

    pub(crate) fn print_final_report(&mut self, failure: bool) -> Result<(), Halt> {
        if self.err.verbose_info < 1 || self.pass < Pass::First {
            return Ok(());
        }
        let last = match self.pass {
            Pass::Stab => 1,
            Pass::Final => 2,
            _ => 0i64,
        };
        let count = self.passn.wrapping_sub(1).wrapping_sub(last);
        let state = if failure { "failed" } else { "completed" };
        let msg = bfmt!("assembly ", state, " after 1+", count, "+", last, " passes");
        self.info(1, msg)
    }

    fn remove_listing(&mut self) {
        if let Some(name) = &self.cmd.listname {
            if !self.cmd.keep_all {
                // It may not exist yet.
                let _ = self.host.remove(name);
            }
        }
    }

    /// The next line of a pass. Its expressions may ask the output format about segments.
    fn next_line(&mut self, be: &mut Option<Box<dyn Backend>>) -> Result<Option<Vec<u8>>, Halt> {
        self.lent = be.take();
        let line = self.pp_getline();
        *be = self.lent.take();
        line
    }

    fn assemble_file(
        &mut self,
        mut be: Box<dyn Backend>,
        inname: &[u8],
    ) -> Result<Box<dyn Backend>, Halt> {
        self.limits = self.cmdline_limits;
        match self.cmd.bits {
            32 if !self.cmd_cpu.cpu_level_ok(IF_386) => {
                let msg = "command line: 32-bit segment size requires a higher cpu";
                return Err(self.fatal(msg));
            }
            64 if !self.cmd_cpu.cpu_level_ok(IF_X86_64) => {
                let msg = "command line: 64-bit segment size requires a higher cpu";
                return Err(self.fatal(msg));
            }
            _ => {}
        }
        self.remove_listing();

        let mut prev_offset_changed = i64::MAX as u64;
        let mut stall_count = 0i64;
        while !self.terminate_after_phase() && self.pass != Pass::Final {
            self.passn = self.passn.wrapping_add(1);
            self.pass = match self.pass {
                Pass::Init | Pass::Preproc => Pass::First,
                Pass::First => Pass::Opt,
                Pass::Opt if self.global_offset_changed != 0 => Pass::Opt,
                Pass::Opt => Pass::Stab,
                Pass::Stab | Pass::Final => Pass::Final,
            };
            let last = self.pass == Pass::Final;
            self.err.pass_start(last);
            self.global_offset_changed = 0;
            self.err.never = if last { 0 } else { ERR_PASS2 };
            self.globl = Globals::new(self.cmd.bits);
            self.cpu = self.cmd_cpu;
            if let Some(name) = self.cmd.listname.clone() {
                if last || self.list.every_pass() {
                    self.list_init(&name)?;
                } else if self.list.active() {
                    self.list_cleanup();
                    self.remove_listing();
                }
            }

            if self.pass != Pass::First {
                self.offsets.clear();
            }
            self.location = Location {
                offset: 0,
                segment: NO_SEG,
                known: true,
            };
            be.reset(self)?;
            let mut bits = self.globl.bits;
            let segment = be.section(self, None, &mut bits)?;
            self.globl.bits = bits;
            self.switch_segment(segment);
            let mode = if last { PpMode::Final } else { PpMode::Normal };
            self.pp_reset(inname, mode)?;
            let mut lines = 0i64;
            loop {
                let mut lent = Some(be);
                let line = self.next_line(&mut lent)?;
                let Some(back) = lent else {
                    return Err(self.panic("output format without a backend"));
                };
                be = back;
                let Some(line) = line else {
                    break;
                };
                lines = lines.wrapping_add(1);
                let limit = self.limit(LIMIT_LINES);
                if lines > limit {
                    let msg = bfmt!("overall line count exceeds the maximum ", limit, "\n");
                    return Err(self.fatal(msg));
                }
                if !self.process_directives(be.as_mut(), &line)? {
                    let insn = self.parse_line(be.as_mut(), &line, self.globl.bits)?;
                    self.process_insn(be.as_mut(), insn)?;
                }
            }
            self.pp_cleanup_pass()?;

            if self.global_offset_changed != 0 {
                match self.pass {
                    Pass::Opt => {
                        if self.global_offset_changed < prev_offset_changed {
                            prev_offset_changed = self.global_offset_changed;
                            stall_count = 0;
                        } else {
                            stall_count = stall_count.wrapping_add(1);
                        }
                        if stall_count > self.limit(LIMIT_STALLED)
                            || self.passn >= self.limit(LIMIT_PASSES)
                        {
                            let msg = bfmt!(
                                "unable to find valid values for all labels after ",
                                self.passn,
                                " passes; stalled for ",
                                stall_count,
                                ", giving up."
                            );
                            self.nonfatalf(ERR_UNDEAD, msg)?;
                            let msg = "Possible causes: recursive EQUs, macro abuse.";
                            self.nonfatalf(ERR_UNDEAD, msg)?;
                        }
                    }
                    Pass::Stab => {
                        let msg = "phase error during stabilization pass, hoping for the best";
                        self.warn(WARN_PHASE | ERR_UNDEAD, msg)?;
                    }
                    Pass::Final => {
                        self.nonfatalf(ERR_UNDEAD, "phase error during code generation pass")?;
                    }
                    _ => {}
                }
            }
            self.err.pass_end();
        }
        self.print_final_report(self.terminate_after_phase())?;
        self.list_cleanup();
        Ok(be)
    }

    /// Writes the rules for `make`.
    fn emit_dependencies(&mut self, list: &[Vec<u8>]) -> Result<(), Halt> {
        let (wrap, nulltarget) = if self.cmd.wmake {
            (" &\n ", "\t%null\n")
        } else {
            (" \\\n ", "")
        };
        let target = self.cmd.depend_target.as_deref();
        let mut text = bfmt!(target.unwrap_or(b"(null)"), " :");
        let mut linepos = text.len();
        for name in list {
            let name = self.cmd.quote_for_make(name);
            if linepos.saturating_add(name.len()) > 62 && linepos > 1 {
                text.extend(wrap.bytes());
                linepos = 1;
            }
            text.push(b' ');
            text.extend_from_slice(&name);
            linepos = linepos.saturating_add(name.len()).saturating_add(1);
        }
        text.extend(b"\n\n");
        if self.cmd.depend_emit_phony {
            for name in list {
                let name = self.cmd.quote_for_make(name);
                text.extend(bfmt!(name, " :\n", nulltarget, "\n"));
            }
        }
        match self.cmd.depend_file.clone() {
            Some(file) if file != b"-" => {
                if self.host.write(&file, &text).is_err() {
                    let msg = bfmt!("unable to write dependency file `", file, "'");
                    self.nonfatal(msg)?;
                }
            }
            _ => self.host.stdout(&text),
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::date_and_time;

    #[test]
    fn dates() {
        assert_eq!(date_and_time(0), ([1970, 1, 1], [0, 0, 0]));
        assert_eq!(date_and_time(-1), ([1969, 12, 31], [23, 59, 59]));
        assert_eq!(date_and_time(951_782_400), ([2000, 2, 29], [0, 0, 0]));
        assert_eq!(date_and_time(4_107_542_400), ([2100, 3, 1], [0, 0, 0]));
        assert_eq!(date_and_time(1_000_000_000), ([2001, 9, 9], [1, 46, 40]));
    }
}
