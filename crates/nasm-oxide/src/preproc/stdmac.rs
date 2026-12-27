//! Macros and functions that the preprocessor computes itself, like `__?LINE?__` and `%eval`.

use super::directives::{CONDITIONS, Cond, is_function};
use super::include::CondState;
use super::include::{INC_EXACT, INC_PROBE};
use super::state::*;
use super::tok::{List, TokId, tok_smac_param};
use super::tokenize::c_str;
use crate::bytes::{bfmt, hex_value};
use crate::error::Halt;
use crate::exprlib::{is_simple, reloc_value};
use crate::generated::warnings::WARN_PP_SEL_RANGE;
use crate::limits::{LIMIT_INFO, LIMIT_MAX_VAL};
use crate::numstr::{NUMSTR_MAXBASE, numstr};
use crate::session::Core;
use crate::stdscan::TokenVal;
use crate::token::*;
use std::rc::Rc;

/// How a macro makes its expansion.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) enum Magic {
    /// From the text of its definition.
    #[default]
    Plain,
    Abs,
    B2hs,
    Bits,
    Chr,
    Cond,
    Count,
    Default,
    Depend,
    Env,
    File,
    /// The flag is set when the case matters.
    Find(bool),
    Hs2b,
    /// A condition and whether it is negated.
    Is(Cond, bool),
    Join,
    Limit,
    Line,
    ListOptions,
    Map,
    Null,
    Num,
    Ord,
    Pathsearch,
    Ptr,
    Realpath,
    Sel,
    Selbits,
    Strcat,
    Strlen,
    Substr,
    Tok,
}

const STRING: u32 = SPARM_STR | SPARM_CONDQUOTE;

static MACROS: [(&str, Magic); 6] = [
    ("__?FILE?__", Magic::File),
    ("__?LINE?__", Magic::Line),
    ("__?BITS?__", Magic::Bits),
    ("__?PTR?__", Magic::Ptr),
    ("__?DEFAULT?__", Magic::Default),
    ("__?LIST_OPTIONS?__", Magic::ListOptions),
];

/// Functions with the flags of their parameters.
static FUNCTIONS: [(&str, Magic, &[u32]); 27] = [
    ("%abs", Magic::Abs, &[SPARM_EVAL]),
    (
        "%chr",
        Magic::Chr,
        &[SPARM_EVAL | SPARM_OPTIONAL | SPARM_VARADIC],
    ),
    ("%count", Magic::Count, &[SPARM_VARADIC]),
    ("%depend", Magic::Depend, &[0]),
    ("%eval", Magic::Join, &[SPARM_EVAL | SPARM_VARADIC]),
    ("%hs2b", Magic::Hs2b, &[STRING | SPARM_VARADIC]),
    ("%map", Magic::Map, &[SPARM_VARADIC]),
    ("%null", Magic::Null, &[SPARM_GREEDY]),
    ("%pathsearch", Magic::Pathsearch, &[0]),
    ("%realpath", Magic::Realpath, &[0]),
    ("%selbits", Magic::Selbits, &[SPARM_VARADIC]),
    ("%str", Magic::Join, &[SPARM_GREEDY | SPARM_STR]),
    ("%strcat", Magic::Strcat, &[STRING | SPARM_VARADIC]),
    ("%strlen", Magic::Strlen, &[STRING]),
    ("%tok", Magic::Tok, &[STRING]),
    (
        "%hex",
        Magic::Join,
        &[SPARM_EVAL | SPARM_UNSIGNED | SPARM_VARADIC],
    ),
    ("%sel", Magic::Sel, &[SPARM_EVAL, SPARM_VARADIC]),
    ("%cond", Magic::Cond, &[SPARM_EVAL, 0, SPARM_OPTIONAL]),
    (
        "%num",
        Magic::Num,
        &[
            SPARM_EVAL,
            SPARM_EVAL | SPARM_OPTIONAL,
            SPARM_EVAL | SPARM_OPTIONAL,
        ],
    ),
    (
        "%substr",
        Magic::Substr,
        &[STRING, SPARM_EVAL, SPARM_EVAL | SPARM_OPTIONAL],
    ),
    (
        "%ord",
        Magic::Ord,
        &[
            STRING,
            SPARM_EVAL | SPARM_OPTIONAL,
            SPARM_EVAL | SPARM_OPTIONAL,
        ],
    ),
    ("%b2hs", Magic::B2hs, &[STRING, STRING | SPARM_OPTIONAL]),
    ("%limit", Magic::Limit, &[STRING, STRING | SPARM_OPTIONAL]),
    ("%env", Magic::Env, &[STRING]),
    ("%env", Magic::Env, &[STRING, SPARM_GREEDY]),
    (
        "%findi",
        Magic::Find(false),
        &[STRING, SPARM_VARADIC | SPARM_OPTIONAL],
    ),
    (
        "%find",
        Magic::Find(true),
        &[STRING, SPARM_VARADIC | SPARM_OPTIONAL],
    ),
];

