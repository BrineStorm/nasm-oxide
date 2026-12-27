//! Runs the directives of the preprocessor.

use super::directives::{Directive, Op, directive_or_bogus, tasm_directive};
use super::include::{CondState, INC_NEEDED, INC_OPTIONAL, INC_REQUIRED, Include, Source};
use super::mmacro::{Line, MMacro, NL_LIST};
use super::smacro::{CLEAR_ALLDEFINE, CLEAR_DEFALIAS, CLEAR_DEFINE, CLEAR_MMACRO};
use super::state::{Context, Template, same_name};
use super::stdmac::substr;
use super::tok::{List, TokId};
use super::tokenize::c_str;
use crate::bytes::{at, bfmt, skip_spaces};
use crate::error::{
    ERR_FATAL, ERR_NONFATAL, ERR_NOTE, ERR_PASS2, ERR_PP_PRECOND, ERR_WARNING, Halt,
};
use crate::exprlib::{is_really_simple, is_simple, reloc_value};
use crate::generated::stdmac::USE_PACKAGES;
use crate::generated::warnings::*;
use crate::limits::LIMIT_REP;
use crate::listing::ListType;
use crate::quote::{BADCTL, unquote_with};
use crate::session::Core;
use crate::stdscan::{TokenVal, token_hash};
use crate::token::*;

/// The memory for an entry of the stack of `%push`.
fn context_cost(name: Option<&[u8]>) -> u64 {
    200u64.saturating_add(name.map_or(0, <[u8]>::len) as u64)
}

const COMMA: i32 = b',' as i32;

/// How deep files can include each other.
const INCLUDE_DEPTH: usize = 1000;

/// What `%stacksize`, `%arg` and `%local` know. It stays between passes.
pub(super) struct Stack {
    size: i32,
    pointer: &'static str,
    arg: i32,
    local: i32,
}

impl Default for Stack {
    fn default() -> Stack {
        Stack {
            size: 4,
            pointer: "ebp",
            arg: 8,
            local: 0,
        }
    }
}

/// The size in bytes that a word like `dword` stands for, or zero.
fn parse_size(text: &[u8]) -> i32 {
    let word = token_hash(text);
    if word.kind == TOKEN_SIZE {
        word.second as i32
    } else {
        0
    }
}

/// The name of a package, with its number if there is one.
type Package = (Vec<u8>, Option<usize>);

