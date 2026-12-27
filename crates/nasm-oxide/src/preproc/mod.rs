//! The preprocessor. It expands macros and gives the lines for the assembler.

use crate::bytes::bfmt;
use crate::error::{ERR_HERE, ERR_NO_SEVERITY, ERR_NOFILE, ERR_PP_LISTMACRO, ERR_PP_PRECOND, Halt};
use crate::generated::stdmac::{FORMAT_MACROS, STD_NASM, STD_TASM, STD_VERSION, USE_PACKAGES};
use crate::host::strerror;
use crate::listing::ListType;
use crate::session::{Core, Pass};
use crate::srcfile::SrcLocation;
use crate::token::*;
use exec::Stack;
use include::{CondState, Files, Include, Packages, Source};
use mmacro::{Line, MMacro, MacroDeadman, NL_LINE, NL_LIST};
use smacro::Deadman;
use state::{Context, SMacros, Table};
use stdmac::list_options;
use tok::List;

mod cond;
mod directives;
mod exec;
mod include;
mod mmacro;
mod smacro;
mod state;
mod stdmac;
mod tok;
mod tokenize;

pub(crate) use tok::Tokens;
pub(crate) use tokenize::PpScan;

/// Text from the command line that comes before the source.
#[derive(Debug, PartialEq, Eq)]
pub(crate) enum Predef {
    Include(Vec<u8>),
    Define(Vec<u8>),
    Undefine(Vec<u8>),
    /// A directive and what follows it.
    Command(Option<&'static str>, Vec<u8>),
}

/// What the preprocessor works for.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum PpMode {
    /// Only the list of dependencies.
    Deps,
    /// A pass that writes no output.
    Normal,
    /// The pass that writes the output.
    Final,
    /// The text after the preprocessor.
    Preproc,
}

#[derive(Default)]
pub(crate) struct Preproc {
    pub(crate) predef: Vec<Predef>,
    /// The files that are being read, the innermost one last.
    istk: Vec<Include>,
    contexts: Vec<Context>,
    smacros: Table,
    smac: SMacros,
    mmacros: Table,
    mmac: Vec<MMacro>,
    mmac_free: Vec<usize>,
    files: Files,
    packages: Packages,
    /// Which packages of `%use` were read.
    use_loaded: Vec<bool>,
    smacro_deadman: Deadman,
    mmacro_deadman: MacroDeadman,
    /// The number for the next context or macro call.
    unique: u64,
    sane_empty_expansion: bool,
    noaliases: bool,
    list_smacros: bool,
    /// Macros and files go into the trace of the format `dbg`.
    trace: bool,
    indirect_depth: u32,
    /// How many macro calls are being expanded inside each other.
    smacro_depth: u32,
    /// The options of the command line are still to be read.
    do_predef: bool,
    /// The macro or the repeated block that is being read.
    defining: Option<usize>,
    nested_mac_count: u32,
    nested_rep_count: u32,
    /// The current line comes after `%exitmacro` or in a condition that is not true.
    suppressed: bool,
    deps: bool,
    stack: Stack,
    /// The lines of macros, both defined and waiting.
    lines: usize,
}

impl Preproc {
    pub(crate) fn memory(&self) -> u64 {
        let conds = self.istk.last().map_or(0, |istk| istk.conds.len());
        let lines = self.lines.saturating_mul(size_of::<Line>());
        let mmacros = self
            .mmac
            .len()
            .saturating_mul(size_of::<MMacro>().saturating_add(200));
        let sum = conds.saturating_add(lines).saturating_add(mmacros) as u64;
        sum.saturating_add(self.smac.memory())
    }
}

/// The text of the option `-d` as in the directive `%define`.
fn define_text(text: &[u8]) -> Vec<u8> {
    let mut text = text.to_vec();
    if let Some(equals) = text.iter_mut().find(|byte| **byte == b'=') {
        *equals = b' ';
    }
    text
}