/// The letters of the options of the listing, quoted.
pub(super) fn list_options(options: u64) -> Vec<u8> {
    let letters = (b'a'..=b'z').chain(b'A'..=b'Z').chain(b'0'..=b'9');
    let mut options = options >> 2;
    let mut text = Vec::new();
    for letter in letters {
        if options & 1 != 0 {
            text.push(letter);
        }
        options >>= 1;
    }
    text
}

fn hex_digit(digit: u8) -> u8 {
    char::from_digit(u32::from(digit), 16).map_or(b'0', |digit| digit as u8)
}

impl Core<'_> {
    pub(super) fn add_magic(&mut self) -> Result<(), Halt> {
        for (name, magic) in MACROS {
            self.define_magic(name, true, magic, Vec::new())?;
        }
        for (name, magic, flags) in FUNCTIONS {
            // The order is visible in the listing.
            if name == "%hex" {
                self.add_conditions()?;
            }
            let mut params: Vec<SmacParam> = flags
                .iter()
                .map(|&flags| SmacParam {
                    flags,
                    ..SmacParam::default()
                })
                .collect();
            let defaults: &[(usize, i64)] = match name {
                "%num" => &[(1, -1), (2, 10)],
                "%substr" => &[(2, -1)],
                "%ord" => &[(1, 1), (2, 1)],
                _ => &[],
            };
            for &(index, value) in defaults {
                if let Some(param) = params.get_mut(index) {
                    param.def = Some(self.make_tok_num(None, value));
                }
            }
            match name {
                "%hex" => params.iter_mut().for_each(|param| param.radix = b'x'),
                "%b2hs" => {
                    if let Some(param) = params.last_mut() {
                        param.def = Some(self.make_tok_qstr(None, b""));
                    }
                }
                _ => {}
            }
            self.define_magic(name, false, magic, params)?;
        }
        Ok(())
    }

    fn add_conditions(&mut self) -> Result<(), Halt> {
        for negative in [false, true] {
            for (name, cond) in CONDITIONS {
                let param = SmacParam {
                    flags: SPARM_GREEDY,
                    ..SmacParam::default()
                };
                let name = is_function(name, negative);
                self.define_magic(&name, false, Magic::Is(cond, negative), vec![param])?;
            }
        }
        Ok(())
    }

    fn define_magic(
        &mut self,
        name: &str,
        casesense: bool,
        magic: Magic,
        params: Vec<SmacParam>,
    ) -> Result<(), Halt> {
        let template = Template {
            // Functions may call themselves.
            recursive: !params.is_empty(),
            params,
            magic,
            alias: false,
        };
        self.define_smacro(name.as_bytes(), casesense, None, Some(template))?;
        Ok(())
    }

    /// A token that stands for a parameter.
    fn param_token(&mut self, param: usize) -> List {
        Some(self.tk.new_token(None, tok_smac_param(param), b""))
    }

    /// The number in an argument that was evaluated before.
    fn param_num(&mut self, param: Option<&List>) -> Result<i64, Halt> {
        Ok(self
            .get_tok_num(param.copied().flatten())?
            .unwrap_or_default())
    }

    /// The bytes of an argument that is a string.
    fn param_str(&mut self, param: Option<&List>) -> Vec<u8> {
        let Some(token) = param.copied().flatten() else {
            return Vec::new();
        };
        self.unquote_token(token);
        self.tk.text(token).to_vec()
    }

    fn quoted(&mut self, text: &[u8]) -> List {
        Some(self.make_tok_qstr(None, text))
    }

    /// Makes the expansion of a macro in the reverse order.
    pub(super) fn expand_magic(
        &mut self,
        number: usize,
        params: &mut [List],
    ) -> Result<List, Halt> {
        let Some(smac) = self.pp.smac.get(number) else {
            return Ok(None);
        };
        let magic = smac.magic;
        if magic == Magic::Plain {
            return Ok(self.tk.dup_list(smac.expansion));
        }
        let name = Rc::clone(&smac.name);
        let first = params.first().copied().flatten();
        Ok(match magic {
            Magic::Plain | Magic::Null => None,
            Magic::File => match self.src.name_bytes() {
                Some(name) => self.quoted(c_str(&name)),
                None => None,
            },
            Magic::Line => {
                let line = i64::from(self.src.place().lineno);
                Some(self.make_tok_num(None, line))
            }
            Magic::Bits => {
                let bits = i64::from(self.globl.bits);
                Some(self.make_tok_num(None, bits))
            }
            Magic::Ptr => {
                let name = match self.globl.bits {
                    16 => "word",
                    32 => "dword",
                    _ => "qword",
                };
                Some(self.tk.new_token(None, TOKEN_ID, name.as_bytes()))
            }
            Magic::Default => self.default_options(),
            Magic::ListOptions => {
                let text = list_options(self.list.active_options());
                self.quoted(&text)
            }
            Magic::Is(cond, negative) => {
                let list = params.first_mut().and_then(Option::take);
                let result = self.if_condition(list, cond, negative, &name)?;
                Some(self.make_tok_num(None, i64::from(result == CondState::IfTrue)))
            }
            Magic::Join => {
                let mut list = None;
                for (index, param) in params.iter_mut().enumerate() {
                    if index != 0 {
                        list = Some(self.tk.new_char(list, b','));
                    }
                    let mut next = param.take();
                    while let Some(token) = next {
                        next = self.tk.next(token);
                        self.tk.set_next(token, list);
                        list = Some(token);
                    }
                }
                list
            }
            Magic::Strcat => {
                let mut text = Vec::new();
                for param in &*params {
                    text.extend(self.param_str(Some(param)));
                }
                self.quoted(&text)
            }
            Magic::Hs2b => {
                let mut text = Vec::new();
                for param in &*params {
                    let digits = self.param_str(Some(param));
                    hex_to_bytes(&digits, &mut text);
                }
                self.quoted(&text)
            }
            Magic::B2hs => {
                let bytes = self.param_str(params.first());
                let mut text = Vec::new();
                if !bytes.is_empty() {
                    let separator = self.param_str(params.get(1));
                    for (index, byte) in bytes.into_iter().enumerate() {
                        if index != 0 {
                            text.extend_from_slice(&separator);
                        }
                        text.push(hex_digit(byte >> 4));
                        text.push(hex_digit(byte & 15));
                    }
                }
                self.quoted(&text)
            }
            Magic::Substr => {
                let start = self.param_num(params.get(1))?;
                let count = self.param_num(params.get(2))?;
                let text = self.param_str(params.first());
                self.quoted(substr(&text, start, count))
            }
            Magic::Ord => {
                let start = self.param_num(params.get(1))?;
                let count = self.param_num(params.get(2))?;
                let text = self.param_str(params.first());
                let mut list = None;
                for &byte in substr(&text, start, count) {
                    if list.is_some() {
                        list = Some(self.tk.new_char(list, b','));
                    }
                    list = Some(self.make_tok_num(list, i64::from(byte)));
                }
                list
            }
            Magic::Chr => {
                let mut text = Vec::new();
                for param in params.iter().filter(|param| param.is_some()) {
                    text.push(self.param_num(Some(param))? as u8);
                }
                self.quoted(&text)
            }
            Magic::Strlen => {
                let len = self.param_str(params.first()).len();
                let len = i64::try_from(len).unwrap_or(i64::MAX);
                Some(self.make_tok_num(None, len))
            }
            Magic::Tok => {
                let Some(token) = first else {
                    return Ok(None);
                };
                self.unquote_token_cstr(token)?;
                let text = c_str(self.tk.text(token)).to_vec();
                let list = self.tokenize(&text)?;
                self.tk.reverse(list)
            }
            Magic::Sel => {
                let which = self.param_num(params.first())?;
                match usize::try_from(which) {
                    Ok(index) if index > 0 && index < params.len() => self.param_token(index),
                    _ => {
                        let problem = if which < 1 {
                            ") is not a valid selector"
                        } else {
                            ") exceeds the number of arguments"
                        };
                        self.warn(WARN_PP_SEL_RANGE, bfmt!(*name, "(", which, problem))?;
                        None
                    }
                }
            }
            Magic::Cond => {
                let which = if self.param_num(params.first())? != 0 {
                    1
                } else {
                    2
                };
                if which < params.len() {
                    self.param_token(which)
                } else {
                    None
                }
            }
            Magic::Selbits => {
                let which = match self.globl.bits {
                    16 => 0,
                    32 => 1,
                    _ => 2,
                };
                self.param_token(which.min(params.len().saturating_sub(1)))
            }
            Magic::Count => {
                let count = i64::try_from(params.len()).unwrap_or(i64::MAX);
                Some(self.make_tok_num(None, count))
            }
            Magic::Num => self.magic_num(&name, params)?,
            Magic::Abs => {
                let value = self.param_num(params.first())?.unsigned_abs().to_string();
                Some(self.tk.new_token(None, TOKEN_NUM, value.as_bytes()))
            }
            Magic::Map => self.magic_map(&name, params)?,
            // These use up the list, so the caller must not free it again.
            Magic::Pathsearch | Magic::Depend | Magic::Realpath => {
                let list = params.first_mut().and_then(Option::take);
                match magic {
                    Magic::Pathsearch => self.pp_do_pathsearch(list, &name)?,
                    Magic::Depend => self.pp_do_depend(list, &name)?,
                    _ => self.pp_realpath(list, &name)?,
                }
            }
            Magic::Find(casesense) => {
                let wanted = self.param_str(params.first());
                let mut found = 0;
                for (index, param) in params.iter_mut().enumerate().skip(1) {
                    // Arguments after the right one are not expanded.
                    *param = self.expand_sparm_str(param.take(), STRING)?;
                    let text = self.param_str(Some(param));
                    if same_name(&text, &wanted, casesense) {
                        found = i64::try_from(index).unwrap_or(i64::MAX);
                        break;
                    }
                }
                Some(self.make_tok_num(None, found))
            }
            Magic::Env => {
                let value = match first {
                    Some(token) => self.pp_getenv(token, false)?,
                    None => None,
                };
                match value {
                    None if params.len() > 1 => self.param_token(1),
                    value => self.quoted(&value.unwrap_or_default()),
                }
            }
            Magic::Limit => {
                let value = self.magic_limit(&name, params)?;
                Some(self.make_tok_num(None, value))
            }
        })
    }

    /// The parameters of `DEFAULT` that would set the options as they are now.
    fn default_options(&mut self) -> List {
        let rel = self.globl.rel;
        let word = |mask| if rel & mask != 0 { "rel" } else { "abs" };
        let bnd = if self.globl.bnd { "bnd" } else { "nobnd" };
        #[rustfmt::skip]
        let parts = [
            word(EAF_NOTFSGS), ",", "fs", ":", word(EAF_FS), ",", "gs", ":", word(EAF_GS), ",",
            bnd,
        ];
        let mut list = None;
        for part in parts {
            list = Some(match part {
                "," => self.tk.new_char(list, b','),
                ":" => self.tk.new_char(list, b':'),
                _ => self.tk.new_token(list, TOKEN_ID, part.as_bytes()),
            });
        }
        list
    }

    fn magic_num(&mut self, name: &[u8], params: &[List]) -> Result<List, Halt> {
        const MAX_DIGITS: i64 = 256;
        let value = self.param_num(params.first())?;
        let mut digits = self.param_num(params.get(1))?;
        let base = self.param_num(params.get(2))?;
        let mut prefix = match base {
            -2 => "0b",
            -8 => "0q",
            -10 => "0d",
            -16 => "0x",
            _ => "",
        };
        let base = if prefix.is_empty() {
            base
        } else {
            base.wrapping_neg()
        };
        let Some(base) = u64::try_from(base)
            .ok()
            .filter(|base| (2..=NUMSTR_MAXBASE).contains(base))
        else {
            self.nonfatal(bfmt!("invalid base ", base, " in ", name, "()\n"))?;
            return Ok(None);
        };
        if !(-MAX_DIGITS..=MAX_DIGITS).contains(&digits) {
            #[rustfmt::skip]
            let msg = bfmt!("digit count ", digits, " specified to ", name, "() too large");
            self.nonfatal(msg)?;
            digits = -1;
        }
        if digits == 0 && value == 0 {
            prefix = "";
        }
        let text = bfmt!("'", prefix, numstr(value as u64, digits, base), "'");
        Ok(Some(self.tk.new_token(None, TOKEN_STR, &text)))
    }

    fn magic_limit(&mut self, name: &[u8], params: &[List]) -> Result<i64, Halt> {
        let which = self.param_str(params.get(1));
        let which = c_str(&which);
        let lower = which.to_ascii_lowercase();
        let limit = self.param_str(params.first());
        let limit = c_str(&limit);
        let found = LIMIT_INFO
            .iter()
            .position(|info| limit.eq_ignore_ascii_case(info.name.as_bytes()));
        let get = |values: &[i64]| found.and_then(|index| values.get(index).copied());
        let info = found.and_then(|index| LIMIT_INFO.get(index));
        let value = match lower.as_slice() {
            b"" | b"current" => get(&self.limits),
            b"*" | b"reset" | b"init" => get(&self.cmdline_limits),
            b"default" => info.map(|info| info.default),
            b"unlimited" | b"maximum" | b"max" => info.map(|info| info.max),
            _ => {
                let msg = bfmt!("invalid second argument `", which, "' to ", name, "()");
                self.nonfatal(msg)?;
                return Ok(0);
            }
        };
        if limit.is_empty() || limit.eq_ignore_ascii_case(b"unlimited") {
            return Ok(LIMIT_MAX_VAL);
        }
        Ok(value.unwrap_or(0))
    }

    /// Calls a macro for every group of arguments. The first argument is the name of the macro,
    /// maybe with fixed arguments and with the size of a group.
    fn magic_map(&mut self, name: &[u8], params: &mut [List]) -> Result<List, Halt> {
        let first = params.first().copied().flatten();
        let Some((mstart, mname)) = self.get_id_noskip(first, b"%map")? else {
            return Ok(None);
        };
        let mut fixed_args = None;
        let mut fixed = 0usize;
        let mut group = 1usize;
        let mut list = self.tk.skip_tok_white(Some(mstart));
        if self.tk.is(list, TOKEN_COLON) {
            fixed_args = self.tk.next(list);
            let end;
            (fixed, end) = self.count_smacro_args(fixed_args)?;
            // Without arguments the list goes on from where it is.
            list = self.tk.skip_tok_white(end.or(list));
            if let Some(colon) = list {
                if self.tk.is(colon, TOKEN_COLON) {
                    let count = self.tk.cut(colon);
                    let count = self.expand_smacro_noreset(count)?;
                    let count = self.tk.zap_white(count);
                    let mut tv = TokenVal::invalid();
                    let (value, _) = self.pp_evaluate(count, usize::MAX, &mut tv)?;
                    self.tk.free_list(count);
                    let value = value.filter(|_| tv.t_type == TOKEN_EOS);
                    let problem = match &value {
                        None => "invalid expression in",
                        Some(value) if !is_simple(value) => "non-constant expression in",
                        Some(value) => match usize::try_from(reloc_value(value) as i32) {
                            Ok(value) if value > 0 => {
                                group = value;
                                ""
                            }
                            _ => "invalid",
                        },
                    };
                    if !problem.is_empty() {
                        #[rustfmt::skip]
                    let msg = bfmt!(
                        problem, " parameter count for `", mname, "' in function ", name,
                    );
                        self.nonfatal(msg)?;
                        return Ok(None);
                    }
                }
            }
        }

        let args = params.get_mut(1..).unwrap_or_default();
        if args.len().checked_rem(group) != Some(0) {
            #[rustfmt::skip]
            let msg = bfmt!(
                name, " expected a multiple of ", group, " expansion parameters, got ",
                args.len(), "\n",
            );
            self.nonfatal(msg)?;
        }

        let mut total = fixed.saturating_add(group);
        let context = self.get_ctx(&mname)?;
        let found = match &context {
            Some((context, tail)) => self.smacro_defined(Some(*context), tail, total, true, false),
            None => self.smacro_defined(None, &mname, total, true, false),
        };
        let smac = found.and_then(|number| self.pp.smac.get(number));
        let usable =
            |smac: &&SMacro| !smac.params.is_empty() && (smac.in_progress == 0 || smac.recursive);
        let Some((number, smac)) = found.zip(smac.filter(usable)) else {
            #[rustfmt::skip]
            let msg = bfmt!(
                "macro `", mname, "' taking ", total, " parameter",
                if total == 1 { "" } else { "s" }, " not found in function ", name,
            );
            self.nonfatal(msg)?;
            return Ok(None);
        };
        if args.len() < group {
            return Ok(None);
        }
        let specs = Rc::clone(&smac.params);
        let mut fixed_params = Vec::new();
        if fixed != 0 {
            (fixed_params, _) = self.parse_smacro_args(fixed_args, fixed, &specs);
            if specs.len() < fixed {
                // Only a macro that joins the rest of its arguments has fewer of them.
                fixed_params.truncate(specs.len());
                fixed = fixed_params.len();
                total = fixed.saturating_add(group);
            }
        }
        let greedy = specs
            .last()
            .is_some_and(|param| param.flags & SPARM_GREEDY != 0);
        let join = greedy && total > specs.len();

        let mut result: List = None;
        for (index, chunk) in args.chunks_exact_mut(group).enumerate() {
            self.check_tokens()?;
            if index != 0 {
                result = Some(self.tk.new_char(result, b','));
            }
            let mut call: Vec<List> = Vec::with_capacity(total);
            for param in fixed_params.iter().take(fixed) {
                call.push(self.tk.dup_list(*param));
            }
            call.extend(chunk.iter_mut().map(Option::take));
            if join {
                let rest = call.split_off(specs.len());
                if let Some(last) = call.last_mut() {
                    let head = self.tk.anchor(*last);
                    let mut tail = self.tk.last(Some(head)).unwrap_or(head);
                    for param in rest {
                        let comma = self.tk.new_char(None, b',');
                        self.tk.set_next(tail, Some(comma));
                        tail = self.tk.append(param, comma);
                    }
                    *last = self.tk.unanchor(head);
                }
            }
            let list = self.expand_smacro_with_params(number, mstart, &mut call)?;
            if let Some(token) = list {
                let reversed = self.tk.reverse(list);
                self.tk.set_next(token, result);
                result = reversed;
            }
            for param in call {
                self.tk.free_list(param);
            }
        }
        for param in fixed_params {
            self.tk.free_list(param);
        }
        Ok(result)
    }

    /// Reads the name of a macro. Returns its token and its text.
    pub(super) fn get_id_noskip(
        &mut self,
        list: List,
        directive: &[u8],
    ) -> Result<Option<(TokId, Vec<u8>)>, Halt> {
        let list = self.tk.skip_white(list);
        let list = self.expand_id(list)?;
        match list {
            Some(token) if self.tk.macro_id(list) => {
                Ok(Some((token, self.tk.text(token).to_vec())))
            }
            _ => {
                self.nonfatal(bfmt!("`", directive, "' expects a macro identifier"))?;
                Ok(None)
            }
        }
    }

    // Directives and functions that work with files.

    /// The path where a file was found, or the name as it was written. Frees the list.
    pub(super) fn pp_do_pathsearch(&mut self, list: List, name: &[u8]) -> Result<List, Halt> {
        let Some((file, original)) = self.tlist_filename(list, name)? else {
            return Ok(None);
        };
        let found = self.inc_fopen(&file, false, INC_PROBE)?;
        Ok(self.path_or(found.path.as_deref(), original))
    }

    /// The full path of a file, or the name as it was written. Frees the list.
    fn pp_realpath(&mut self, list: List, name: &[u8]) -> Result<List, Halt> {
        let Some((file, original)) = self.tlist_filename(list, name)? else {
            return Ok(None);
        };
        let found = self.inc_fopen(&file, false, INC_PROBE | INC_EXACT)?;
        let path = found.entry.and_then(|entry| self.canonical_path(entry));
        Ok(self.path_or(path.as_deref(), original))
    }

    /// A path in quotes, or this token.
    fn path_or(&mut self, path: Option<&[u8]>, original: TokId) -> List {
        let Some(path) = path else {
            return Some(original);
        };
        self.tk.free_token(original);
        self.quoted(path)
    }

    /// Adds a file to the list of dependencies. The result is the name as it was written. Frees
    /// the list.
    pub(super) fn pp_do_depend(&mut self, list: List, name: &[u8]) -> Result<List, Halt> {
        let Some((file, original)) = self.tlist_filename(list, name)? else {
            return Ok(None);
        };
        self.add_dependency(&file);
        Ok(Some(original))
    }
}