impl Core<'_> {
    /// Runs the directive in a line. Returns nothing if there is none, and the line stays then.
    /// Otherwise the line is freed, and the result is the line that replaces it.
    pub(super) fn do_directive(
        &mut self,
        line: List,
        suppressed: bool,
    ) -> Result<Option<List>, Halt> {
        if self.tk.is(line, i32::from(b'#')) {
            return self.line_directive(line, line).map(Some);
        }
        let start = self.tk.skip_white(line);
        let directive = match self.tk.kind(start) {
            TOKEN_PREPROC_ID => directive_or_bogus(self.tk.text(start)),
            TOKEN_ID if self.cmd.tasm => tasm_directive(self.tk.text(start)),
            _ => None,
        };
        let (Some(Directive { op, nocase }), Some(token)) = (directive, start) else {
            return Ok(None);
        };
        if op == Op::Line {
            return self.line_directive(line, start).map(Some);
        }
        if self.cmd.trivial {
            self.tk.free_list(line);
            return Ok(Some(None));
        }
        if suppressed && !op.is_condition() {
            return Ok(None);
        }
        if let Some(defining) = self.pp.defining {
            let named = self.mmacro(defining).is_some_and(|def| def.name.is_some());
            let nested_mac = self.pp.nested_mac_count;
            let nested_rep = self.pp.nested_rep_count;
            match op {
                Op::Macro | Op::Rmacro => {
                    self.pp.nested_mac_count = nested_mac.wrapping_add(1);
                    return Ok(None);
                }
                Op::Endmacro if nested_mac > 0 => {
                    self.pp.nested_mac_count = nested_mac.wrapping_sub(1);
                    return Ok(None);
                }
                Op::Endmacro | Op::Endm => {}
                Op::Rep if !named => {
                    self.pp.nested_rep_count = nested_rep.wrapping_add(1);
                    return Ok(None);
                }
                Op::Endrep if !named && nested_rep > 0 => {
                    self.pp.nested_rep_count = nested_rep.wrapping_sub(1);
                    return Ok(None);
                }
                Op::Endrep if !named => {}
                _ => return Ok(None),
            }
        }
        if op.may_be_function() && self.tk.is(self.tk.skip_tok_white(start), i32::from(b'(')) {
            return Ok(None);
        }

        let name = self.tk.text(token).to_vec();
        let rest = self.tk.cut(token);
        self.tk.free_list(line);
        self.run(op, !nocase, &name, rest).map(Some)
    }

    /// Runs a directive with the rest of its line.
    fn run(&mut self, op: Op, casesense: bool, name: &[u8], rest: List) -> Result<List, Halt> {
        match op {
            Op::Pragma => return self.do_pragma(rest),
            Op::Stacksize => self.do_stacksize(name, rest)?,
            Op::Arg | Op::Local => self.do_arg(op == Op::Arg, name, rest)?,
            Op::Clear => self.do_clear_words(name, rest)?,
            Op::Depend => {
                let list = self.pp_do_depend(rest, name)?;
                self.tk.free_list(list);
            }
            Op::Include | Op::Require => self.do_include(op == Op::Require, name, rest)?,
            Op::Use => {
                let Some((package, number)) = self.get_use_pkg(rest, name)? else {
                    return Ok(None);
                };
                let found = number.and_then(|number| {
                    let loaded = self.pp.use_loaded.get_mut(number)?;
                    Some((std::mem::replace(loaded, true), USE_PACKAGES.get(number)?))
                });
                match found {
                    None => {
                        self.nonfatal(bfmt!("unknown `", name, "' package: `", package, "'"))?;
                    }
                    Some((true, _)) => {}
                    Some((false, (_, macros))) => {
                        self.pp_start_stdmac();
                        self.pp.packages.add(macros);
                    }
                }
            }
            Op::Push | Op::Repl | Op::Pop => self.do_context(op, name, rest)?,
            Op::Fatal => self.user_error(ERR_FATAL, "%fatal", rest)?,
            Op::Error => self.user_error(ERR_NONFATAL | ERR_PASS2, "%error", rest)?,
            Op::Warning => {
                self.user_error(ERR_WARNING | WARN_USER | ERR_PASS2, "%warning", rest)?;
            }
            Op::Note => self.user_error(ERR_NOTE, "%note", rest)?,
            Op::If(..) | Op::Elif(..) | Op::Else | Op::Endif => {
                self.do_condition(op, name, rest)?;
            }
            Op::Rmacro | Op::Macro => {
                if op == Op::Rmacro {
                    let instead = if casesense { "%macro" } else { "%imacro" };
                    #[rustfmt::skip]
                    let msg = bfmt!("reserved directive `", name, "', treating as '", instead, "'");
                    self.warn(WARN_PP_RESERVED, msg)?;
                }
                self.start_macro(casesense, name, rest)?;
            }
            Op::Endm | Op::Endmacro => {
                self.tk.free_list(rest);
                let defining = self.pp.defining;
                let Some(number) = defining else {
                    self.nonfatal(bfmt!("`", name, "': not defining a macro"))?;
                    return Ok(None);
                };
                let own = self.mmacro(number).and_then(|def| def.name.clone());
                let Some(own) = own else {
                    self.nonfatal(bfmt!("expected `%endrep' before `", name, "'"))?;
                    return Ok(None);
                };
                let bytes = self.pp.mmacros.add(&own, number);
                self.meter.add(bytes.saturating_add(own.len() as u64));
                self.pp.defining = None;
            }
            Op::Exitmacro => {
                self.tk.free_list(rest);
                self.do_exit_macro(name, true)?;
            }
            Op::Unmacro => self.do_unmacro(casesense, name, rest)?,
            Op::Rotate => self.do_rotate(name, rest)?,
            Op::Rep => self.start_rep(name, rest)?,
            Op::Endrep => {
                self.tk.free_list(rest);
                self.end_rep()?;
            }
            Op::Exitrep => {
                self.tk.free_list(rest);
                let number = self.do_exit_macro(name, false)?;
                if let Some(rep) = self.mmacro_mut(number) {
                    rep.in_progress = 1;
                }
            }
            Op::Aliases => {
                let list = self.expand_smacro(rest)?;
                let default = !self.pp.noaliases;
                self.pp.noaliases = !self.pp_get_boolean_option(list, default)?;
                self.tk.free_list(list);
            }
            Op::Line | Op::Null => self.tk.free_list(rest),
            Op::Define
            | Op::Xdefine
            | Op::Defalias
            | Op::Undef
            | Op::Undefalias
            | Op::Defstr
            | Op::Deftok
            | Op::Pathsearch
            | Op::Strlen
            | Op::Strcat
            | Op::Substr
            | Op::Assign => self.do_define(op, casesense, name, rest)?,
        }
        Ok(None)
    }

    /// `%line` and lines that begin with `#`.
    fn line_directive(&mut self, line: List, start: List) -> Result<List, Halt> {
        let in_macro = self
            .pp
            .istk
            .last()
            .is_some_and(|istk| istk.mstk.mstk.is_some());
        if !self.cmd.no_line && !in_macro {
            self.set_line(start)?;
        }
        self.tk.free_list(line);
        Ok(None)
    }

    fn set_line(&mut self, start: List) -> Result<(), Halt> {
        let name = self.tk.text(start).to_vec();
        let mut place = self.tk.skip_tok_white(start);
        if !self.tk.is(place, TOKEN_NUM) {
            return self.nonfatal(bfmt!("`", name, "' expects a line number"));
        }
        let text = self.tk.text(place).to_vec();
        let lineno = self.readnum(&text)?.unwrap_or(0) as i32;
        let mut lineinc = 1;
        place = self.tk.next(place);
        let minus = self.tk.is(place, i32::from(b'-'));
        if minus || self.tk.is(place, i32::from(b'+')) {
            place = self.tk.next(place);
            if !self.tk.is(place, TOKEN_NUM) {
                return self.nonfatal(bfmt!("`", name, "' expects a line increment"));
            }
            let text = self.tk.text(place).to_vec();
            lineinc = self.readnum(&text)?.unwrap_or(0) as i32;
            if minus {
                lineinc = lineinc.wrapping_neg();
            }
            place = self.tk.next(place);
        }
        place = self.tk.skip_white(place);
        if place.is_some() {
            let file = if !self.tk.is(place, TOKEN_STR) {
                self.detoken(place, false)?
            } else {
                let quote = if at(&name, 0) == b'#' { b'"' } else { b'`' };
                let string = unquote_with(self.tk.text(place), BADCTL, quote);
                if string.bad_control {
                    self.nonfatal("control character in string not allowed here")?;
                }
                string.text
            };
            self.meter.keep(file.len());
            self.src.set(lineno, c_str(&file));
        } else {
            self.src.set_linnum(lineno);
        }
        let place = self.src.place();
        if let Some(istk) = self.pp.istk.last_mut() {
            istk.place = place;
            istk.lineinc = lineinc;
        }
        Ok(())
    }

    fn do_pragma(&mut self, rest: List) -> Result<List, Halt> {
        let list = self.expand_smacro(rest)?;
        let list = self.tk.zap_white(list);
        if !self.tk.is(list, TOKEN_ID) {
            self.tk.free_list(list);
            return Ok(None);
        }
        if !self.tk.text(list).eq_ignore_ascii_case(b"preproc") {
            if let Some(last) = self.tk.last(list) {
                let bracket = self.tk.new_char(None, b']');
                self.tk.set_next(last, Some(bracket));
            }
            let white = self.tk.new_white(list);
            let word = self.tk.new_token(Some(white), TOKEN_ID, b"pragma");
            return Ok(Some(self.tk.new_char(Some(word), b'[')));
        }
        let option = self.tk.skip_tok_white(list);
        if self.tk.is(option, TOKEN_ID)
            && self
                .tk
                .text(option)
                .eq_ignore_ascii_case(b"sane_empty_expansion")
        {
            let default = self.pp.sane_empty_expansion;
            let rest = self.tk.next(option);
            self.pp.sane_empty_expansion = self.pp_get_boolean_option(rest, default)?;
        }
        self.tk.free_list(list);
        Ok(None)
    }

    /// Reads `on`, `off` or a number. Nothing means yes.
    fn pp_get_boolean_option(&mut self, list: List, default: bool) -> Result<bool, Halt> {
        let list = self.tk.skip_white(list);
        if list.is_none() {
            return Ok(true);
        }
        if self.tk.is(list, TOKEN_ID) {
            let text = self.tk.text(list);
            let is = |words: [&str; 3]| {
                let mut words = words.iter();
                words.any(|word| text.eq_ignore_ascii_case(word.as_bytes()))
            };
            if is(["no", "false", "off"]) {
                return Ok(false);
            }
            if is(["yes", "true", "on"]) {
                return Ok(true);
            }
        }
        let mut tv = TokenVal::invalid();
        let (value, _) = self.pp_evaluate(list, usize::MAX, &mut tv)?;
        let Some(value) = value else {
            return Ok(true);
        };
        if tv.t_type != 0 {
            self.warn(
                WARN_PP_TRAILING,
                "trailing garbage after expression ignored",
            )?;
        }
        if !is_really_simple(&value) {
            self.nonfatal("boolean flag expression must be a constant")?;
            return Ok(default);
        }
        Ok(reloc_value(&value) != 0)
    }

    /// Expands and evaluates the rest of a line. Returns nothing after an error.
    fn constant(&mut self, list: List, directive: &[u8]) -> Result<Option<i64>, Halt> {
        let list = self.expand_smacro(list)?;
        let mut tv = TokenVal::invalid();
        let (value, _) = self.pp_evaluate(list, usize::MAX, &mut tv)?;
        self.tk.free_list(list);
        let Some(value) = value else {
            return Ok(None);
        };
        if tv.t_type != 0 {
            self.warn(
                WARN_PP_TRAILING,
                "trailing garbage after expression ignored",
            )?;
        }
        if !is_simple(&value) {
            self.nonfatal(bfmt!("non-constant value given to `", directive, "'"))?;
            return Ok(None);
        }
        Ok(Some(reloc_value(&value)))
    }

    // `%arg` and `%local`.

    fn do_stacksize(&mut self, name: &[u8], rest: List) -> Result<(), Halt> {
        let word = self.tk.skip_white(rest);
        if !self.tk.is(word, TOKEN_ID) {
            self.nonfatal(bfmt!("`", name, "' missing size parameter"))?;
        } else {
            let word = self.tk.text(word).to_ascii_lowercase();
            let (size, pointer, arg) = match word.as_slice() {
                b"flat" => (4, "ebp", 8),
                b"flat64" => (8, "rbp", 16),
                b"large" => (2, "bp", 4),
                b"small" => (2, "bp", 6),
                _ => {
                    self.tk.free_list(rest);
                    return self.nonfatal(bfmt!("`", name, "' invalid size type"));
                }
            };
            self.pp.stack = Stack {
                size,
                pointer,
                arg,
                local: 0,
            };
        }
        self.tk.free_list(rest);
        Ok(())
    }

    fn do_arg(&mut self, is_arg: bool, name: &[u8], rest: List) -> Result<(), Halt> {
        let Stack {
            size: slot,
            arg,
            local,
            ..
        } = self.pp.stack;
        let mut offset = if is_arg { arg } else { local };
        let mut total = 0i32;
        let mut place = self.tk.skip_white(rest);
        loop {
            if !self.tk.is(place, TOKEN_ID) {
                return self.nonfatal(bfmt!("`", name, "' missing argument parameter"));
            }
            let word = self.tk.text(place).to_vec();
            place = self.tk.next(place);
            if !self.tk.is(place, i32::from(b':')) {
                return self.nonfatal(bfmt!("syntax error processing `", name, "' directive"));
            }
            place = self.tk.next(place);
            if !self.tk.is(place, TOKEN_ID) {
                return self.nonfatal(bfmt!("`", name, "' missing size type parameter"));
            }
            let text = self.tk.text(place).to_vec();
            let list = self.tokenize(&text)?;
            let list = self.expand_smacro(list)?;
            let size = parse_size(self.tk.text(list));
            self.tk.free_list(list);
            if size == 0 {
                #[rustfmt::skip]
                let msg = bfmt!("invalid size type for `", name, "' missing directive");
                return self.nonfatal(msg);
            }
            let mask = slot.wrapping_sub(1);
            let size = size.wrapping_add(mask) & !mask;
            if is_arg {
                self.define_stack_smacro(&word, offset)?;
                offset = offset.wrapping_add(size);
            } else {
                offset = offset.wrapping_add(size);
                self.define_stack_smacro(&word, offset.wrapping_neg())?;
                total = total.wrapping_add(size);
            }
            place = self.tk.skip_tok_white(place);
            if !self.tk.is(place, COMMA) {
                break;
            }
            place = self.tk.skip_tok_white(place);
        }
        self.tk.free_list(rest);
        if is_arg {
            self.pp.stack.arg = offset;
            return Ok(());
        }
        let number = self.make_tok_num(None, i64::from(total));
        let plus = self.tk.new_char(Some(number), b'+');
        let word = b"%$localsize";
        let list = self.tk.new_token(Some(plus), TOKEN_LOCAL_MACRO, word);
        self.assign_smacro(word, true, Some(list), name)?;
        self.pp.stack.local = offset;
        Ok(())
    }

    fn define_stack_smacro(&mut self, name: &[u8], offset: i32) -> Result<(), Halt> {
        let end = self.tk.new_char(None, b')');
        let mut list = self.make_tok_num(Some(end), i64::from(offset));
        if !self.tk.is(list, i32::from(b'-')) {
            list = self.tk.new_char(Some(list), b'+');
        }
        let pointer = self.pp.stack.pointer.as_bytes();
        let list = self.tk.new_token(Some(list), TOKEN_ID, pointer);
        let list = self.tk.new_char(Some(list), b'(');
        self.define_smacro(name, true, Some(list), None)?;
        Ok(())
    }

    fn assign_smacro(
        &mut self,
        name: &[u8],
        casesense: bool,
        list: List,
        directive: &[u8],
    ) -> Result<(), Halt> {
        if let Some(value) = self.constant(list, directive)? {
            let number = self.make_tok_num(None, value);
            self.define_smacro(name, casesense, Some(number), None)?;
        }
        Ok(())
    }

    fn do_clear_words(&mut self, name: &[u8], rest: List) -> Result<(), Halt> {
        let list = self.expand_smacro(rest)?;
        let mut place = self.tk.skip_white(list);
        let mut context = false;
        if place.is_none() {
            self.do_clear(CLEAR_DEFINE | CLEAR_MMACRO, false)?;
        }
        while self.tk.is(place, TOKEN_ID) {
            let word = self.tk.text(place).to_vec();
            place = self.tk.skip_tok_white(place);
            while self.tk.is(place, COMMA) {
                place = self.tk.skip_tok_white(place);
            }
            let what = match word.to_ascii_lowercase().as_slice() {
                b"all" => CLEAR_ALLDEFINE | CLEAR_MMACRO,
                b"define" | b"def" | b"smacro" => CLEAR_DEFINE,
                b"defalias" | b"alias" | b"salias" => CLEAR_DEFALIAS,
                b"alldef" | b"alldefine" => CLEAR_ALLDEFINE,
                b"macro" | b"mmacro" => CLEAR_MMACRO,
                b"context" | b"ctx" => {
                    context = true;
                    continue;
                }
                b"global" => {
                    context = false;
                    continue;
                }
                b"nothing" | b"none" | b"ignore" => continue,
                _ => {
                    self.nonfatal(bfmt!("invalid option to ", name, ": ", word))?;
                    place = None;
                    break;
                }
            };
            self.do_clear(what, context)?;
        }
        self.no_garbage(place, name)?;
        self.tk.free_list(list);
        Ok(())
    }

    fn no_garbage(&mut self, list: List, name: &[u8]) -> Result<(), Halt> {
        if self.tk.skip_white(list).is_some() {
            let msg = bfmt!("trailing garbage after `", name, "' ignored");
            self.warn(WARN_PP_TRAILING, msg)?;
        }
        Ok(())
    }

    // Files and packages.

    fn do_include(&mut self, require: bool, name: &[u8], rest: List) -> Result<(), Halt> {
        let Some((file, token)) = self.tlist_filename(rest, name)? else {
            return Ok(());
        };
        self.tk.free_token(token);
        let too_deep = self.pp.istk.len() >= INCLUDE_DEPTH;
        if too_deep && !self.pp.deps {
            #[rustfmt::skip]
            let msg = bfmt!("unable to open include file `", file, "': Too many open files");
            return self.nonfatal(msg);
        }
        let mode = if self.pp.deps {
            INC_OPTIONAL
        } else if require {
            INC_REQUIRED
        } else {
            INC_NEEDED
        };
        let found = self.inc_fopen(&file, true, mode)?;
        let Some(text) = found.text.filter(|_| !too_deep) else {
            return Ok(());
        };
        let Some(parent) = self.pp.istk.last() else {
            return Ok(());
        };
        let outer = parent.place;
        let mut include = Include::new(Source::File { text, offset: 0 }, outer);
        include.nolist = parent.nolist;
        include.noline = parent.noline;
        if include.noline == 0 {
            self.src.set(0, found.path.as_deref().unwrap_or(&file));
            include.place = self.src.place();
            include.lineinc = 1;
            if self.pp.trace {
                self.trace_include(true, outer, include.place);
            }
        }
        if include.nolist == 0 {
            self.list.uplevel(ListType::Include, 0);
        }
        self.meter.add(include.memory());
        self.pp.istk.push(include);
        Ok(())
    }

    /// Reads the name of a package. Returns it with the number of the package, if there is one.
    pub(super) fn get_use_pkg(
        &mut self,
        list: List,
        directive: &[u8],
    ) -> Result<Option<Package>, Halt> {
        let list = self.tk.zap_white(list);
        let list = self.expand_smacro(list)?;
        let Some(token) = list else {
            #[rustfmt::skip]
            let msg = bfmt!("`", directive, "' expects a package name, got end of line");
            self.nonfatal(msg)?;
            return Ok(None);
        };
        if !matches!(self.tk.kind(token), TOKEN_ID | TOKEN_STR) {
            let text = self.tk.text(token);
            #[rustfmt::skip]
            let msg = bfmt!("`", directive, "' expects a package name, got `", text, "'");
            self.nonfatal(msg)?;
            self.tk.free_list(list);
            return Ok(None);
        }
        self.no_garbage(self.tk.next(token), directive)?;
        self.unquote_token(token);
        let name = c_str(self.tk.text(token)).to_vec();
        self.tk.free_list(list);
        let mut packages = USE_PACKAGES.iter();
        let number = packages.position(|(known, _)| known.as_bytes().eq_ignore_ascii_case(&name));
        Ok(Some((name, number)))
    }

    fn do_context(&mut self, op: Op, directive: &[u8], rest: List) -> Result<(), Halt> {
        let list = self.tk.zap_white(rest);
        let list = self.expand_id(list)?;
        let mut name = None;
        if list.is_some() {
            if !self.tk.is(list, TOKEN_ID) {
                self.tk.free_list(list);
                return self.nonfatal(bfmt!("`", directive, "' expects a context identifier"));
            }
            self.no_garbage(self.tk.next(list), directive)?;
            name = Some(self.tk.text(list).to_vec());
            self.tk.free_list(list);
        }
        if op == Op::Push {
            let number = self.pp.unique;
            self.pp.unique = number.wrapping_add(1);
            self.meter.add(context_cost(name.as_deref()));
            self.pp.contexts.push(Context {
                name,
                number,
                ..Context::default()
            });
            return Ok(());
        }
        let Some(context) = self.pp.contexts.last_mut() else {
            return self.nonfatal(bfmt!("`", directive, "': context stack is empty"));
        };
        if op == Op::Repl {
            self.meter.release(context_cost(context.name.as_deref()));
            self.meter.add(context_cost(name.as_deref()));
            context.name = name;
            return Ok(());
        }
        if let Some(name) = name {
            let current = context.name.as_deref();
            if !current.is_some_and(|current| current.eq_ignore_ascii_case(&name)) {
                let current = current.unwrap_or(b"anonymous");
                #[rustfmt::skip]
                let msg = bfmt!(
                    "`", directive, "' in wrong context: ", current, ", expected ", name,
                );
                return self.nonfatal(msg);
            }
        }
        if let Some(context) = self.pp.contexts.pop() {
            self.meter.release(context_cost(context.name.as_deref()));
            self.meter.release(context.localmac.memory());
            self.free_context(context);
        }
        Ok(())
    }

    /// Prints a message of the source.
    fn user_error(&mut self, severity: u32, directive: &str, rest: List) -> Result<(), Halt> {
        let list = self.tk.zap_white(rest);
        let list = self.expand_smacro(list)?;
        let text = match list {
            Some(token)
                if self.tk.is(token, TOKEN_STR) && self.tk.skip_tok_white(list).is_none() =>
            {
                self.unquote_token(token);
                self.tk.text(token).to_vec()
            }
            _ => self.detoken(list, false)?,
        };
        self.tk.free_list(list);
        let text = skip_spaces(c_str(&text));
        let text = if text.is_empty() {
            directive.as_bytes()
        } else {
            text
        };
        self.error(severity, text)
    }

    fn do_condition(&mut self, op: Op, name: &[u8], rest: List) -> Result<(), Halt> {
        let state = self
            .pp
            .istk
            .last()
            .and_then(|istk| istk.conds.last().copied());
        if let Op::If(cond, negative) = op {
            // A condition in a part that is skipped may be nonsense.
            let new = if state.is_some_and(|state| !state.emitting()) || self.pp.suppressed {
                self.tk.free_list(rest);
                CondState::Never
            } else {
                self.if_condition(rest, cond, negative, name)?
            };
            if let Some(istk) = self.pp.istk.last_mut() {
                istk.conds.push(new);
            }
            return Ok(());
        }
        if matches!(op, Op::Else | Op::Endif) {
            if rest.is_some() {
                let msg = bfmt!("trailing garbage after `", name, "' ignored");
                self.warn(WARN_PP_TRAILING | ERR_PP_PRECOND, msg)?;
            }
            self.tk.free_list(rest);
        }
        let Some(state) = state else {
            return self.nonfatal(bfmt!("`", name, "': no matching `%if'"));
        };
        let after_else = matches!(state, CondState::ElseTrue | CondState::ElseFalse);
        let new = match op {
            Op::Endif => {
                if let Some(istk) = self.pp.istk.last_mut() {
                    istk.conds.pop();
                }
                return Ok(());
            }
            _ if after_else => {
                let class = if op == Op::Else {
                    WARN_PP_ELSE_ELSE
                } else {
                    WARN_PP_ELSE_ELIF
                };
                let msg = bfmt!("`", name, "' after `%else', ignoring content");
                self.warn(class | ERR_PP_PRECOND, msg)?;
                CondState::Never
            }
            Op::Else => match state {
                CondState::IfTrue | CondState::Done => CondState::ElseFalse,
                CondState::IfFalse => CondState::ElseTrue,
                state => state,
            },
            Op::Elif(cond, negative) => match state {
                CondState::IfTrue => CondState::Done,
                CondState::IfFalse => {
                    // The line was skipped until now, so its parameters are not replaced yet.
                    let list = self.expand_mmac_params(rest)?;
                    self.if_condition(list, cond, negative, name)?
                }
                state => state,
            },
            _ => state,
        };
        let istk = self.pp.istk.last_mut();
        if let Some(state) = istk.and_then(|istk| istk.conds.last_mut()) {
            *state = new;
        }
        Ok(())
    }

    // Multi-line macros.

    fn start_macro(&mut self, casesense: bool, name: &[u8], rest: List) -> Result<(), Halt> {
        let Some(mut def) = self.parse_mmacro_spec(rest, casesense, name)? else {
            return Ok(());
        };
        def.place = self
            .pp
            .istk
            .last()
            .map(|istk| istk.place)
            .unwrap_or_default();
        let own = def.name.clone().unwrap_or_default();
        let chain = self.pp.mmacros.get(&own);
        self.meter.compare(chain.len(), own.len());
        let mut chain = chain.iter();
        let exists = chain.any(|&number| {
            let other = self.pp.mmac.get(number);
            other.is_some_and(|other| other.name == def.name && other.overlaps(&def))
        });
        let number = self.add_mmacro(def);
        self.pp.defining = Some(number);
        if exists {
            let msg = bfmt!("redefining multi-line macro `", own, "'");
            self.warn(WARN_PP_MACRO_REDEF_MULTI, msg)?;
        }
        Ok(())
    }

    fn do_unmacro(&mut self, casesense: bool, name: &[u8], rest: List) -> Result<(), Halt> {
        let Some(spec) = self.parse_mmacro_spec(rest, casesense, name)? else {
            return Ok(());
        };
        let own = spec.name.as_deref().unwrap_or_default();
        let all = &self.pp.mmac;
        if let Some(chain) = self.pp.mmacros.get_mut(own) {
            self.meter.compare(chain.len(), own.len());
            chain.retain(|&number| {
                !all.get(number).is_some_and(|mmac| {
                    mmac.casesense == casesense
                        && same_name(mmac.name.as_deref().unwrap_or_default(), own, casesense)
                        && mmac.nparam_min == spec.nparam_min
                        && mmac.nparam_max == spec.nparam_max
                        && mmac.plus == spec.plus
                })
            });
        }
        self.tk.free_list(spec.dlist);
        Ok(())
    }

    fn do_rotate(&mut self, name: &[u8], rest: List) -> Result<(), Halt> {
        let list = self.tk.zap_white(rest);
        if list.is_none() {
            return self.nonfatal(bfmt!("`", name, "' missing rotate count"));
        }
        let Some(value) = self.constant(list, name)? else {
            return Ok(());
        };
        let number = self.pp.istk.last().and_then(|istk| istk.mstk.mmac);
        let Some(mmac) = self.mmacro_mut(number) else {
            return self.nonfatal(bfmt!("`", name, "' invoked outside a macro call"));
        };
        let count = mmac.nparam as i32;
        let rotate = (mmac.rotate as i64).wrapping_add(value) as i32;
        match rotate.checked_rem_euclid(count) {
            Some(rotate) => mmac.rotate = rotate as usize,
            None => {
                #[rustfmt::skip]
                let msg = bfmt!("`", name, "' invoked within macro without parameters");
                self.nonfatal(msg)?;
            }
        }
        Ok(())
    }

    fn start_rep(&mut self, name: &[u8], rest: List) -> Result<(), Halt> {
        let mut list = self.tk.zap_white(rest);
        let mut nolist = 0;
        if self.tk.is(list, TOKEN_ID) && self.tk.text(list).eq_ignore_ascii_case(b".nolist") {
            if let Some(word) = list {
                if !self.list.option(b'f') {
                    nolist = NL_LIST;
                }
                let rest = self.tk.free_token(word);
                list = self.tk.zap_white(rest);
            }
        }
        let mut count = 0;
        if list.is_some() {
            let Some(value) = self.constant(list, name)? else {
                return Ok(());
            };
            let limit = self.limit(LIMIT_REP);
            if value > limit {
                #[rustfmt::skip]
                let msg = bfmt!(
                    "`", name, "' count ", value, " exceeds limit (currently ", limit, ")",
                );
                self.nonfatal(msg)?;
            } else if value < 0 {
                let msg = bfmt!("negative `", name, "' count: ", value);
                self.warn(ERR_PASS2 | WARN_PP_REP_NEGATIVE, msg)?;
            } else {
                count = value.wrapping_add(1);
            }
        } else {
            self.nonfatal(bfmt!("`", name, "' expects a repeat count"))?;
        }
        let Some(istk) = self.pp.istk.last() else {
            return Ok(());
        };
        let def = MMacro {
            nolist,
            in_progress: count,
            mstk: istk.mstk,
            place: istk.place,
            ..MMacro::default()
        };
        self.pp.defining = Some(self.add_mmacro(def));
        Ok(())
    }

    /// Puts the end of a repeated block before the lines to read. The end repeats the block.
    fn end_rep(&mut self) -> Result<(), Halt> {
        let defining = self.pp.defining.filter(|&number| {
            let def = self.mmacro(number);
            def.is_some_and(|def| def.name.is_none())
        });
        let Some(number) = defining else {
            return self.nonfatal("`%endrep': no matching `%rep'");
        };
        let nolist = self.mmacro(number).map_or(0, |def| def.nolist);
        let place = self.src.place();
        if let Some(istk) = self.pp.istk.last_mut() {
            istk.expansion.push(Line {
                finishes: Some(number),
                place,
                ..Line::default()
            });
            istk.nolist = istk.nolist.wrapping_add(u64::from(nolist & NL_LIST != 0));
            istk.mstk.mstk = Some(number);
            if istk.nolist == 0 {
                self.list.uplevel(ListType::Macro, 0);
            }
        }
        self.pp.defining = None;
        Ok(())
    }

    // Single-line macros.

    fn do_define(
        &mut self,
        op: Op,
        casesense: bool,
        directive: &[u8],
        rest: List,
    ) -> Result<(), Halt> {
        let list = self.tk.zap_white(rest);
        let Some((token, name)) = self.get_id_noskip(list, directive)? else {
            return Ok(());
        };
        let value = match op {
            Op::Define | Op::Xdefine | Op::Defalias => {
                return self.define_template(op, casesense, directive, token, &name);
            }
            Op::Undef | Op::Undefalias => {
                let rest = self.tk.free_token(token);
                if rest.is_some() {
                    let msg = "trailing garbage after macro name ignored";
                    self.warn(WARN_PP_TRAILING, msg)?;
                }
                self.tk.free_list(rest);
                return self.undef_smacro(&name, op == Op::Undefalias);
            }
            Op::Assign => {
                let rest = self.tk.free_token(token);
                return self.assign_smacro(&name, casesense, rest, directive);
            }
            Op::Pathsearch => {
                let rest = self.tk.free_token(token);
                self.pp_do_pathsearch(rest, directive)?
            }
            _ => {
                let rest = self.tk.free_token(token);
                let list = self.expand_smacro(rest)?;
                let list = self.tk.zap_white(list);
                let value = self.string_value(op, directive, list)?;
                self.tk.free_list(list);
                match value {
                    Some(value) => value,
                    None => return Ok(()),
                }
            }
        };
        if value.is_some() || op == Op::Deftok {
            self.define_smacro(&name, casesense, value, None)?;
        }
        Ok(())
    }

    /// The value for a directive that works with strings, or nothing after an error.
    fn string_value(&mut self, op: Op, directive: &[u8], list: List) -> Result<Option<List>, Halt> {
        Ok(match op {
            Op::Defstr => {
                let text = self.detoken(list, false)?;
                Some(Some(self.make_tok_qstr(None, &text)))
            }
            Op::Strcat => self.pp_strcat(list, directive)?.map(Some),
            Op::Substr => self.pp_substr(list, directive)?.map(Some),
            _ => {
                let Some(token) = list.filter(|token| self.tk.is(*token, TOKEN_STR)) else {
                    #[rustfmt::skip]
                    let msg = bfmt!("`", directive, "' requires string as second parameter");
                    self.nonfatal(msg)?;
                    return Ok(None);
                };
                if op == Op::Deftok {
                    self.unquote_token_cstr(token)?;
                    let text = c_str(self.tk.text(token)).to_vec();
                    Some(self.tokenize(&text)?)
                } else {
                    self.unquote_token(token);
                    let len = i64::try_from(self.tk.text(token).len()).unwrap_or(i64::MAX);
                    Some(Some(self.make_tok_num(None, len)))
                }
            }
        })
    }

    /// `%define`, `%xdefine` and `%defalias` after the name.
    fn define_template(
        &mut self,
        op: Op,
        casesense: bool,
        directive: &[u8],
        token: TokId,
        name: &[u8],
    ) -> Result<(), Halt> {
        let mut place = token;
        let mut template = Template {
            params: self.parse_smacro_template(&mut place)?,
            ..Template::default()
        };
        let mut value = self.tk.cut(place);
        self.tk.free_list(Some(token));
        if op == Op::Defalias {
            let Some(target) = value.filter(|_| self.tk.macro_id(value)) else {
                self.tk.free_list(value);
                #[rustfmt::skip]
                let msg = bfmt!("`", directive, "' expects a macro identifier to alias");
                return self.nonfatal(msg);
            };
            // The rest of the line gives no warning.
            let rest = self.tk.cut(target);
            self.tk.free_list(rest);
            template.alias = true;
        } else if op == Op::Xdefine {
            if !template.params.is_empty() {
                self.mark_smac_params(value, &template.params, TOKEN_XDEF_PARAM);
            }
            value = self.expand_smacro(value)?;
        }
        self.define_smacro(name, casesense, value, Some(template))?;
        Ok(())
    }

    /// Joins strings.
    pub(super) fn pp_strcat(&mut self, list: List, name: &[u8]) -> Result<List, Halt> {
        let mut text = Vec::new();
        let mut next = list;
        while let Some(token) = next {
            next = self.tk.next(token);
            match self.tk.kind(token) {
                TOKEN_WHITESPACE | COMMA => {}
                TOKEN_STR | TOKEN_INTERNAL_STR => {
                    self.unquote_token(token);
                    text.extend_from_slice(self.tk.text(token));
                }
                _ => {
                    let token = self.tk.text(token);
                    self.nonfatal(bfmt!("non-string passed to `", name, "': ", token))?;
                    return Ok(None);
                }
            }
        }
        Ok(Some(self.make_tok_qstr(None, &text)))
    }

    /// Takes a part of a string.
    pub(super) fn pp_substr(&mut self, list: List, name: &[u8]) -> Result<List, Halt> {
        let start = self.tk.skip_white(list);
        let Some(token) = start.filter(|token| self.tk.is(*token, TOKEN_STR)) else {
            self.nonfatal(bfmt!("`", name, "' requires a string as parameter"))?;
            return Ok(None);
        };
        let mut place = self.tk.skip_tok_white(start);
        if self.tk.is(place, COMMA) {
            place = self.tk.skip_tok_white(place);
        }
        if place.is_none() {
            self.nonfatal(bfmt!("`", name, "' requires a starting index"))?;
            return Ok(None);
        }
        let Some((first, rest)) = self.substr_number(place, name)? else {
            return Ok(None);
        };
        let rest = self.tk.skip_white(rest);
        let mut count = 1;
        if rest.is_some() {
            let Some((value, _)) = self.substr_number(rest, name)? else {
                return Ok(None);
            };
            count = value;
        }
        self.unquote_token(token);
        let text = substr(self.tk.text(token), first, count).to_vec();
        Ok(Some(self.make_tok_qstr(None, &text)))
    }

    fn substr_number(&mut self, list: List, name: &[u8]) -> Result<Option<(i64, List)>, Halt> {
        let mut tv = TokenVal::invalid();
        let (value, rest) = self.pp_evaluate(list, usize::MAX, &mut tv)?;
        let Some(value) = value else {
            return Ok(None);
        };
        if !is_simple(&value) {
            self.nonfatal(bfmt!("non-constant value given to `", name, "'"))?;
            return Ok(None);
        }
        // Not `reloc_value`, because a register that is multiplied by zero may come first.
        Ok(Some((value.first().map_or(0, |term| term.value), rest)))
    }
}
