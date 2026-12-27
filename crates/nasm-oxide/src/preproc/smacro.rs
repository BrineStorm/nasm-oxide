//! Definitions and calls of single-line macros.

use super::mmacro::Mstk;
use super::state::*;
use super::tok::{List, TokId, is_smac_param, smac_nparam, tok_smac_param};
use super::tokenize::c_str;
use crate::bytes::{Char, bfmt, from, upto};
use crate::error::{ERR_LISTMSG, Halt};
use crate::exprlib::{is_simple, reloc_value};
use crate::generated::warnings::*;
use crate::limits::{LIMIT_MACRO_LEVELS, LIMIT_MACRO_TOKENS};
use crate::numstr::radix_letter;
use crate::session::Core;
use crate::stdscan::TokenVal;
use crate::token::*;
use std::collections::HashMap;
use std::rc::Rc;

pub(super) const CLEAR_DEFINE: u32 = 1;
pub(super) const CLEAR_DEFALIAS: u32 = 2;
pub(super) const CLEAR_ALLDEFINE: u32 = CLEAR_DEFINE | CLEAR_DEFALIAS;
pub(super) const CLEAR_MMACRO: u32 = 4;

/// What is left of the limits on the expansion of a line.
#[derive(Default)]
pub(super) struct Deadman {
    total: i64,
    levels: i64,
    triggered: bool,
}

/// How many macro calls may be expanded inside each other, so that the stack is always enough. It is
/// also the default of `macro-levels`.
const DEPTH_MAX: u32 = 10_000;

const PANIC_PARAM: &str = "assertion !tup && param < nparam failed in expand_smacro_with_params \
                           at asm/preproc.c:6171";

const CONCAT_ID: u32 = 0x01;
const CONCAT_LOCAL_MACRO: u32 = 0x02;
const CONCAT_ENVIRON: u32 = 0x04;
const CONCAT_PREPROC_ID: u32 = 0x08;
const CONCAT_NUM: u32 = 0x10;
const CONCAT_FLOAT: u32 = 0x20;
const CONCAT_OP: u32 = 0x40;

/// Tokens that are joined when they follow each other.
pub(super) struct ConcatMask {
    head: u32,
    tail: u32,
}

const NAMES: u32 = CONCAT_ID | CONCAT_LOCAL_MACRO | CONCAT_ENVIRON | CONCAT_PREPROC_ID;

static SMAC_MASKS: [ConcatMask; 1] = [ConcatMask {
    head: NAMES,
    tail: NAMES | CONCAT_NUM,
}];

/// Used after the parameters of a multi-line macro are replaced.
pub(super) static MMAC_MASKS: [ConcatMask; 2] = [
    ConcatMask {
        head: CONCAT_ID | CONCAT_FLOAT,
        tail: CONCAT_ID | CONCAT_NUM | CONCAT_FLOAT | CONCAT_OP,
    },
    ConcatMask {
        head: CONCAT_NUM,
        tail: CONCAT_NUM,
    },
];

fn concat_match(kind: i32, mask: u32) -> bool {
    let class = match kind {
        TOKEN_ID | TOKEN_QMARK => CONCAT_ID,
        TOKEN_LOCAL_MACRO => CONCAT_LOCAL_MACRO,
        TOKEN_ENVIRON => CONCAT_ENVIRON,
        TOKEN_PREPROC_ID => CONCAT_PREPROC_ID,
        TOKEN_NUM | TOKEN_FLOAT => CONCAT_NUM,
        TOKEN_HERE | TOKEN_BASE | TOKEN_OTHER => CONCAT_OP,
        kind if kind > TOKEN_WHITESPACE && kind < TOKEN_MAX_OPERATOR => CONCAT_OP,
        _ => 0,
    };
    class & mask != 0
}

/// How messages call a macro.
fn macro_type(name: &[u8]) -> &'static str {
    if name.starts_with(b"%") {
        "function"
    } else {
        "macro"
    }
}

fn plural(count: usize) -> &'static str {
    if count == 1 { "" } else { "s" }
}

impl SMacro {
    /// Whether the macro takes this number of arguments.
    fn takes(&self, nparam: usize) -> bool {
        nparam >= self.nparam_min && (self.varadic || nparam <= self.params.len())
    }
}