/// Reads pairs of hexadecimal digits. Anything else ends a byte.
fn hex_to_bytes(digits: &[u8], out: &mut Vec<u8>) {
    let mut half: Option<u8> = None;
    for &byte in digits {
        let digit = hex_value(byte);
        half = match (half, digit) {
            (Some(high), Some(low)) => {
                out.push(high << 4 | low);
                None
            }
            (Some(high), None) => {
                out.push(high);
                None
            }
            (None, digit) => digit,
        };
    }
    out.extend(half);
}

/// A part of a string. The first character has the number 1, a negative count is counted from
/// the end.
pub(super) fn substr(text: &[u8], start: i64, count: i64) -> &[u8] {
    let len = i64::try_from(text.len()).unwrap_or(i64::MAX);
    let start = start.wrapping_sub(1).max(0);
    let mut count = count;
    if count < 0 {
        count = len.wrapping_add(count).wrapping_add(1).wrapping_sub(start);
    }
    if start.wrapping_add(count) > len {
        count = len.wrapping_sub(start);
    }
    if count < 0 || start >= len {
        return &[];
    }
    let range = usize::try_from(start)
        .ok()
        .zip(usize::try_from(start.wrapping_add(count)).ok());
    range
        .and_then(|(start, end)| text.get(start..end))
        .unwrap_or_default()
}

