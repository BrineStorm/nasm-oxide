//! Conditions of `%if` and its relatives.

use super::directives::{Cond, nasm_directive, tasm_directive};
use super::include::{CondState, INC_EXACT, INC_PROBE};
use super::mmacro::MMacro;
use super::tok::List;
use crate::bytes::{at, bfmt, from, is_space, skip_spaces};
use crate::error::Halt;
use crate::exprlib::{is_simple, reloc_value};
use crate::generated::warnings::WARN_PP_TRAILING;
use crate::session::Core;
use crate::stdscan::TokenVal;
use crate::token::*;

const COMMA: i32 = b',' as i32;

impl Core<'_> {
    /// Decides a condition and frees its list.
    pub(super) fn if_condition(
        &mut self,
        list: List,
        cond: Cond,
        negative: bool,
        name: &[u8],
    ) -> Result<CondState, Halt> {
        // The list stays behind an anchor, so every expansion can replace it.
        let mut list = list;
        let result = self.condition(&mut list, cond, name);
        self.tk.free_list(list);
        Ok(match result? {
            Answer::Is(value) if value != negative => CondState::IfTrue,
            Answer::Is(_) => CondState::IfFalse,
            Answer::Never => CondState::Never,
            Answer::Failed => CondState::Failed,
        })
    }

    fn condition(&mut self, list: &mut List, cond: Cond, name: &[u8]) -> Result<Answer, Halt> {
        let is = match cond {
            Cond::Ctx => {
                let mut found = false;
                let mut place = *list;
                loop {
                    place = self.tk.skip_white(place);
                    if place.is_none() {
                        break;
                    }
                    if !self.tk.is(place, TOKEN_ID) {
                        return self.expects(name, "context identifiers");
                    }
                    let current = self.pp.contexts.last();
                    let current = current.and_then(|context| context.name.as_deref());
                    let text = self.tk.text(place);
                    found |= current.is_some_and(|current| current.eq_ignore_ascii_case(text));
                    place = self.tk.next(place);
                }
                found
            }
            Cond::Def | Cond::DefAlias => {
                let alias = cond == Cond::DefAlias;
                let mut place = *list;
                loop {
                    if place.is_none() {
                        break false;
                    }
                    place = self.tk.skip_white(place);
                    if !self.tk.macro_or_func_id(place) {
                        return self.expects(name, "macro identifiers");
                    }
                    let full = self.tk.text(place).to_vec();
                    let (context, word) = match self.get_ctx(&full)? {
                        Some((context, word)) => (Some(context), word),
                        None => (None, full),
                    };
                    let number = self.smacro_defined(context, &word, 0, true, alias);
                    let smac = number.and_then(|number| self.pp.smac.get(number));
                    if smac.is_some_and(|smac| smac.alias == alias) {
                        break true;
                    }
                    place = self.tk.next(place);
                }
            }
            Cond::Difi => return Ok(Answer::Never),
            Cond::Directive => {
                *list = self.expand_smacro(*list)?;
                let text = match self.tk.skip_white(*list) {
                    Some(token) => {
                        self.unquote_token(token);
                        self.tk.text(token).to_vec()
                    }
                    None => Vec::new(),
                };
                self.is_directive(&text)
            }
            Cond::Empty => {
                *list = self.expand_smacro(*list)?;
                self.tk.skip_white(*list).is_none()
            }
            Cond::Env => {
                *list = self.expand_smacro(*list)?;
                let mut found = false;
                let mut place = *list;
                while place.is_some() {
                    place = self.tk.skip_white(place);
                    let kind = self.tk.kind(place);
                    let Some(token) = place.filter(|_| {
                        matches!(
                            kind,
                            TOKEN_ID | TOKEN_STR | TOKEN_INTERNAL_STR | TOKEN_ENVIRON
                        )
                    }) else {
                        return self.expects(name, "environment variable names");
                    };
                    found |= self.pp_getenv(token, false)?.is_some();
                    place = self.tk.next(token);
                }
                found
            }
            Cond::File => {
                let Some((file, token)) = self.tlist_filename(list.take(), name)? else {
                    return Ok(Answer::Never);
                };
                self.tk.free_token(token);
                let found = self.inc_fopen(&file, false, INC_PROBE | INC_EXACT)?;
                found.path.is_some()
            }
            Cond::Idn | Cond::Idni => return self.identical(list, cond == Cond::Idn, name),
            Cond::Macro => return self.macro_exists(list, name),
            Cond::Id | Cond::Num | Cond::Str => {
                *list = self.expand_smacro(*list)?;
                let mut place = self.tk.skip_white(*list);
                if cond == Cond::Num {
                    while matches!(self.tk.kind(place), kind
                        if kind == i32::from(b'-') || kind == i32::from(b'+'))
                    {
                        place = self.tk.skip_tok_white(place);
                    }
                }
                let kind = match cond {
                    Cond::Id => TOKEN_ID,
                    Cond::Num => TOKEN_NUM,
                    _ => TOKEN_STR,
                };
                self.tk.is(place, kind)
            }
            Cond::Token => {
                *list = self.expand_smacro(*list)?;
                let place = self.tk.skip_white(*list);
                place.is_some() && self.tk.skip_tok_white(place).is_none()
            }
            Cond::Usable | Cond::Using => {
                let Some((_, package)) = self.get_use_pkg(list.take(), name)? else {
                    return Ok(Answer::Never);
                };
                let loaded = |number: usize| self.pp.use_loaded.get(number) == Some(&true);
                package.is_some_and(|number| cond == Cond::Usable || loaded(number))
            }
            Cond::Expr => {
                *list = self.expand_smacro(*list)?;
                let mut tv = TokenVal::invalid();
                let (value, _) = self.pp_evaluate(*list, usize::MAX, &mut tv)?;
                let Some(value) = value else {
                    return Ok(Answer::Failed);
                };
                if tv.t_type != 0 {
                    self.warn(
                        WARN_PP_TRAILING,
                        "trailing garbage after expression ignored",
                    )?;
                }
                if !is_simple(&value) {
                    self.nonfatal(bfmt!("non-constant value given to `", name, "'"))?;
                    return Ok(Answer::Never);
                }
                reloc_value(&value) != 0
            }
            Cond::Bogus => {
                self.nonfatal(bfmt!("unknown preprocessor directive `", name, "'"))?;
                return Ok(Answer::Never);
            }
        };
        Ok(Answer::Is(is))
    }

    fn expects(&mut self, name: &[u8], what: &str) -> Result<Answer, Halt> {
        self.nonfatal(bfmt!("`", name, "' expects ", what))?;
        Ok(Answer::Never)
    }

    /// `%ifidn a,b`.
    fn identical(&mut self, list: &mut List, case: bool, name: &[u8]) -> Result<Answer, Halt> {
        *list = self.expand_smacro(*list)?;
        let mut comma = *list;
        while self.tk.isnt(comma, COMMA) {
            comma = self.tk.next(comma);
        }
        if comma.is_none() {
            return self.expects(name, "two comma-separated arguments");
        }
        let mut left = *list;
        let mut right = self.tk.next(comma);
        while self.tk.isnt(left, COMMA) && right.is_some() {
            if self.tk.is(right, COMMA) {
                self.nonfatal(bfmt!("`", name, "': more than one comma on line"))?;
                return Ok(Answer::Never);
            }
            if self.tk.white(left) {
                left = self.tk.next(left);
                continue;
            }
            if self.tk.white(right) {
                right = self.tk.next(right);
                continue;
            }
            let (Some(a), Some(b)) = (left, right) else {
                break;
            };
            if self.tk.kind(a) != self.tk.kind(b) {
                return Ok(Answer::Is(false));
            }
            self.unquote_token(a);
            self.unquote_token(b);
            let (a_text, b_text) = (self.tk.text(a), self.tk.text(b));
            let same = if case {
                a_text == b_text
            } else {
                a_text.eq_ignore_ascii_case(b_text)
            };
            if !same {
                return Ok(Answer::Is(false));
            }
            left = self.tk.next(a);
            right = self.tk.next(b);
        }
        // Blanks before the comma make the arguments different.
        Ok(Answer::Is(self.tk.is(left, COMMA) && right.is_none()))
    }

    /// `%ifmacro name 1-2`.
    fn macro_exists(&mut self, list: &mut List, directive: &[u8]) -> Result<Answer, Halt> {
        let rest = self.tk.zap_white(list.take());
        *list = self.expand_id(rest)?;
        let Some(name) = list.filter(|name| self.tk.is(*name, TOKEN_ID)) else {
            return self.expects(directive, "a macro name");
        };
        let text = self.tk.text(name).to_vec();
        let rest = self.tk.cut(name);
        let rest = self.expand_smacro(rest)?;
        self.tk.set_next(name, rest);
        let mut place = self.tk.skip_white(rest);
        let mut spec = MMacro {
            nparam_max: i32::MAX as usize,
            ..MMacro::default()
        };
        if self.tk.is(place, TOKEN_NUM) {
            place = self.read_param_range(place, &mut spec, directive)?;
        } else if place.is_some() {
            self.expects(directive, "a parameter count or nothing")?;
            place = self.read_param_end(place, &mut spec, directive)?;
        }
        let chain = self.pp.mmacros.get(&text);
        self.meter.compare(chain.len(), text.len());
        let found = chain.iter().filter_map(|&number| self.pp.mmac.get(number));
        let found = found
            .filter(|mmac| mmac.name.as_deref() == Some(&text[..]))
            .any(|mmac| mmac.overlaps(&spec));
        if self.tk.next(place).is_some() {
            let msg = bfmt!("trailing garbage after `", directive, "' ignored");
            self.warn(WARN_PP_TRAILING, msg)?;
        }
        Ok(Answer::Is(found))
    }

    /// Whether the assembler or the preprocessor knows a directive, for `%ifdirective`.
    fn is_directive(&mut self, name: &[u8]) -> bool {
        let mut name = skip_spaces(name);
        let bracket = at(name, 0) == b'[';
        if bracket {
            name = skip_spaces(from(name, 1));
        }
        if !bracket {
            if at(name, 0) == b'%' {
                return nasm_directive(name).is_some();
            }
            if self.cmd.tasm && tasm_directive(name).is_some() {
                return true;
            }
        }
        let end = name.iter().position(|&byte| is_space(byte));
        let word = name.get(..end.unwrap_or(name.len())).unwrap_or_default();
        self.directive_known(word)
    }
}

/// The answer to a condition.
enum Answer {
    Is(bool),
    /// The condition makes no sense, so no branch is read.
    Never,
    /// The expression has an error.
    Failed,
}