impl Core<'_> {
    // Numbers and strings as tokens.

    pub(super) fn make_tok_num(&mut self, next: List, value: i64) -> TokId {
        self.make_tok_num_radix(next, value, 0, false)
    }

    /// Writes a number in the notation that a letter stands for. A minus becomes a token of its
    /// own.
    fn make_tok_num_radix(&mut self, next: List, value: i64, radix: u8, unsigned: bool) -> TokId {
        let minus = value < 0 && !unsigned;
        let value = if minus {
            value.unsigned_abs()
        } else {
            value as u64
        };
        let digits = match radix_letter(radix) {
            2 => format!("{value:b}"),
            8 => format!("{value:o}"),
            16 if radix.is_ascii_uppercase() => format!("{value:X}"),
            16 => format!("{value:x}"),
            _ => value.to_string(),
        };
        let text = if radix == 0 {
            digits.into_bytes()
        } else {
            bfmt!("0", Char(radix), digits)
        };
        let token = self.tk.new_token(next, TOKEN_NUM, &text);
        if minus {
            return self.tk.new_char(Some(token), b'-');
        }
        token
    }

    /// The value of the tokens of [`Core::make_tok_num`].
    pub(super) fn get_tok_num(&mut self, list: List) -> Result<Option<i64>, Halt> {
        let minus = self.tk.is(list, TOKEN_MINUS);
        let list = if minus { self.tk.next(list) } else { list };
        if !self.tk.is(list, TOKEN_NUM) {
            return Ok(None);
        }
        let text = self.tk.text(list).to_vec();
        let value = self.readnum(&text)?;
        Ok(value.map(|value| if minus { value.wrapping_neg() } else { value }))
    }

    pub(super) fn make_tok_qstr(&mut self, next: List, text: &[u8]) -> TokId {
        let text = crate::quote::quote(text);
        self.tk.new_token(next, TOKEN_STR, &text)
    }

    // Tables.

    /// Finds a macro that has this name and may take this number of parameters. With zero any
    /// macro fits.
    pub(super) fn smacro_defined(
        &self,
        context: Option<usize>,
        name: &[u8],
        nparam: usize,
        nocase: bool,
        find_alias: bool,
    ) -> Option<usize> {
        let mut name = name;
        let mut steps = 0usize;
        'restart: loop {
            let chain = self.smac_chain(context, name);
            self.meter.step(chain.len());
            for &number in chain.iter().rev() {
                let Some(smac) = self.pp.smac.get(number) else {
                    continue;
                };
                if !same_name(&smac.name, name, smac.casesense && nocase)
                    || !(nparam == 0 || smac.params.is_empty() || smac.takes(nparam))
                {
                    continue;
                }
                if !smac.alias || find_alias {
                    return Some(number);
                }
                // Aliases can lead to each other, so the steps are counted.
                if !self.pp.noaliases {
                    steps = steps.wrapping_add(1);
                    if steps > self.limits_alias_steps() {
                        return None;
                    }
                    name = self.tk.text(smac.expansion);
                    continue 'restart;
                }
            }
            return None;
        }
    }

    fn limits_alias_steps(&self) -> usize {
        self.pp.smac.count()
    }

    /// Changes the names of parameters in an expansion into the tokens that stand for them.
    /// The type zero gives every parameter its own type.
    pub(super) fn mark_smac_params(&mut self, list: List, params: &[SmacParam], kind: i32) {
        let numbers: HashMap<&[u8], usize> = params
            .iter()
            .enumerate()
            .map(|(number, param)| (param.name.as_slice(), number))
            .collect();
        let mut next = list;
        while let Some(token) = next {
            next = self.tk.next(token);
            if !matches!(self.tk.kind(token), TOKEN_ID | TOKEN_XDEF_PARAM) {
                continue;
            }
            if let Some(&number) = numbers.get(self.tk.text(token)) {
                let kind = if kind == 0 {
                    tok_smac_param(number)
                } else {
                    kind
                };
                self.tk.set_kind(token, kind);
            }
        }
    }

    /// Defines a macro and returns its number, or nothing after an error.
    pub(super) fn define_smacro(
        &mut self,
        name: &[u8],
        casesense: bool,
        expansion: List,
        template: Option<Template>,
    ) -> Result<Option<usize>, Halt> {
        let template = template.unwrap_or_default();
        let nparam = template.params.len();
        if nparam != 0 && !template.alias {
            self.mark_smac_params(expansion, &template.params, 0);
        }

        // Aliases lead to the macro that is really defined.
        let mut aliases = Vec::new();
        let mut name = name.to_vec();
        let result = loop {
            let context = match self.get_ctx(&name)? {
                Some((context, tail)) => {
                    name = tail;
                    Some(context)
                }
                None => None,
            };
            let found = self.smacro_defined(context, &name, nparam, casesense, true);
            let old = found.and_then(|number| self.pp.smac.get(number));
            let Some((number, old)) = found.zip(old) else {
                break Some((context, None));
            };
            if old.alias {
                if old.in_progress != 0 {
                    self.nonfatal("macro alias loop")?;
                    break None;
                }
                if !template.alias && !self.pp.noaliases {
                    name = self.tk.text(old.expansion).to_vec();
                    aliases.push(number);
                    if let Some(old) = self.pp.smac.get_mut(number) {
                        old.in_progress = 1;
                    }
                    continue;
                }
            }
            break Some((context, self.redefined(number, &name, casesense, nparam)?));
        };
        for number in aliases {
            if let Some(alias) = self.pp.smac.get_mut(number) {
                alias.in_progress = 0;
            }
        }
        let Some((context, old)) = result else {
            self.tk.free_list(expansion);
            return Ok(None);
        };

        let is_varadic = |param: &SmacParam| param.flags & (SPARM_GREEDY | SPARM_VARADIC) != 0;
        let optional = template.params.iter().skip(1).rev();
        let optional = optional.take_while(|param| param.flags & SPARM_OPTIONAL != 0);
        let smac = SMacro {
            name: name.as_slice().into(),
            expansion: self.tk.reverse(expansion),
            magic: template.magic,
            nparam_min: nparam.wrapping_sub(optional.count()),
            in_progress: 0,
            recursive: template.recursive,
            varadic: template.params.last().is_some_and(is_varadic),
            casesense,
            alias: template.alias,
            params: template.params.into(),
        };
        let number = match old {
            Some(number) => {
                if let Some(old) = self.pp.smac.replace(number, smac) {
                    self.tk.free_list(old.expansion);
                }
                number
            }
            None => {
                let number = self.pp.smac.add(smac);
                let bytes = self.smac_table(context).add(&name, number);
                self.meter.add(bytes);
                number
            }
        };
        if self.pp.list_smacros || self.pp.trace {
            let directive = match (template.alias, casesense) {
                (true, true) => "%defalias",
                (true, false) => "%idefalias",
                (false, true) => "%define",
                (false, false) => "%idefine",
            };
            self.list_smacro_def(directive, context, number)?;
        }
        Ok(Some(number))
    }

    /// Decides whether a definition replaces an older one or shadows it.
    fn redefined(
        &mut self,
        number: usize,
        name: &[u8],
        casesense: bool,
        nparam: usize,
    ) -> Result<Option<usize>, Halt> {
        let Some(old) = self.pp.smac.get(number) else {
            return Ok(None);
        };
        let old_nparam = old.params.len();
        let sense = |casesense: bool| if casesense { "" } else { "in" };
        if casesense != old.casesense {
            #[rustfmt::skip]
            let msg = bfmt!(
                "case ", sense(casesense), "sensitive definition of macro `", name,
                "' will shadow ", sense(old.casesense), "sensitive macro `", *old.name, "'",
            );
            self.warn(WARN_PP_MACRO_DEF_CASE_SINGLE, msg)?;
        } else if (nparam == 0) != (old_nparam == 0) {
            let msg = bfmt!(
                "macro `",
                name,
                "' defined both with and without parameters"
            );
            self.warn(WARN_PP_MACRO_DEF_PARAM_SINGLE, msg)?;
        } else if old_nparam < nparam {
            let msg = bfmt!(
                "defining macro `",
                name,
                "' shadows previous greedy definition"
            );
            self.warn(WARN_PP_MACRO_DEF_GREEDY_SINGLE, msg)?;
        } else {
            return Ok(Some(number));
        }
        Ok(None)
    }

    pub(super) fn undef_smacro(&mut self, name: &[u8], undefalias: bool) -> Result<(), Halt> {
        // Every level is an alias that is being followed.
        struct Level {
            alias: Option<usize>,
            context: Option<usize>,
            name: Vec<u8>,
            /// The macros of the name that were not looked at yet, the next one last.
            rest: Vec<usize>,
        }
        let mut levels: Vec<Level> = Vec::new();
        let mut enter = Some((None, name.to_vec()));
        loop {
            if let Some((alias, name)) = enter.take() {
                let (context, name) = match self.get_ctx(&name)? {
                    Some((context, tail)) => (Some(context), tail),
                    None => (None, name),
                };
                let rest = self.smac_chain(context, &name).to_vec();
                self.meter.compare(rest.len(), name.len());
                levels.push(Level {
                    alias,
                    context,
                    name,
                    rest,
                });
            }
            let undefalias = undefalias && levels.len() == 1;
            let Some(level) = levels.last_mut() else {
                return Ok(());
            };
            let Some(number) = level.rest.pop() else {
                if let Some(alias) = level.alias.and_then(|alias| self.pp.smac.get_mut(alias)) {
                    alias.in_progress = 0;
                }
                levels.pop();
                continue;
            };
            let Some(smac) = self.pp.smac.get_mut(number) else {
                continue;
            };
            if !same_name(&smac.name, &level.name, smac.casesense) {
                continue;
            }
            if smac.alias && !undefalias {
                if self.pp.noaliases {
                    continue;
                }
                if smac.in_progress != 0 {
                    self.nonfatal("macro alias loop")?;
                    continue;
                }
                smac.in_progress = 1;
                let target = self.tk.text(smac.expansion).to_vec();
                enter = Some((Some(number), target));
                continue;
            }
            let (context, alias) = (level.context, smac.alias);
            let name = level.name.clone();
            if self.list.option(b'd') && (self.pp.list_smacros || self.pp.trace) {
                let directive = if alias { "%undefalias" } else { "%undef" };
                self.list_smacro_def(directive, context, number)?;
            }
            let mut length = 0;
            if let Some(chain) = self.smac_table(context).get_mut(&name) {
                length = chain.len();
                chain.retain(|other| *other != number);
            }
            self.meter.step(length >> 2);
            self.check_budget()?;
            self.pp.smac.remove(&mut self.tk, number);
        }
    }

    /// Removes macros of the chosen kinds. Macros that are newer than a removed one of the same
    /// name go away as well.
    fn clear_smacro_table(&mut self, context: Option<usize>, what: u32) {
        let mut gone = Vec::new();
        let pp = &mut self.pp;
        let table = match context.and_then(|context| pp.contexts.get_mut(context)) {
            Some(context) => &mut context.localmac,
            None => &mut pp.smacros,
        };
        let mut steps = 1usize;
        for chain in table.chains() {
            steps = steps.saturating_add(chain.len()).saturating_add(1);
            let matches = |number: &usize| {
                let alias = pp.smac.get(*number).is_some_and(|smac| smac.alias);
                what & if alias { CLEAR_DEFALIAS } else { CLEAR_DEFINE } != 0
            };
            if let Some(oldest) = chain.iter().position(matches) {
                gone.extend(chain.drain(oldest..));
            }
        }
        self.meter.step(steps);
        for number in gone {
            pp.smac.remove(&mut self.tk, number);
        }
    }

    pub(super) fn do_clear(&mut self, what: u32, context: bool) -> Result<(), Halt> {
        if context {
            if what & CLEAR_ALLDEFINE != 0 {
                for context in 0..self.pp.contexts.len() {
                    self.clear_smacro_table(Some(context), what);
                }
            }
        } else {
            if what & CLEAR_ALLDEFINE != 0 {
                self.clear_smacro_table(None, what);
            }
            if what & CLEAR_MMACRO != 0 {
                self.check_running()?;
                self.meter.release(self.pp.mmacros.memory());
                self.pp.mmacros.clear();
            }
        }
        Ok(())
    }

    /// Fails when a macro that `%clear` frees is being expanded. The outermost one comes first.
    fn check_running(&mut self) -> Result<(), Halt> {
        if self.pp.mmacros.is_empty() {
            return Ok(());
        }
        let lines = self.pp.istk.iter().map(|level| level.expansion.len());
        self.meter.step(lines.fold(0, usize::saturating_add) >> 2);
        let levels = self.pp.istk.iter();
        let lines = levels.flat_map(|level| level.expansion.iter().rev());
        let running: Vec<usize> = lines.filter_map(|line| line.finishes).collect();
        let mut outermost = running.iter().rev().copied();
        let Some(number) = outermost.find(|number| self.pp.mmacros.contains(*number)) else {
            return Ok(());
        };
        let uses = |mstk: Mstk| {
            usize::from(mstk.mstk == Some(number))
                .saturating_add(usize::from(mstk.mmac == Some(number)))
        };
        let ends = running.iter().filter(|other| **other == number).count();
        let levels = self.pp.istk.iter().map(|level| uses(level.mstk));
        let inner = running.iter().filter_map(|other| self.pp.mmac.get(*other));
        let count = levels
            .chain(inner.map(|mmac| uses(mmac.mstk)))
            .fold(ends, usize::saturating_add)
            .saturating_add(self.src.macro_count(number));
        let name = self.mmacro(number).and_then(|mmac| mmac.name.clone());
        let name = name.unwrap_or_default();
        self.nonfatal(bfmt!(
            "macro ",
            name,
            ": refcnt ",
            count,
            " on free, should be 0\n"
        ))?;
        let msg = "assertion m->refcnt == 0 failed in free_mmacro at asm/preproc.c:1159";
        Err(self.panic(msg))
    }

    /// Frees the macros of a context that is gone.
    pub(super) fn free_context(&mut self, mut context: Context) {
        for chain in context.localmac.chains() {
            for number in chain.drain(..) {
                self.pp.smac.remove(&mut self.tk, number);
            }
        }
    }

    /// Writes a definition to the listing.
    fn list_smacro_def(
        &mut self,
        directive: &str,
        context: Option<usize>,
        number: usize,
    ) -> Result<(), Halt> {
        let Some(smac) = self.pp.smac.get(number) else {
            return Ok(());
        };
        let mut text = bfmt!(directive, " ");
        if let Some(depth) = context {
            if let Some(context) = self.pp.contexts.get(depth) {
                let name = context.name.as_deref().unwrap_or_default();
                text.extend(bfmt!("[", name, "::", context.number, "] %"));
                let count = self.pp.contexts.len().wrapping_sub(depth);
                text.extend(std::iter::repeat_n(b'$', count));
            }
        }
        text.extend_from_slice(&smac.name);
        for (index, param) in smac.params.iter().enumerate() {
            text.push(if index == 0 { b'(' } else { b',' });
            let flag = |mask: u32, letter: &'static str| {
                if param.flags & mask != 0 { letter } else { "" }
            };
            text.extend_from_slice(flag(SPARM_EVAL, "=").as_bytes());
            if param.flags & SPARM_STR != 0 {
                text.push(b'&');
                text.extend_from_slice(flag(SPARM_CONDQUOTE, "&").as_bytes());
            }
            text.extend_from_slice(flag(SPARM_NOSTRIP, "!").as_bytes());
            text.extend_from_slice(&param.name);
            text.extend_from_slice(flag(SPARM_GREEDY | SPARM_VARADIC, "+").as_bytes());
            if param.radix != 0 || param.flags & SPARM_UNSIGNED != 0 {
                text.push(b'/');
                text.extend_from_slice(flag(SPARM_UNSIGNED, "u").as_bytes());
                if param.radix != 0 {
                    text.push(param.radix);
                }
            }
        }
        if !smac.params.is_empty() {
            text.push(b')');
        }
        let end = text.len();
        text.push(b' ');
        let mut tokens = Vec::new();
        let mut list = smac.expansion;
        while let Some(token) = list {
            tokens.push(token);
            list = self.tk.next(token);
        }
        for token in tokens.into_iter().rev() {
            text.extend_from_slice(self.tk.text(token));
        }
        if self.pp.list_smacros {
            self.error(ERR_LISTMSG, c_str(&text))?;
        }
        if self.pp.trace {
            let define = !directive.starts_with("%undef");
            let text = if define { &text } else { upto(&text, end) };
            let start = directive.len().saturating_add(1);
            self.trace_smacro(define, c_str(from(text, start)));
        }
        Ok(())
    }

    /// Reads the parameters of a definition. `place` is the token before them and becomes the
    /// token before the expansion.
    pub(super) fn parse_smacro_template(
        &mut self,
        place: &mut TokId,
    ) -> Result<Vec<SmacParam>, Halt> {
        // No blanks may be skipped here. `foo (a)` has an expansion and `foo(a)` a parameter.
        let mut params = Vec::new();
        if self.tk.is(self.tk.next(*place), TOKEN_LPAR) {
            // The parameters are counted first, so the messages appear twice.
            let mut end = *place;
            if self.template_params(&mut end)?.is_empty() {
                // Without parameters the parenthesis belongs to the expansion.
            } else {
                params = self.template_params(place)?;
            }
        }
        while let Some(next) = self.tk.next(*place).filter(|next| self.tk.white(*next)) {
            *place = next;
        }
        Ok(params)
    }

    fn template_params(&mut self, place: &mut TokId) -> Result<Vec<SmacParam>, Halt> {
        let mut params = Vec::new();
        let mut param = SmacParam::default();
        let mut name = false;
        let mut parsing_radix = false;
        let mut greedy = false;
        let mut garbage = false;
        let mut done = false;
        if let Some(paren) = self.tk.next(*place) {
            *place = paren;
        }
        while !done {
            let Some(token) = self.tk.next(*place) else {
                self.nonfatal(if name || param.flags != 0 {
                    "`)' expected to terminate macro template"
                } else {
                    "parameter identifier expected"
                })?;
                break;
            };
            let kind = self.tk.kind(token);
            match kind {
                TOKEN_ID if parsing_radix => {
                    let text = self.tk.text(token).to_vec();
                    for &letter in &text {
                        match letter | 0x20 {
                            b'b' | b'y' | b'd' | b't' | b'o' | b'q' | b'h' | b'x' => {
                                param.radix = letter;
                            }
                            b's' => param.flags &= !SPARM_UNSIGNED,
                            b'u' => param.flags |= SPARM_UNSIGNED,
                            _ => {
                                let msg = bfmt!("invalid radix specifier `/", text, "'");
                                self.nonfatal(msg)?;
                                break;
                            }
                        }
                    }
                }
                TOKEN_ID if !name => {
                    param.name = self.tk.text(token).to_vec();
                    name = true;
                }
                TOKEN_EQ => param.flags |= SPARM_EVAL,
                TOKEN_AND => param.flags |= SPARM_STR,
                TOKEN_DBL_AND => param.flags |= SPARM_STR | SPARM_CONDQUOTE,
                TOKEN_BOOL_NOT => param.flags |= SPARM_NOSTRIP,
                TOKEN_PLUS => {
                    param.flags |= SPARM_GREEDY | SPARM_OPTIONAL;
                    greedy = true;
                }
                TOKEN_DIV => {
                    if param.flags & SPARM_EVAL == 0 {
                        self.nonfatal("radix specifier for parameter without `='")?;
                    }
                    parsing_radix = true;
                }
                TOKEN_COMMA | TOKEN_RPAR => {
                    if kind == TOKEN_RPAR {
                        done = true;
                    } else if greedy {
                        self.nonfatal("greedy parameter must be last")?;
                    }
                    params.push(std::mem::take(&mut param));
                    name = false;
                    parsing_radix = false;
                }
                TOKEN_WHITESPACE => {}
                _ => {
                    if !garbage {
                        let text = self.tk.text(token);
                        let msg = bfmt!("garbage `", text, "' in macro parameter list");
                        self.nonfatal(msg)?;
                        garbage = true;
                    }
                }
            }
            *place = token;
        }
        Ok(params)
    }

    // Expansion.

    /// Joins tokens around `%+` and, by the masks, tokens that follow each other. `head` is the
    /// token before the list. Returns whether anything changed.
    pub(super) fn paste_tokens(
        &mut self,
        head: TokId,
        masks: &[ConcatMask],
        explicit: bool,
    ) -> Result<bool, Halt> {
        let is_gap = |kind: i32| matches!(kind, TOKEN_WHITESPACE | TOKEN_PASTE);
        let mut pasted = false;
        let mut tok = self.tk.next(head);
        // The tokens before the current one and before the last one that is not blank.
        let mut prev_next = head;
        let mut prev_nonspace = (!is_gap(self.tk.kind(tok))).then_some(head);

        while let Some((token, mut next)) =
            tok.and_then(|token| Some((token, self.tk.next(token)?)))
        {
            self.meter.step(1);
            self.check_tokens()?;
            let mut did_paste = false;
            match self.tk.kind(token) {
                TOKEN_WHITESPACE => {
                    let rest = self.tk.zap_white(Some(next));
                    self.tk.set_next(token, rest);
                    match rest {
                        Some(rest) => next = rest,
                        None => break,
                    }
                }
                TOKEN_PASTE if explicit => {
                    pasted = true;
                    did_paste = true;
                    prev_next = prev_nonspace.unwrap_or(head);
                    let first = prev_nonspace.and_then(|place| self.tk.next(place));
                    let gap = first.unwrap_or(prev_next);
                    let mut rest = self.tk.next(gap);
                    while let Some(token) = rest.filter(|token| is_gap(self.tk.kind(*token))) {
                        rest = self.tk.free_token(token);
                    }
                    self.tk.set_next(gap, rest);
                    let Some(second) = rest else {
                        break;
                    };
                    next = second;
                    if first.is_none() {
                        // Nothing is on the left, so the next operator pastes to this token.
                        prev_nonspace = Some(head);
                    }
                    if let Some(first) = first {
                        let again = self.tk.is(first, TOKEN_PASTE);
                        let text = bfmt!(self.tk.text(first), self.tk.text(second));
                        self.tk.free_token(first);
                        let rest = self.tk.free_token(second);
                        let made = match self.tokenize(&text)? {
                            Some(made) => made,
                            None => self.tk.new_white(None),
                        };
                        let last = self.tk.append(Some(made), prev_next);
                        self.tk.set_next(last, rest);
                        next = made;
                        if again && self.tk.is(made, TOKEN_PASTE) {
                            // The same two tokens came back.
                            prev_next = made;
                            prev_nonspace = Some(made);
                            match self.tk.next(made) {
                                Some(rest) => next = rest,
                                None => break,
                            }
                        }
                    }
                }
                kind => {
                    let mask = masks.iter().find(|mask| concat_match(kind, mask.head));
                    if let Some(mask) = mask {
                        let mut text = self.tk.text(token).to_vec();
                        let mut end = Some(next);
                        while let Some(token) =
                            end.filter(|token| concat_match(self.tk.kind(*token), mask.tail))
                        {
                            text.extend_from_slice(self.tk.text(token));
                            end = self.tk.next(token);
                        }
                        if end != Some(next) {
                            let mut old = Some(token);
                            while let Some(token) = old.filter(|_| old != end) {
                                old = self.tk.free_token(token);
                            }
                            let made = self.tokenize(&text)?;
                            self.tk.set_next(prev_next, made);
                            let mut last = made.unwrap_or(prev_next);
                            while let Some(token) = self.tk.next(last) {
                                if !is_gap(self.tk.kind(token)) {
                                    prev_nonspace = Some(last);
                                }
                                last = token;
                            }
                            self.tk.set_next(last, end);
                            prev_next = last;
                            pasted = true;
                            did_paste = true;
                            match end {
                                Some(end) => next = end,
                                None => break,
                            }
                        }
                    }
                }
            }
            if !did_paste {
                prev_next = token;
                if !is_gap(self.tk.kind(next)) {
                    prev_nonspace = Some(prev_next);
                }
            }
            tok = Some(next);
        }
        Ok(pasted)
    }

    /// Counts the arguments of a call. Zero means that this is not a call. The second value is
    /// the closing parenthesis.
    pub(super) fn count_smacro_args(&mut self, list: List) -> Result<(usize, List), Halt> {
        let mut list = self.tk.skip_white(list);
        if !self.tk.is(list, TOKEN_LPAR) {
            return Ok((0, None));
        }
        let mut nparam = 1usize;
        let mut paren = 1usize;
        let mut brackets = 0usize;
        let mut walked = 0usize;
        while paren != 0 {
            walked = walked.wrapping_add(1);
            list = self.tk.next(list);
            if list.is_none() {
                self.tk.walk(walked);
                self.check_tokens()?;
                self.nonfatal("macro call expects terminating `)'")?;
                return Ok((0, None));
            }
            match self.tk.kind(list) {
                TOKEN_COMMA if brackets == 0 && paren == 1 => nparam = nparam.wrapping_add(1),
                TOKEN_LBRACE => brackets = brackets.wrapping_add(1),
                TOKEN_RBRACE => brackets = brackets.saturating_sub(1),
                TOKEN_LPAR if brackets == 0 => paren = paren.wrapping_add(1),
                TOKEN_RPAR if brackets == 0 => paren = paren.wrapping_sub(1),
                _ => {}
            }
        }
        self.tk.walk(walked);
        self.check_tokens()?;
        Ok((nparam, list))
    }

    /// Copies the arguments of a call that was counted before. Missing ones are empty. Returns
    /// them with the closing parenthesis.
    pub(super) fn parse_smacro_args(
        &mut self,
        list: List,
        nparam: usize,
        specs: &[SmacParam],
    ) -> (Vec<List>, List) {
        let greedy = specs
            .last()
            .is_some_and(|param| param.flags & SPARM_GREEDY != 0);
        let nparam = if greedy {
            specs.len()
        } else {
            nparam.max(specs.len())
        };
        let mut params = Vec::with_capacity(nparam);
        let mut spec = 0usize;
        let flags_of = |spec: usize| specs.get(spec).map_or(0, |param| param.flags);
        let mut flags = flags_of(0);
        let mut white = false;
        let mut bracketed = false;
        let mut brackets = 0usize;
        let mut paren = 1usize;
        let head = self.tk.anchor(None);
        let mut tail = head;
        let mut list = self.tk.skip_white(list);

        loop {
            list = self.tk.next(list);
            let Some(token) = list else {
                break;
            };
            let mut skip = false;
            match self.tk.kind(token) {
                TOKEN_WHITESPACE if flags & SPARM_NOSTRIP == 0 => {
                    white |= brackets != 0 || tail != head;
                    skip = true;
                }
                TOKEN_COMMA if brackets == 0 && paren == 1 && flags & SPARM_GREEDY == 0 => {
                    params.push(self.tk.cut(head));
                    tail = head;
                    bracketed = false;
                    skip = true;
                    if flags & SPARM_VARADIC == 0 {
                        spec = spec.wrapping_add(1);
                        flags = flags_of(spec);
                    }
                }
                TOKEN_LBRACE => {
                    if !bracketed {
                        bracketed = tail == head && flags & SPARM_NOSTRIP == 0;
                        skip = bracketed;
                    }
                    brackets = brackets.wrapping_add(1);
                }
                TOKEN_RBRACE if brackets > 0 => {
                    brackets = brackets.wrapping_sub(1);
                    skip = brackets == 0 && bracketed;
                }
                TOKEN_LPAR if brackets == 0 => paren = paren.wrapping_add(1),
                TOKEN_RPAR if brackets == 0 => {
                    paren = paren.wrapping_sub(1);
                    if paren == 0 {
                        break;
                    }
                }
                _ => {}
            }
            if !skip {
                if std::mem::take(&mut white) {
                    let blank = self.tk.new_white(None);
                    self.tk.set_next(tail, Some(blank));
                    tail = blank;
                }
                let copy = self.tk.dup_token(None, token);
                self.tk.set_next(tail, Some(copy));
                tail = copy;
            }
        }
        params.push(self.tk.unanchor(head));
        while params.len() < nparam {
            params.push(None);
        }
        (params, list)
    }

    /// Expands an argument and puts it into quotes.
    pub(super) fn expand_sparm_str(&mut self, param: List, flags: u32) -> Result<List, Halt> {
        let list = self.expand_smacro_noreset(param)?;
        if flags & SPARM_CONDQUOTE != 0
            && self.tk.is(list, TOKEN_STR)
            && self.tk.next(list).is_none()
        {
            return Ok(list);
        }
        let text = self.detoken(list, false)?;
        self.tk.free_list(list);
        Ok(Some(self.make_tok_qstr(None, c_str(&text))))
    }

    /// Reads an argument that must be a number.
    fn expand_sparm_eval(
        &mut self,
        name: &[u8],
        index: usize,
        param: List,
        spec: &SmacParam,
    ) -> Result<(List, bool), Halt> {
        let list = self.expand_smacro_noreset(param)?;
        let list = self.tk.zap_white(list);
        if list.is_none() {
            if spec.def.is_some() {
                return Ok((self.tk.dup_list(spec.def), true));
            }
            if spec.flags & SPARM_OPTIONAL != 0 {
                return Ok((None, true));
            }
        }
        let mut tv = TokenVal::invalid();
        let (value, _) = self.pp_evaluate(list, usize::MAX, &mut tv)?;
        self.tk.free_list(list);
        let Some(value) = value else {
            return Ok((None, false));
        };
        let problem = if tv.t_type != TOKEN_EOS {
            "invalid expression"
        } else if !is_simple(&value) {
            "non-constant expression"
        } else {
            let unsigned = spec.flags & SPARM_UNSIGNED != 0;
            let value = reloc_value(&value);
            let token = self.make_tok_num_radix(None, value, spec.radix, unsigned);
            return Ok((Some(token), false));
        };
        #[rustfmt::skip]
        let msg = bfmt!(
            problem, " in parameter ", index.wrapping_add(1), " of ", macro_type(name),
            " `", name, "'",
        );
        self.nonfatal(msg)?;
        Ok((None, false))
    }

    /// Makes the expansion of a macro. `mstart` is the token with its name in the call.
    pub(super) fn expand_smacro_with_params(
        &mut self,
        number: usize,
        mstart: TokId,
        params: &mut [List],
    ) -> Result<List, Halt> {
        let Some(smac) = self.pp.smac.get_mut(number) else {
            return Ok(None);
        };
        smac.in_progress = smac.in_progress.wrapping_add(1);
        let name = Rc::clone(&smac.name);
        let specs = Rc::clone(&smac.params);

        let mut spec = specs.iter();
        let mut current = spec.next();
        for (index, param) in params.iter_mut().enumerate() {
            let Some(known) = current else {
                break;
            };
            if known.flags & SPARM_VARADIC == 0 {
                current = spec.next();
            }
            if known.flags & SPARM_EVAL != 0 {
                let list = param.take();
                let (value, done) = self.expand_sparm_eval(&name, index, list, known)?;
                *param = value;
                if done {
                    continue;
                }
            }
            if known.flags & SPARM_STR != 0 {
                *param = self.expand_sparm_str(param.take(), known.flags)?;
            }
        }

        let mut list = self.expand_magic(number, params)?;
        let mut after = None;
        let mut tline: List = None;
        let mut cond_comma = false;
        while let Some(token) = list {
            self.check_tokens()?;
            let mut next = self.tk.next(token);
            let mut made = Some(token);
            match self.tk.kind(token) {
                TOKEN_PREPROC_Q | TOKEN_PREPROC_SQ => {
                    self.tk.free_token(token);
                    made = Some(self.tk.dup_token(tline, mstart));
                }
                TOKEN_PREPROC_QQ | TOKEN_PREPROC_SQQ => {
                    let kind = self.tk.kind(mstart);
                    let mut text = Vec::new();
                    if kind == TOKEN_LOCAL_MACRO {
                        text = self.tk.text(mstart).to_vec();
                        let tail = self.get_ctx(&text)?.map(|(_, tail)| tail.len());
                        text.truncate(text.len().wrapping_sub(tail.unwrap_or(text.len())));
                    }
                    text.extend_from_slice(&name);
                    self.tk.set_kind(token, kind);
                    self.tk.set_text(token, &text);
                    self.tk.set_next(token, tline);
                }
                TOKEN_COND_COMMA => {
                    self.tk.free_token(token);
                    made = cond_comma.then(|| self.tk.new_char(tline, b','));
                }
                TOKEN_ID | TOKEN_PREPROC_ID | TOKEN_LOCAL_MACRO => {
                    // The expansion may take its arguments from what follows.
                    self.tk.set_next(token, tline);
                    let head = self.tk.anchor(Some(token));
                    let mut place = head;
                    self.expand_one_smacro(&mut place)?;
                    tline = self.tk.next(place);
                    made = self.tk.unanchor(head);
                }
                kind if is_smac_param(kind) => {
                    self.tk.free_token(token);
                    made = None;
                    after = next;
                    let Some(&param) = params.get(smac_nparam(kind)) else {
                        // `%map` leaves out an optional parameter.
                        return Err(self.panic(PANIC_PARAM));
                    };
                    next = self.tk.dup_reverse(param, None);
                    cond_comma = false;
                }
                _ => self.tk.set_next(token, tline),
            }
            if made.is_some() {
                let end = std::mem::replace(&mut tline, made);
                while !cond_comma && made.is_some() && made != end {
                    cond_comma = !self.tk.white(made);
                    made = self.tk.next(made);
                }
            }
            list = next.or_else(|| after.take());
        }

        if let Some(smac) = self.pp.smac.get_mut(number) {
            smac.in_progress = smac.in_progress.wrapping_sub(1);
        }
        Ok(tline)
    }

    /// Expands the token after `place`, if that is a macro. `place` moves to the end of the
    /// expansion, or past the token. Returns whether there was a macro.
    fn expand_one_smacro(&mut self, place: &mut TokId) -> Result<bool, Halt> {
        let Some(mstart) = self.tk.next(*place) else {
            return Ok(false);
        };
        self.meter.step(1);
        let deadman = &mut self.pp.smacro_deadman;
        deadman.total = deadman.total.wrapping_sub(1);
        deadman.levels = deadman.levels.wrapping_sub(1);
        let too_deep = self.pp.smacro_depth >= DEPTH_MAX;
        self.pp.smacro_depth = self.pp.smacro_depth.wrapping_add(1);
        let expanded = if deadman.total < 0 || deadman.levels < 0 || too_deep {
            if !std::mem::replace(&mut deadman.triggered, true) {
                self.nonfatal("interminable macro recursion")?;
            }
            false
        } else {
            self.expand_macro_call(place, mstart)?
        };
        if !expanded {
            *place = mstart;
        }
        self.pp.smacro_depth = self.pp.smacro_depth.wrapping_sub(1);
        let deadman = &mut self.pp.smacro_deadman;
        deadman.levels = deadman.levels.wrapping_add(1);
        Ok(expanded)
    }

    fn expand_macro_call(&mut self, place: &mut TokId, mstart: TokId) -> Result<bool, Halt> {
        let mut local = None;
        match self.tk.kind(mstart) {
            TOKEN_ID | TOKEN_PREPROC_ID => {}
            TOKEN_LOCAL_MACRO => {
                let name = self.tk.text(mstart).to_vec();
                local = self.get_ctx(&name)?;
                if local.is_none() {
                    return Ok(false);
                }
            }
            _ => return Ok(false),
        }
        let context = local.as_ref().map(|(context, _)| *context);
        let mname = match &local {
            Some((_, tail)) => tail.as_slice(),
            None => self.tk.text(mstart),
        };
        let chain = self.smac_chain(context, mname);
        self.meter.step(chain.len());
        let named = |number: usize| {
            let smac = self.pp.smac.get(number)?;
            same_name(&smac.name, mname, smac.casesense).then_some(smac)
        };
        let first = chain.iter().rposition(|&number| {
            named(number).is_some_and(|smac| !(smac.alias && self.pp.noaliases))
        });
        let Some((first, mut number)) = first.and_then(|first| Some((first, *chain.get(first)?)))
        else {
            return Ok(false);
        };

        let mut end = Some(mstart);
        let mut nparam = 0;
        if self
            .pp
            .smac
            .get(number)
            .is_some_and(|smac| !smac.params.is_empty())
        {
            let start = self.tk.skip_tok_white(Some(mstart));
            if !self.tk.is(start, TOKEN_LPAR) {
                return Ok(false);
            }
            let mname = mname.to_vec();
            nparam = self.count_smacro_args(start)?.0;
            if nparam == 0 {
                return Ok(false);
            }
            let chain = self.smac_chain(context, &mname);
            let fits = chain
                .iter()
                .take(first.wrapping_add(1))
                .rev()
                .find(|number| {
                    self.pp.smac.get(**number).is_some_and(|smac| {
                        same_name(&smac.name, &mname, smac.casesense) && smac.takes(nparam)
                    })
                });
            let Some(&fits) = fits else {
                #[rustfmt::skip]
                let msg = bfmt!(
                    "single-line macro `", mname, "' exists, but not taking ", nparam,
                    " parameter", plural(nparam),
                );
                self.warn(WARN_PP_MACRO_PARAMS_SINGLE, msg)?;
                return Ok(false);
            };
            number = fits;
            end = start;
        }
        let Some(smac) = self.pp.smac.get(number) else {
            return Ok(false);
        };
        if smac.in_progress != 0 && !smac.recursive {
            return Ok(false);
        }

        let mut params = Vec::new();
        if nparam != 0 {
            let specs = Rc::clone(&smac.params);
            self.meter.step(specs.len());
            // A macro of the same name without parameters fits any call. Its call still
            // has parameters.
            (params, end) = self.parse_smacro_args(end, nparam, &specs);
        }
        let rest = end.and_then(|end| self.tk.cut(end));
        let expansion = self.expand_smacro_with_params(number, mstart, &mut params)?;
        for param in params {
            self.tk.free_list(param);
        }
        let last = self.tk.append(expansion, *place);
        self.tk.set_next(last, rest);
        *place = last;
        self.tk.free_list(Some(mstart));
        Ok(true)
    }

    /// Expands all single-line macros of a line. The first token keeps its number, so a list
    /// that leads to it stays whole.
    pub(super) fn expand_smacro(&mut self, list: List) -> Result<List, Halt> {
        self.pp.smacro_deadman = Deadman {
            total: self.limit(LIMIT_MACRO_TOKENS),
            levels: self.limit(LIMIT_MACRO_LEVELS),
            triggered: false,
        };
        self.expand_smacro_noreset(list)
    }

    pub(super) fn expand_smacro_noreset(&mut self, list: List) -> Result<List, Halt> {
        let Some(first) = list else {
            return Ok(None);
        };
        let rest = self.tk.next(first);
        let copy = self.tk.dup_token(rest, first);
        let head = self.tk.anchor(Some(copy));
        // Tokens are pasted at least once.
        let mut expanded = true;
        loop {
            // Messages of a round that is followed by another one are dropped.
            self.err.hold_push();
            let mut place = head;
            while self.tk.next(place).is_some() {
                expanded |= self.expand_one_smacro(&mut place)?;
            }
            if !expanded || !self.paste_tokens(head, &SMAC_MASKS, true)? {
                break;
            }
            self.error_hold_pop(false)?;
            expanded = false;
        }
        self.error_hold_pop(true)?;
        let made = match self.tk.unanchor(head) {
            Some(made) => made,
            None => self.tk.new_white(None),
        };
        self.tk.steal(first, made);
        let rest = self.tk.free_token(made);
        self.tk.set_next(first, rest);
        Ok(list)
    }

    /// Expands a name that has several parts. A name of one part stays as it is.
    pub(super) fn expand_id(&mut self, list: List) -> Result<List, Halt> {
        let Some(first) = list else {
            return Ok(None);
        };
        let mut last = first;
        let is_part = |kind: i32| {
            matches!(
                kind,
                TOKEN_ID | TOKEN_PREPROC_ID | TOKEN_LOCAL_MACRO | TOKEN_NUM
            )
        };
        while let Some(next) = self
            .tk
            .next(last)
            .filter(|next| is_part(self.tk.kind(*next)))
        {
            last = next;
        }
        if last == first || self.tk.next(first).is_none() {
            return Ok(list);
        }
        let rest = self.tk.cut(last);
        let list = self.expand_smacro(list)?;
        if let Some(last) = self.tk.last(list) {
            self.tk.set_next(last, rest);
        }
        Ok(list)
    }
}