impl Core<'_> {
    /// The names of the limits for `__?NASM_LIMITS?__`.
    pub(super) fn limit_names(&mut self) -> List {
        let mut list = None;
        for info in LIMIT_INFO.iter().rev() {
            if list.is_some() {
                list = Some(self.tk.new_char(list, b','));
            }
            list = Some(self.make_tok_qstr(list, info.name.as_bytes()));
        }
        list
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parts_of_strings() {
        assert_eq!(substr(b"abcdef", 2, 3), b"bcd");
        assert_eq!(substr(b"abcdef", 0, 2), b"ab");
        assert_eq!(substr(b"abcdef", 3, -1), b"cdef");
        assert_eq!(substr(b"abcdef", 3, -2), b"cde");
        assert_eq!(substr(b"abcdef", 7, 1), b"");
        assert_eq!(substr(b"", 1, 1), b"");
        assert_eq!(substr(b"abc", i64::MIN, i64::MAX), b"");
    }

    #[test]
    fn hexadecimal_strings() {
        let bytes = |digits: &[u8]| {
            let mut out = Vec::new();
            hex_to_bytes(digits, &mut out);
            out
        };
        assert_eq!(bytes(b"0a 1 fF2"), [0x0a, 1, 0xff, 2]);
        assert_eq!(bytes(b""), []);
    }

    #[test]
    fn listing_options() {
        assert_eq!(list_options(1), b"");
        assert_eq!(list_options(0b1101), b"ab");
    }
}
