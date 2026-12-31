//! Multi-line macros and repeated blocks.

use super::smacro::MMAC_MASKS;
use super::state::same_name;
use super::tok::{List, TokId};
use super::tokenize::c_str;
use crate::bytes::{at, bfmt, from, skip_spaces, strtoul, upto};
use crate::error::Halt;
use crate::generated::warnings::*;
use crate::limits::{LIMIT_MACRO_LEVELS, LIMIT_MMACROS, LIMIT_PARAMS};
use crate::listing::ListType;
use crate::session::Core;
use crate::srcfile::SrcLocation;
use crate::token::*;

/// The macro does not go into the listing.
pub(super) const NL_LIST: u8 = 1;
/// The macro does not change the place for messages.
pub(super) const NL_LINE: u8 = 2;

/// A macro takes any number of parameters up to here.
const PARAMS_MAX: usize = i32::MAX as usize;

/// A line of a macro or a sign that a macro ends.
#[derive(Default)]
pub(super) struct Line {
    pub(super) finishes: Option<usize>,
    pub(super) first: List,
    pub(super) place: SrcLocation,
    /// The line comes after `%exitmacro` or `%exitrep`.
    pub(super) suppressed: bool,
}

/// The macros that are being expanded.
#[derive(Clone, Copy, Default)]
pub(super) struct Mstk {
    /// The innermost macro or repeated block.
    pub(super) mstk: Option<usize>,
    /// The innermost macro that has a name.
    pub(super) mmac: Option<usize>,
}

/// A multi-line macro, or a repeated block, which has no name.
#[derive(Default)]
pub(super) struct MMacro {
    pub(super) name: Option<Vec<u8>>,
    pub(super) nparam_min: usize,
    pub(super) nparam_max: usize,
    pub(super) casesense: bool,
    /// The last parameter takes the rest of the line.
    pub(super) plus: bool,
    pub(super) nolist: u8,
    /// The macro uses `%00`.
    pub(super) capture_label: bool,
    /// For a repeated block, the number of repetitions that are left.
    pub(super) in_progress: i64,
    pub(super) dlist: List,
    /// Default parameters from number 1. They lead into `dlist`.
    pub(super) defaults: Vec<List>,
    pub(super) ndefs: usize,
    pub(super) expansion: Vec<Line>,
    pub(super) mstk: Mstk,
    pub(super) place: SrcLocation,

    // The current call.
    /// Parameters from number 1. Number 0 is the label.
    pub(super) params: Vec<List>,
    pub(super) paramlen: Vec<usize>,
    /// The line that the parameters lead into.
    pub(super) iline: List,
    pub(super) iname: Vec<u8>,
    pub(super) nparam: usize,
    pub(super) rotate: usize,
    pub(super) unique: u64,
    /// The numbers of the macro and of the call in the trace.
    pub(super) trace_def: Option<usize>,
    pub(super) trace_call: Option<usize>,
}

impl MMacro {
    fn takes(&self, nparam: usize) -> bool {
        self.nparam_min <= nparam && (self.plus || nparam <= self.nparam_max)
    }

    /// Whether some number of parameters fits both macros.
    pub(super) fn overlaps(&self, other: &MMacro) -> bool {
        (self.nparam_min <= other.nparam_max || other.plus)
            && (other.nparam_min <= self.nparam_max || self.plus)
    }

    fn named(&self, name: &[u8]) -> bool {
        let own = self.name.as_deref().unwrap_or_default();
        same_name(own, name, self.casesense)
    }

    /// The number of a parameter after `%rotate`.
    fn rotated(&self, number: usize) -> usize {
        match number.checked_sub(1) {
            Some(n) if n < self.nparam => {
                let n = n.wrapping_add(self.rotate).checked_rem(self.nparam);
                n.unwrap_or(0).wrapping_add(1)
            }
            _ => number,
        }
    }

    fn param(&self, number: usize) -> (List, usize) {
        let first = self.params.get(number).copied().flatten();
        (first, self.paramlen.get(number).copied().unwrap_or(0))
    }
}

/// What is left of the limits on multi-line macros.
#[derive(Default)]
pub(super) struct MacroDeadman {
    total: i64,
    pub(super) levels: i64,
    triggered: bool,
}

/// The parameters that a line gives to a macro.
#[derive(Default)]
struct Params {
    count: usize,
    /// The first tokens from number 1.
    first: Vec<List>,
    /// The token before the comma that ends the line. The rest after it is empty.
    comma: Option<TokId>,
}