impl Core<'_> {
    /// Opens the source for a pass.
    pub(crate) fn pp_reset(&mut self, file: &[u8], mode: PpMode) -> Result<(), Halt> {
        self.pp_free();
        self.meter.pass_start();
        self.pp.defining = None;
        self.pp.nested_mac_count = 0;
        self.pp.nested_rep_count = 0;
        self.pp.unique = 0;
        self.pp.noaliases = false;
        self.pp.sane_empty_expansion = false;
        self.pp.list_smacros = !self.cmd.trivial && self.list.option(b's');
        self.pp.trace = !self.cmd.trivial && self.debug.trace && self.pass == Pass::Final;
        self.pp.use_loaded = vec![false; USE_PACKAGES.len()];
        self.pp.deps = mode == PpMode::Deps;
        self.pp.do_predef = false;

        let text = match self.read_source(file)? {
            Ok(text) => text,
            Err(error) => {
                let error = strerror(&error);
                let msg = bfmt!("unable to open input file `", file, "' ", error);
                return Err(self.fatalf(ERR_NOFILE, msg));
            }
        };
        self.src.set(0, file);
        let mut include = Include::new(Source::File { text, offset: 0 }, self.src.place());
        include.lineinc = 1;
        self.meter.add(include.memory());
        self.pp.istk.push(include);
        if self.pp.trace {
            self.trace_include(true, SrcLocation::default(), self.src.place());
        }
        self.add_dependency(file);
        if self.cmd.trivial {
            return Ok(());
        }

        self.pp_start_stdmac();
        self.add_magic()?;
        if self.cmd.tasm {
            self.pp.packages.add(&STD_TASM);
        }
        self.pp.packages.add(&STD_NASM);
        self.pp.packages.add(&STD_VERSION);
        let format = self.cmd.ofmt.shortname;
        if let Some((_, macros)) = FORMAT_MACROS.iter().find(|(name, _)| *name == format) {
            self.pp.packages.add(macros);
        }
        let limits = self.limit_names();
        self.define_smacro(b"__?NASM_LIMITS?__", true, limits, None)?;
        let options = list_options(self.list.cmdline_options());
        let options = self.make_tok_qstr(None, &options);
        self.define_smacro(b"__?LIST_OPTIONS_DEFAULT?__", true, Some(options), None)?;
        self.pp.do_predef = true;
        let pass = match mode {
            PpMode::Deps => 0,
            PpMode::Normal => 1,
            PpMode::Final => 2,
            PpMode::Preproc => 3,
        };
        let pass = self.make_tok_num(None, pass);
        self.define_smacro(b"__?PASS?__", true, Some(pass), None)?;
        Ok(())
    }

    /// Frees everything that a pass made.
    fn pp_free(&mut self) {
        self.pp.istk.clear();
        self.pp.contexts.clear();
        self.pp.smacros.clear();
        self.pp.smac.clear();
        self.pp.mmacros.clear();
        self.pp.mmac.clear();
        self.pp.mmac_free.clear();
        self.pp.packages.clear();
        self.pp.lines = 0;
        self.tk.clear();
    }

    /// Remembers an option for the start of a pass. Its text is read at once, so this is the time
    /// of the messages about it.
    pub(crate) fn add_predef(&mut self, predef: Predef) -> Result<(), Halt> {
        let list = match &predef {
            Predef::Include(_) => None,
            Predef::Define(text) => self.tokenize(&define_text(text))?,
            Predef::Undefine(text) | Predef::Command(_, text) => self.tokenize(text)?,
        };
        self.tk.free_list(list);
        self.pp.predef.push(predef);
        Ok(())
    }

    /// Makes directives of the options from the command line.
    fn inject_predefs(&mut self) -> Result<(), Halt> {
        self.err.quiet = true;
        let result = self.make_predefs();
        self.err.quiet = false;
        result
    }

    fn make_predefs(&mut self) -> Result<(), Halt> {
        self.pp.do_predef = false;
        let predefs = std::mem::take(&mut self.pp.predef);
        for predef in predefs.iter().rev() {
            let (directive, rest): (Option<&str>, List) = match predef {
                Predef::Include(name) => {
                    let name = self.tk.new_token(None, TOKEN_INTERNAL_STR, name);
                    (Some("%include"), Some(name))
                }
                Predef::Define(text) => {
                    let text = define_text(text);
                    (Some("%define"), self.tokenize(&text)?)
                }
                Predef::Undefine(text) => (Some("%undef"), self.tokenize(text)?),
                Predef::Command(directive, text) => (*directive, self.tokenize(text)?),
            };
            let mut first = rest;
            if let Some(directive) = directive {
                let white = self.tk.new_white(rest);
                let head = self.tokenize(directive.as_bytes())?;
                first = match self.tk.last(head) {
                    Some(last) => {
                        self.tk.set_next(last, Some(white));
                        head
                    }
                    None => Some(white),
                };
            }
            self.pp.lines = self.pp.lines.saturating_add(1);
            if let Some(istk) = self.pp.istk.last_mut() {
                istk.expansion.push(Line {
                    first,
                    ..Line::default()
                });
            }
        }
        self.pp.predef = predefs;
        Ok(())
    }

    /// Reads a line of the innermost file.
    fn read_line(&mut self) -> Result<Option<Vec<u8>>, Halt> {
        let Some(istk) = self.pp.istk.last_mut() else {
            return Ok(None);
        };
        let line = match istk.source {
            Source::File { .. } => {
                let line = istk.line();
                self.src.set_linnum(istk.place.lineno);
                line
            }
            Source::Stdmac => self.pp.packages.line().map(<[u8]>::to_vec),
        };
        let (nolist, lineno) = (istk.nolist, istk.place.lineno);
        match &line {
            Some(line) if nolist == 0 => self.list.line(ListType::Read, lineno, line),
            None if self.pp.do_predef => self.inject_predefs()?,
            _ => {}
        }
        Ok(line)
    }

    /// Ends a macro or a repeated block, or starts the block again.
    fn finish_macro(&mut self, end: &Line, number: usize) -> Result<(), Halt> {
        let Some(mmac) = self.pp.mmac.get_mut(number) else {
            if let Some(istk) = self.pp.istk.last_mut() {
                istk.expansion.pop();
            }
            return Ok(());
        };
        let named = mmac.name.is_some();
        if !named && mmac.in_progress > 1 && !end.suppressed {
            mmac.in_progress = mmac.in_progress.wrapping_sub(1);
            self.push_body(number);
            return Ok(());
        }
        let (nolist, mstk) = (mmac.nolist, mmac.mstk);
        let name = mmac.name.clone();
        if let Some(open) = self.pp.defining {
            let open = self.pp.mmac.get(open);
            if open.is_some_and(|open| open.name.is_some()) {
                return Err(self.panic("defining with name in expansion"));
            }
        }
        if self.pp.defining.is_some() {
            if let Some(name) = name {
                let msg = bfmt!(
                    "`%rep' without `%endrep' within expansion of macro `",
                    name,
                    "'"
                );
                return Err(self.fatal(msg));
            }
        }
        if named {
            let levels = self.pp.mmacro_deadman.levels.wrapping_sub(1);
            self.pp.mmacro_deadman.levels = levels;
            if levels == 0 {
                self.pp.mmacro_deadman = MacroDeadman::default();
            }
            self.clear_mmacro(number);
        }
        let Some(istk) = self.pp.istk.last_mut() else {
            return Ok(());
        };
        if nolist & NL_LINE != 0 {
            istk.noline = istk.noline.saturating_sub(1);
        } else if istk.noline == 0 {
            if self.src.macro_current() == Some(number) {
                self.src.macro_pop();
            }
            self.src.update(end.place);
        }
        let mut traced = false;
        if nolist & NL_LIST != 0 {
            istk.nolist = istk.nolist.saturating_sub(1);
        } else if istk.nolist == 0 {
            // A macro that called itself has no end in the trace.
            traced = self.pp.trace && named && mstk.mmac != Some(number);
            self.list.downlevel(ListType::Macro);
        }
        istk.place = end.place;
        istk.mstk = mstk;
        istk.expansion.pop();
        if traced {
            let call = self.pp.mmac.get_mut(number);
            let call = call.and_then(|mmac| mmac.trace_call.take());
            self.trace_macro_end(call)?;
        }
        if !named {
            self.free_rep(number);
        }
        Ok(())
    }

    fn check_token_length(&mut self) -> Result<(), Halt> {
        if self.tk.too_long {
            return Err(self.fatal("impossibly large token"));
        }
        Ok(())
    }

    /// The next line that is not a directive, a part of a definition or skipped. Returns
    /// nothing at the end of the source.
    fn pp_tokline(&mut self) -> Result<Option<List>, Halt> {
        loop {
            self.meter.step(1);
            self.check_budget()?;
            let Some(istk) = self.pp.istk.last_mut() else {
                return Ok(None);
            };
            if let Some(end) = istk.expansion.last() {
                if let Some(number) = end.finishes {
                    let end = Line { ..*end };
                    self.finish_macro(&end, number)?;
                    continue;
                }
            }

            let mut suppressed = false;
            let mut list;
            if let Some(line) = istk.expansion.pop() {
                self.pp.lines = self.pp.lines.saturating_sub(1);
                istk.place = line.place;
                suppressed = line.suppressed;
                list = line.first;
                let nolist = istk.nolist;
                if istk.noline == 0 {
                    self.src.update(line.place);
                }
                if nolist == 0 && !suppressed {
                    let text = self.detoken(list, false)?;
                    self.list.line(ListType::Macro, line.place.lineno, &text);
                }
            } else if let Some(text) = self.read_line()? {
                self.meter.step(text.len() >> 4);
                list = self.tokenize(&text)?;
            } else {
                let waiting = self.pp.istk.last();
                if waiting.is_none_or(|istk| istk.expansion.is_empty()) {
                    self.pop_include_stack()?;
                }
                continue;
            }
            self.check_token_length()?;

            let state = self.pp.istk.last().and_then(|istk| istk.conds.last());
            suppressed |= state.is_some_and(|state| !state.emitting());
            self.pp.suppressed = suppressed;
            if self.pp.defining.is_none() && !suppressed {
                list = self.expand_mmac_params(list)?;
            }
            if let Some(output) = self.do_directive(list, suppressed)? {
                if output.is_some() {
                    return Ok(Some(output));
                }
                continue;
            }
            if let Some(number) = self.pp.defining {
                self.add_line(number, list);
                continue;
            }
            if suppressed {
                self.tk.free_list(list);
                continue;
            }
            list = self.expand_smacro(list)?;
            self.check_token_length()?;
            if !self.expand_mmacro(list)? {
                return Ok(Some(list));
            }
        }
    }

    /// Adds a line to the macro that is being read.
    fn add_line(&mut self, number: usize, list: List) {
        let place = self.pp.istk.last().map(|istk| istk.place);
        let mut token = list;
        let mut label = false;
        while token.is_some() {
            label |= self.tk.is(token, TOKEN_MMACRO_PARAM) && self.tk.text(token) == b"%00";
            token = self.tk.next(token);
        }
        if let Some(mmac) = self.pp.mmac.get_mut(number) {
            self.pp.lines = self.pp.lines.saturating_add(1);
            mmac.capture_label |= label && mmac.name.is_some();
            mmac.expansion.push(Line {
                first: list,
                place: place.unwrap_or_default(),
                ..Line::default()
            });
        }
    }

    /// The next line after the preprocessor, or nothing at the end of the source.
    pub(crate) fn pp_getline(&mut self) -> Result<Option<Vec<u8>>, Halt> {
        let Some(list) = self.pp_tokline()? else {
            return Ok(None);
        };
        let line = self.detoken(list, true)?;
        self.tk.free_list(list);
        let listed = self.pp.istk.last().is_some_and(|istk| istk.nolist == 0);
        if listed && !line.is_empty() && self.list.option(b'e') {
            let text = bfmt!(" ;;; ", line);
            self.list.line(ListType::Macro, -1, &text);
        }
        Ok(Some(line))
    }

    pub(crate) fn pp_cleanup_pass(&mut self) -> Result<(), Halt> {
        if let Some(number) = self.pp.defining {
            let name = self.mmacro(number).and_then(|mmac| mmac.name.clone());
            match name {
                Some(name) => {
                    let msg = bfmt!("end of input while still defining macro `", name, "'");
                    self.nonfatal(msg)?;
                }
                None => self.nonfatal("end of input while still in %rep")?,
            }
            self.pp.defining = None;
        }
        while !self.pp.istk.is_empty() {
            self.pop_include_stack()?;
        }
        self.src.update(Default::default());
        if self.pp.trace {
            self.trace_macros()?;
        }
        self.pp_free();
        Ok(())
    }

    /// Whether the preprocessor hides a message, because it skips the line.
    pub(crate) fn pp_suppress_error(&self, severity: u32) -> bool {
        let state = self.pp.istk.last().and_then(|istk| istk.conds.last());
        state.is_some_and(|state| {
            if severity & ERR_PP_PRECOND != 0 {
                *state == CondState::Never
            } else {
                !state.emitting()
            }
        })
    }

    /// Shows the macros that led to a message.
    pub(crate) fn pp_error_list_macros(&mut self, severity: u32) -> Result<(), Halt> {
        let severity = severity | ERR_PP_LISTMACRO | ERR_NO_SEVERITY | ERR_HERE;
        while let Some(number) = self.src.error_down() {
            let Some(mmac) = self.mmacro(number) else {
                break;
            };
            if mmac.nolist & NL_LIST != 0 || mmac.place.filename.is_none() {
                break;
            }
            let name = mmac.name.as_deref().unwrap_or_default();
            let msg = bfmt!("... from macro `", name, "' defined");
            self.error(severity, msg)?;
        }
        self.src.error_reset();
        Ok(())
    }
}