#[rustfmt::skip]
static CONDITION_CODES: [(&str, &str); 34] = [
    ("a", "na"), ("ae", "nae"), ("b", "nb"), ("be", "nbe"), ("c", "nc"), ("cxz", ""),
    ("e", "ne"), ("ecxz", ""), ("g", "ng"), ("ge", "nge"), ("l", "nl"), ("le", "nle"),
    ("na", "a"), ("nae", "ae"), ("nb", "b"), ("nbe", "be"), ("nc", "c"), ("ne", "e"),
    ("ng", "g"), ("nge", "ge"), ("nl", "l"), ("nle", "le"), ("no", "o"), ("np", "p"),
    ("ns", "s"), ("nz", "z"), ("o", "no"), ("p", "np"), ("pe", "po"), ("po", "pe"),
    ("rcxz", ""), ("s", "ns"), ("z", "nz"), ("", ""),
];

/// Reads a number like `%d` of the C library. Returns it with the rest of the text.
fn scan_number(text: &[u8]) -> Option<(i64, &[u8])> {
    let text = skip_spaces(text);
    let sign = usize::from(matches!(at(text, 0), b'-' | b'+'));
    let digits = from(text, sign);
    let count = digits.iter().take_while(|c| c.is_ascii_digit()).count();
    if count == 0 {
        return None;
    }
    let mut value = 0i64;
    for &digit in upto(digits, count) {
        let digit = i64::from(digit.wrapping_sub(b'0'));
        value = value.saturating_mul(10).saturating_add(digit);
    }
    if at(text, 0) == b'-' {
        value = value.wrapping_neg();
    }
    // The library cuts off the upper half.
    Some((i64::from(value as i32), from(digits, count)))
}

/// Reads `%d:%d` like the C library.
fn parse_range(text: &[u8]) -> Option<(i64, i64)> {
    let (first, rest) = scan_number(text)?;
    let (last, _) = scan_number(rest.strip_prefix(b":")?)?;
    Some((first, last))
}

impl Core<'_> {
    pub(super) fn mmacro(&self, number: impl Into<Option<usize>>) -> Option<&MMacro> {
        self.pp.mmac.get(number.into()?)
    }

    pub(super) fn mmacro_mut(&mut self, number: impl Into<Option<usize>>) -> Option<&mut MMacro> {
        self.pp.mmac.get_mut(number.into()?)
    }

    pub(super) fn add_mmacro(&mut self, macro_: MMacro) -> usize {
        if let Some(number) = self.pp.mmac_free.pop() {
            if let Some(place) = self.pp.mmac.get_mut(number) {
                *place = macro_;
                return number;
            }
        }
        self.pp.mmac.push(macro_);
        self.pp.mmac.len().wrapping_sub(1)
    }

    /// Frees a repeated block. Nothing else refers to it at its end.
    pub(super) fn free_rep(&mut self, number: usize) {
        if let Some(rep) = self.pp.mmac.get_mut(number) {
            let rep = std::mem::take(rep);
            let lines = rep.expansion.len();
            self.pp.lines = self.pp.lines.saturating_sub(lines);
            for line in rep.expansion {
                self.tk.free_list(line.first);
            }
            self.pp.mmac_free.push(number);
        }
    }

    /// Puts copies of the lines of a macro in front of the lines to read.
    pub(super) fn push_body(&mut self, number: usize) {
        let (Some(body), Some(istk)) = (self.pp.mmac.get(number), self.pp.istk.last_mut()) else {
            return;
        };
        self.pp.lines = self.pp.lines.saturating_add(body.expansion.len());
        self.meter.step(body.expansion.len());
        for line in body.expansion.iter().rev() {
            istk.expansion.push(Line {
                first: self.tk.dup_list(line.first),
                place: line.place,
                ..Line::default()
            });
        }
    }

    /// Forgets the parameters of a call that ended.
    pub(super) fn clear_mmacro(&mut self, number: usize) {
        if let Some(mmac) = self.pp.mmac.get_mut(number) {
            let label = mmac.params.first().copied().flatten();
            mmac.params = Vec::new();
            mmac.paramlen = Vec::new();
            mmac.in_progress = 0;
            let line = mmac.iline.take();
            self.tk.free_list(label);
            self.tk.free_list(line);
        }
    }

    pub(super) fn read_param_count(&mut self, text: &[u8]) -> Result<usize, Halt> {
        let value = self.readnum(text)?.unwrap_or(-1);
        if value < 0 {
            self.nonfatal(bfmt!("unable to parse parameter count `", text, "'"))?;
            return Ok(0);
        }
        let limit = self.limit(LIMIT_PARAMS);
        if value > limit {
            #[rustfmt::skip]
            let msg = bfmt!("parameter count `", text, "' is too large (max ", limit, ")");
            self.nonfatal(msg)?;
            return Ok(0);
        }
        Ok(usize::try_from(value).unwrap_or(usize::MAX))
    }

    /// Reads the number of parameters after a name, like `1`, `1-2`, `1-*` or `1+`. Returns the
    /// last token.
    pub(super) fn read_param_range(
        &mut self,
        list: List,
        def: &mut MMacro,
        directive: &[u8],
    ) -> Result<List, Halt> {
        let place = list;
        if self.tk.is(place, TOKEN_NUM) {
            let text = self.tk.text(place).to_vec();
            def.nparam_min = self.read_param_count(&text)?;
            def.nparam_max = def.nparam_min;
        } else {
            self.nonfatal(bfmt!("`", directive, "' expects a parameter count"))?;
        }
        self.read_param_end(place, def, directive)
    }

    /// Reads what follows the first number, like `-2`, `-*` or `+`. Returns the last token.
    pub(super) fn read_param_end(
        &mut self,
        list: List,
        def: &mut MMacro,
        directive: &[u8],
    ) -> Result<List, Halt> {
        let mut place = list;
        if self.tk.is(self.tk.next(place), i32::from(b'-')) {
            place = self.tk.next(self.tk.next(place));
            if self.tk.is(place, i32::from(b'*')) {
                def.nparam_max = PARAMS_MAX;
            } else if !self.tk.is(place, TOKEN_NUM) {
                #[rustfmt::skip]
                let msg = bfmt!("`", directive, "' expects a parameter count after `-'");
                self.nonfatal(msg)?;
            } else {
                let text = self.tk.text(place).to_vec();
                def.nparam_max = self.read_param_count(&text)?;
                if def.nparam_min > def.nparam_max {
                    self.nonfatal("minimum parameter count exceeds maximum")?;
                    def.nparam_max = def.nparam_min;
                }
            }
        }
        let next = self.tk.next(place);
        if self.tk.is(next, i32::from(b'+')) {
            place = next;
            def.plus = true;
        }
        Ok(place)
    }

    /// Reads the name, the numbers of parameters and the defaults of a macro. Frees the list
    /// and returns nothing after an error.
    pub(super) fn parse_mmacro_spec(
        &mut self,
        list: List,
        casesense: bool,
        directive: &[u8],
    ) -> Result<Option<MMacro>, Halt> {
        let list = self.tk.zap_white(list);
        let list = self.expand_id(list)?;
        let Some(name) = list.filter(|name| self.tk.is(*name, TOKEN_ID)) else {
            self.nonfatal(bfmt!("`", directive, "' expects a macro name"))?;
            self.tk.free_list(list);
            return Ok(None);
        };
        let mut def = MMacro {
            name: Some(self.tk.text(name).to_vec()),
            casesense,
            ..MMacro::default()
        };
        let rest = self.tk.free_token(name);
        let rest = self.expand_smacro(rest)?;
        let list = self.tk.zap_white(rest);
        let mut place = self.read_param_range(list, &mut def, directive)?;
        let next = self.tk.next(place);
        if self.tk.is(next, TOKEN_ID) && self.tk.text(next).eq_ignore_ascii_case(b".nolist") {
            place = next;
            if !self.list.option(b'f') {
                def.nolist = NL_LIST | NL_LINE;
            }
        }
        def.dlist = place.and_then(|place| self.tk.cut(place));
        self.tk.free_list(list);
        if def.dlist.is_some() {
            let params = self.count_mmac_params(def.dlist)?;
            def.defaults = params.first;
            def.ndefs = params.count;
            if let Some(comma) = params.comma.filter(|_| !self.pp.sane_empty_expansion) {
                let tail = self.tk.cut(comma);
                self.tk.free_list(tail);
                def.ndefs = def.ndefs.saturating_sub(1);
                #[rustfmt::skip]
                let msg = bfmt!(
                    "dropping trailing empty default parameter in definition of multi-line macro `",
                    def.name.as_deref().unwrap_or_default(), "'",
                );
                self.warn(WARN_PP_MACRO_PARAMS_LEGACY, msg)?;
            }
            if def.ndefs > def.nparam_max.saturating_sub(def.nparam_min) && !def.plus {
                let name = def.name.as_deref().unwrap_or_default();
                let msg = bfmt!("too many default macro parameters in macro `", name, "'");
                self.warn(WARN_PP_MACRO_DEFAULTS, msg)?;
            }
        }
        Ok(Some(def))
    }

    /// Finds the parameters in the rest of a line.
    fn count_mmac_params(&mut self, list: List) -> Result<Params, Halt> {
        let mut params = Params {
            count: 0,
            first: vec![None],
            comma: None,
        };
        let mut place = self.tk.skip_white(list);
        if place.is_none() {
            return Ok(params);
        }
        loop {
            params.count = params.count.wrapping_add(1);
            params.first.push(place);
            if self.tk.is(place, i32::from(b'{')) {
                let mut braces = 1u32;
                params.comma = None;
                while braces != 0 {
                    place = self.tk.next(place);
                    match self.tk.kind(place) {
                        _ if place.is_none() => break,
                        kind if kind == i32::from(b'{') => braces = braces.wrapping_add(1),
                        kind if kind == i32::from(b'}') => braces = braces.wrapping_sub(1),
                        _ => {}
                    }
                }
                if place.is_some() {
                    place = self.tk.skip_tok_white(place);
                    if self.tk.isnt(place, i32::from(b',')) {
                        self.nonfatal("braces do not enclose all of macro parameter")?;
                    }
                } else {
                    self.nonfatal("expecting closing brace in macro parameter")?;
                }
            }
            // For an empty parameter this is the comma itself.
            let mut before = place;
            while self.tk.isnt(place, i32::from(b',')) {
                if !self.tk.white(place) {
                    params.comma = None;
                }
                before = place;
                place = self.tk.next(place);
            }
            if place.is_none() {
                return Ok(params);
            }
            params.comma = before;
            place = self.tk.skip_tok_white(place);
        }
    }

    /// The macros with a name in any case, the newest one last.
    fn mmacro_chain(&self, name: &[u8]) -> &[usize] {
        self.pp.mmacros.get(name)
    }

    /// Finds a macro for a number of parameters. The search starts at a place in the chain and
    /// goes to older macros. Returns an error value if the macro may not be used now.
    #[allow(clippy::type_complexity)]
    fn find_mmacro(
        &self,
        name: &[u8],
        start: usize,
        params: &mut Params,
        nparam: usize,
    ) -> Option<Result<(usize, usize), ()>> {
        let chain = self.mmacro_chain(name);
        let found = chain.get(..=start)?.iter().rev().find_map(|&number| {
            let mmac = self.mmacro(number)?;
            (mmac.named(name) && mmac.takes(nparam)).then_some((number, mmac))
        });
        let (number, mmac) = found?;
        if mmac.in_progress > 0 {
            return Some(Err(()));
        }
        let mut nparam = nparam;
        let with_defaults = mmac.nparam_min.saturating_add(mmac.ndefs);
        if !mmac.defaults.is_empty() && nparam < with_defaults {
            params.first.truncate(nparam.wrapping_add(1));
            while nparam < with_defaults {
                nparam = nparam.wrapping_add(1);
                let default = nparam.wrapping_sub(mmac.nparam_min);
                let default = mmac.defaults.get(default).copied().flatten();
                params.first.push(default);
            }
        }
        if mmac.plus && nparam > mmac.nparam_max {
            nparam = mmac.nparam_max;
        }
        params.first.truncate(nparam.wrapping_add(1));
        Some(Ok((number, nparam)))
    }

    /// Decides whether a line calls a macro. Returns the macro and the parameters.
    fn is_mmacro(&mut self, token: List) -> Result<Option<(usize, Params)>, Halt> {
        if !self.tk.macro_id(token) {
            return Ok(None);
        }
        let name = self.tk.text(token);
        self.meter.step(self.mmacro_chain(name).len());
        let start = self.mmacro_chain(name).iter().rposition(|&number| {
            self.mmacro(number)
                .is_some_and(|mmac| mmac.in_progress != 1 && mmac.named(name))
        });
        let Some(start) = start else {
            return Ok(None);
        };
        let name = name.to_vec();
        let args = self.tk.next(token);
        let mut params = self.count_mmac_params(args)?;
        let raw = params.count;
        let mut found = match self.find_mmacro(&name, start, &mut params, raw) {
            Some(Err(())) => return Ok(None),
            Some(Ok((number, nparam))) => {
                params.count = nparam;
                Some(number)
            }
            None => None,
        };
        let nparam = params.count;

        // Sources for older versions count on these rules.
        if !self.pp.sane_empty_expansion {
            if let Some(number) = found {
                if let Some(comma) = params.comma {
                    if let Some(mmac) = self.pp.mmac.get(number) {
                        let tail = self.tk.cut(comma);
                        self.tk.free_list(tail);
                        if raw > mmac.nparam_min
                            && raw <= mmac.nparam_min.saturating_add(mmac.ndefs)
                        {
                            let default = raw.wrapping_sub(mmac.nparam_min);
                            let default = mmac.defaults.get(default).copied().flatten();
                            if let Some(param) = params.first.get_mut(raw) {
                                *param = default;
                            }
                        } else if !(raw > mmac.nparam_max && mmac.plus) {
                            params.count = raw.wrapping_sub(1);
                            params.first.truncate(raw);
                        }
                    }
                }
            } else if raw == 0 && args.is_some() {
                // One empty parameter, but `%0` is zero.
                params.first.push(None);
                match self.find_mmacro(&name, start, &mut params, 1) {
                    Some(Err(())) => return Ok(None),
                    Some(Ok((number, _))) => found = Some(number),
                    None => {}
                }
            } else if raw > 1 {
                if let Some(comma) = params.comma {
                    let count = raw.wrapping_sub(1);
                    match self.find_mmacro(&name, start, &mut params, count) {
                        Some(Err(())) => return Ok(None),
                        Some(Ok((number, nparam))) => {
                            let tail = self.tk.cut(comma);
                            self.tk.free_list(tail);
                            params.count = nparam;
                            found = Some(number);
                        }
                        None => {}
                    }
                }
            }
            if let Some(mmac) = self.mmacro(found) {
                let name = mmac.name.as_deref().unwrap_or_default();
                if !mmac.takes(raw) {
                    #[rustfmt::skip]
                    let msg = bfmt!(
                        "improperly calling multi-line macro `", name, "' with ", raw, " parameters",
                    );
                    self.warn(WARN_PP_MACRO_PARAMS_LEGACY, msg)?;
                } else if params.comma.is_some() {
                    #[rustfmt::skip]
                    let msg = bfmt!(
                        "dropping trailing empty parameter in call to multi-line macro `", name, "'",
                    );
                    self.warn(WARN_PP_MACRO_PARAMS_LEGACY, msg)?;
                }
            }
        }
        if let Some(number) = found {
            return Ok(Some((number, params)));
        }
        let plural = if nparam == 1 { "" } else { "s" };
        #[rustfmt::skip]
        let msg = bfmt!(
            "multi-line macro `", name, "' exists, but not taking ", nparam, " parameter", plural,
        );
        self.warn(WARN_PP_MACRO_PARAMS_MULTI, msg)?;
        Ok(None)
    }

    /// Removes the blanks and the braces around a parameter. Returns its first token and the
    /// number of tokens.
    fn trim_param(&self, first: List, comma: bool) -> (List, usize) {
        let mut place = self.tk.skip_white(first);
        let braced = self.tk.is(place, i32::from(b'{'));
        let mut braces = 0i32;
        if braced {
            place = self.tk.next(place);
            braces = 1;
        }
        let comma = comma && !braced;
        let first = place;
        let mut len = 0usize;
        let mut white = 0usize;
        while let Some(token) = place {
            place = self.tk.next(token);
            match self.tk.kind(token) {
                TOKEN_WHITESPACE => {
                    white = white.wrapping_add(1);
                    continue;
                }
                kind if kind == i32::from(b',') && comma && braces == 0 => break,
                kind if kind == i32::from(b'{') => braces = braces.wrapping_add(1),
                kind if kind == i32::from(b'}') => {
                    braces = braces.wrapping_sub(1);
                    if braced && braces == 0 {
                        len = len.wrapping_add(white);
                        break;
                    }
                }
                _ => {}
            }
            len = len.wrapping_add(white).wrapping_add(1);
            white = 0;
        }
        (first, len)
    }

    /// Expands the macro that a line calls. Returns whether it did, and the line is used up
    /// then.
    pub(super) fn expand_mmacro(&mut self, line: List) -> Result<bool, Halt> {
        let start = self.tk.skip_white(line);
        let Some(first) = start.filter(|_| self.tk.macro_id(start)) else {
            return Ok(false);
        };
        let mut label = None;
        let mut has_colon = false;
        let mut call = first;
        let (number, mut params) = match self.is_mmacro(start)? {
            Some(found) => found,
            None => {
                // The word may be a label before a call.
                let mut last = first;
                let mut next = self.tk.next(last);
                let mut skip = |tk: &super::tok::Tokens, next: &mut List| {
                    if let Some(token) = *next {
                        last = token;
                        *next = tk.next(token);
                    }
                };
                if self.tk.white(next) {
                    skip(&self.tk, &mut next);
                }
                if self.tk.is(next, i32::from(b':')) {
                    has_colon = true;
                    skip(&self.tk, &mut next);
                    if self.tk.white(next) {
                        skip(&self.tk, &mut next);
                    }
                }
                let (Some(found), Some(token)) = (self.is_mmacro(next)?, next) else {
                    return Ok(false);
                };
                self.tk.set_next(last, None);
                label = Some(first);
                call = token;
                found
            }
        };

        let total = self.limit(LIMIT_MMACROS);
        let levels = self.limit(LIMIT_MACRO_LEVELS);
        let deadman = &mut self.pp.mmacro_deadman;
        if deadman.total >= total || deadman.levels >= levels {
            if !std::mem::replace(&mut deadman.triggered, true) {
                self.nonfatal("interminable multiline macro recursion")?;
            }
            return Ok(false);
        }
        deadman.total = deadman.total.wrapping_add(1);
        deadman.levels = deadman.levels.wrapping_add(1);

        let plus = self.mmacro(number).is_some_and(|mmac| mmac.plus);
        params.first.resize(params.count.wrapping_add(1), None);
        let mut paramlen = vec![0; params.first.len()];
        for (i, (first, len)) in params.first.iter_mut().zip(&mut paramlen).enumerate() {
            if i == 0 {
                continue;
            }
            if first.is_none() {
                break;
            }
            (*first, *len) = self.trim_param(*first, !plus || i < params.count);
        }

        self.meter.step(params.count);

        let unique = self.pp.unique;
        self.pp.unique = unique.wrapping_add(1);
        let Some(istk) = self.pp.istk.last_mut() else {
            return Ok(false);
        };
        let place = istk.place;
        istk.expansion.push(Line {
            finishes: Some(number),
            place,
            ..Line::default()
        });
        let mstk = istk.mstk;
        istk.mstk = Mstk {
            mstk: Some(number),
            mmac: Some(number),
        };
        // The parameters lead into the line, so it lives as long as the call. A line without a
        // label starts before the call when it has blanks there.
        let iline = if label.is_some() { Some(call) } else { line };
        let mut nolist = 0;
        let mut capture_label = false;
        if let Some(mmac) = self.pp.mmac.get_mut(number) {
            mmac.in_progress = mmac.in_progress.wrapping_add(1);
            mmac.iline = iline;
            mmac.iname = self.tk.text(call).to_vec();
            mmac.nparam = params.count;
            mmac.rotate = 0;
            mmac.unique = unique;
            mmac.mstk = mstk;
            mmac.params = params.first;
            mmac.paramlen = paramlen;
            nolist = mmac.nolist;
            capture_label = mmac.capture_label;
        }
        self.push_body(number);
        if let Some(label) = label {
            if capture_label {
                let copy = self.tk.dup_token(None, label);
                self.tk.free_list(line);
                if let Some(mmac) = self.pp.mmac.get_mut(number) {
                    if let Some(param) = mmac.params.first_mut() {
                        *param = Some(copy);
                    }
                    if let Some(len) = mmac.paramlen.first_mut() {
                        *len = 1;
                    }
                }
            } else {
                if !has_colon {
                    if let Some(last) = self.tk.last(Some(label)) {
                        let colon = self.tk.new_char(None, b':');
                        self.tk.set_next(last, Some(colon));
                    }
                }
                if let Some(istk) = self.pp.istk.last_mut() {
                    istk.expansion.push(Line {
                        first: line,
                        place,
                        ..Line::default()
                    });
                    self.pp.lines = self.pp.lines.saturating_add(1);
                }
            }
        }

        let Some(istk) = self.pp.istk.last_mut() else {
            return Ok(true);
        };
        istk.nolist = istk.nolist.wrapping_add(u64::from(nolist & NL_LIST != 0));
        istk.noline = istk.noline.wrapping_add(u64::from(nolist & NL_LINE != 0));
        let (list, line) = (istk.nolist == 0, istk.noline == 0);
        if list {
            if self.list.option(b'm') {
                self.list_mmacro_call(number);
            }
            self.list.uplevel(ListType::Macro, 0);
            if self.pp.trace {
                self.trace_mmacro_call(number)?;
            }
        }
        if line {
            self.src.macro_push(number, place);
        }
        Ok(true)
    }

    fn trace_mmacro_call(&mut self, number: usize) -> Result<(), Halt> {
        let Some(mmac) = self.pp.mmac.get(number) else {
            return Ok(());
        };
        if mmac.trace_call.is_some() {
            let msg = "assertion !m->dbg.inv failed in debug_macro_start at asm/preproc.c:7107";
            return Err(self.panic(msg));
        }
        let def = match mmac.trace_def {
            Some(def) => def,
            None => {
                let name = mmac.name.clone().unwrap_or_default();
                let place = mmac.place;
                self.trace_macro_def(&name, place)
            }
        };
        let call = self.trace_macro_start(def);
        if let Some(mmac) = self.pp.mmac.get_mut(number) {
            mmac.trace_def = Some(def);
            mmac.trace_call = Some(call);
        }
        Ok(())
    }

    /// Writes a call to the listing.
    fn list_mmacro_call(&mut self, number: usize) {
        let Some(mmac) = self.pp.mmac.get(number) else {
            return;
        };
        let mut text = bfmt!(" ;;; [macro] ", mmac.iname, " ");
        for number in 1..=mmac.nparam {
            text.push(b'{');
            let (mut token, len) = mmac.param(number);
            for _ in 0..len {
                text.extend_from_slice(self.tk.text(token));
                token = self.tk.next(token);
            }
            text.extend_from_slice(b"},");
        }
        text.pop();
        // The listing takes the text up to a zero byte.
        self.list.line(ListType::Macro, -1, c_str(&text));
    }

    /// Skips the lines up to the end of the innermost macro, or of the innermost repeated block.
    pub(super) fn do_exit_macro(
        &mut self,
        directive: &[u8],
        named: bool,
    ) -> Result<Option<usize>, Halt> {
        let pp = &mut self.pp;
        if let Some(istk) = pp.istk.last_mut() {
            let end = istk.expansion.iter().rposition(|line| {
                let mmac = line.finishes.and_then(|number| pp.mmac.get(number));
                mmac.is_some_and(|mmac| mmac.name.is_some() == named)
            });
            if let Some(end) = end {
                for line in istk.expansion.iter_mut().skip(end.wrapping_add(1)) {
                    line.suppressed = true;
                }
                return Ok(istk.expansion.get(end).and_then(|line| line.finishes));
            }
        }
        #[rustfmt::skip]
        let msg = bfmt!("`", directive, "' not within `%", from(directive, 5), "' block");
        self.nonfatal(msg)?;
        Ok(None)
    }

    // Parameters.

    /// Replaces `%{x:y}`. Appends the parameters after a token and returns the last one.
    fn expand_mmac_params_range(
        &mut self,
        number: usize,
        text: &[u8],
        tail: TokId,
    ) -> Result<TokId, Halt> {
        let Some((first, last)) = parse_range(text) else {
            let msg =
                "assertion parsed == 2 failed in expand_mmac_params_range at asm/preproc.c:5731";
            return Err(self.panic(msg));
        };
        let Some(mmac) = self.pp.mmac.get(number) else {
            return Ok(tail);
        };
        let nparam = i64::try_from(mmac.nparam).unwrap_or(0);
        let position = |value: i64| {
            let value = if value < 0 {
                value.wrapping_add(nparam).wrapping_add(1)
            } else {
                value
            };
            let value = usize::try_from(value).ok()?;
            (value >= 1 && value <= mmac.nparam).then_some(value)
        };
        let Some((mut first, last)) = position(first).zip(position(last)) else {
            self.nonfatal(bfmt!("`%{", text, "}': macro parameters out of range"))?;
            return Ok(tail);
        };
        let mut tail = tail;
        loop {
            self.check_tokens()?;
            let Some(mmac) = self.pp.mmac.get(number) else {
                return Ok(tail);
            };
            let (param, len) = mmac.param(mmac.rotated(first));
            tail = self.tk.dup_listn(param, len, tail);
            if first == last {
                return Ok(tail);
            }
            let comma = self.tk.new_char(None, b',');
            self.tk.set_next(tail, Some(comma));
            tail = comma;
            first = if first < last {
                first.wrapping_add(1)
            } else {
                first.wrapping_sub(1)
            };
        }
    }

    /// The number of the condition code that is the only token of a parameter.
    fn find_cc(&self, param: List) -> Option<(&'static str, &'static str)> {
        let token = self.tk.skip_white(param);
        if !self.tk.is(token, TOKEN_ID)
            || self.tk.isnt(self.tk.skip_tok_white(token), i32::from(b','))
        {
            return None;
        }
        let text = self.tk.text(token);
        let mut codes = CONDITION_CODES.iter();
        codes
            .find(|(code, _)| text.eq_ignore_ascii_case(code.as_bytes()))
            .copied()
    }

    /// Replaces everything that depends on the macro being expanded, and `%[...]`.
    pub(super) fn expand_mmac_params(&mut self, list: List) -> Result<List, Halt> {
        let number = self.pp.istk.last().and_then(|istk| istk.mstk.mmac);
        let head = self.tk.anchor(None);
        let mut tail = head;
        let mut changed = false;
        let mut next = list;
        while let Some(token) = next {
            next = self.tk.cut(token);
            self.check_tokens()?;
            let kind = self.tk.kind(token);
            // The new token, or nothing if the token goes away.
            let new: Option<(i32, Vec<u8>)> = match (kind, number) {
                (TOKEN_LOCAL_SYMBOL | TOKEN_MMACRO_PARAM, None) => {
                    let msg = bfmt!("`", self.tk.text(token), "': not in a macro call");
                    self.nonfatal(msg)?;
                    None
                }
                (TOKEN_LOCAL_SYMBOL, Some(number)) => {
                    let unique = self.mmacro(number).map_or(0, |mmac| mmac.unique);
                    let name = self.tk.text_from(token, 2);
                    Some((TOKEN_ID, bfmt!("..@", unique, ".", name)))
                }
                (TOKEN_MMACRO_PARAM, Some(number)) => {
                    let text = self.tk.text(token).to_vec();
                    let (new, end) = self.expand_param(number, &text, tail)?;
                    tail = end;
                    new
                }
                (TOKEN_PREPROC_Q, Some(number)) => {
                    let name = self.mmacro(number).map(|mmac| mmac.iname.clone());
                    Some((TOKEN_ID, name.unwrap_or_default()))
                }
                (TOKEN_PREPROC_QQ, Some(number)) => {
                    let name = self.mmacro(number).and_then(|mmac| mmac.name.clone());
                    Some((TOKEN_ID, name.unwrap_or_default()))
                }
                (TOKEN_INDIRECT, _) => {
                    let list = self.expand_indirect(token)?;
                    tail = self.tk.append(list, tail);
                    None
                }
                _ => {
                    self.tk.set_next(tail, Some(token));
                    tail = token;
                    continue;
                }
            };
            changed = true;
            match new {
                Some((kind, text)) => {
                    self.tk.set_kind(token, kind);
                    self.tk.set_text(token, &text);
                    self.tk.set_next(tail, Some(token));
                    tail = token;
                }
                None => {
                    self.tk.free_token(token);
                }
            }
        }
        if changed {
            self.paste_tokens(head, &MMAC_MASKS, false)?;
        }
        Ok(self.tk.unanchor(head))
    }

    /// Expands the text inside `%[...]`.
    fn expand_indirect(&mut self, token: TokId) -> Result<List, Halt> {
        // The brackets nest, and every level needs a part of the stack.
        const DEPTH_MAX: u32 = 10_000;
        let text = self.tk.text(token).to_vec();
        if self.pp.indirect_depth >= DEPTH_MAX {
            return Err(self.fatal("too many nested `%[' constructs"));
        }
        self.pp.indirect_depth = self.pp.indirect_depth.wrapping_add(1);
        let list = self.tokenize(&text)?;
        let list = self.expand_mmac_params(list)?;
        self.pp.indirect_depth = self.pp.indirect_depth.wrapping_sub(1);
        self.expand_smacro(list)
    }

    /// Replaces a reference to a parameter. Copies of a parameter go after the token `tail`. The
    /// result is the new contents of the token and the last token of the list.
    #[allow(clippy::type_complexity)]
    fn expand_param(
        &mut self,
        number: usize,
        text: &[u8],
        tail: TokId,
    ) -> Result<(Option<(i32, Vec<u8>)>, TokId), Halt> {
        if text.contains(&b':') {
            let tail = self.expand_mmac_params_range(number, from(text, 1), tail)?;
            return Ok((None, tail));
        }
        let Some(mmac) = self.pp.mmac.get(number) else {
            return Ok((None, tail));
        };
        if text == b"%0" {
            return Ok((Some((TOKEN_NUM, bfmt!(mmac.nparam))), tail));
        }
        let sign = matches!(at(text, 1), b'-' | b'+');
        let digits = from(text, if sign { 2 } else { 1 });
        let (n, end) = strtoul(digits);
        if end != digits.len() || (at(text, 1) == b'0' && text != b"%00") {
            self.nonfatal(bfmt!("invalid macro parameter: `", text, "'"))?;
            return Ok((None, tail));
        }
        let n = usize::try_from(n).ok().filter(|&n| n <= mmac.nparam);
        if !sign {
            let (param, len) = n.map_or((None, 0), |n| mmac.param(mmac.rotated(n)));
            return Ok((None, self.tk.dup_listn(param, len, tail)));
        }
        let n = n.filter(|&n| n != 0);
        let param = n.and_then(|n| mmac.param(mmac.rotated(n)).0);
        let Some((code, inverse)) = self.find_cc(param) else {
            #[rustfmt::skip]
            let msg = bfmt!("macro parameter `", text, "' is not a condition code");
            self.nonfatal(msg)?;
            return Ok((None, tail));
        };
        let name = if at(text, 1) != b'-' {
            code.as_bytes()
        } else if inverse.is_empty() {
            self.nonfatal(bfmt!("condition code `", code, "' is not invertible"))?;
            // The token keeps its length and has no text.
            return Ok((Some((TOKEN_ID, vec![0; text.len()])), tail));
        } else {
            inverse.as_bytes()
        };
        Ok((Some((TOKEN_ID, name.to_vec())), tail))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ranges() {
        assert_eq!(parse_range(b"1:3"), Some((1, 3)));
        assert_eq!(parse_range(b"-1:-3"), Some((-1, -3)));
        assert_eq!(parse_range(b" 1: +3x"), Some((1, 3)));
        assert_eq!(parse_range(b"4294967297:2"), Some((1, 2)));
        assert_eq!(parse_range(b"1:"), None);
        assert_eq!(parse_range(b"1 :3"), None);
    }

    #[test]
    fn inverse_codes() {
        for (code, inverse) in CONDITION_CODES {
            let found = CONDITION_CODES.iter().find(|(name, _)| *name == inverse);
            assert!(inverse.is_empty() || found.is_some_and(|(_, back)| *back == code));
        }
    }
}
