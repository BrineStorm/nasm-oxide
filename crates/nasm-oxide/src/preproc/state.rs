//! Tables of macros and the contexts.

use super::stdmac::Magic;
use super::tok::{List, Tokens};
use crate::bytes::{at, bfmt, from};
use crate::error::Halt;
use crate::session::Core;
use std::collections::HashMap;
use std::rc::Rc;

/// The parameter is evaluated as a number.
pub(super) const SPARM_EVAL: u32 = 1;
/// The parameter becomes a quoted string.
pub(super) const SPARM_STR: u32 = 2;
/// Blanks and braces stay in the parameter.
pub(super) const SPARM_NOSTRIP: u32 = 4;
/// The parameter takes the rest of the arguments with their commas.
pub(super) const SPARM_GREEDY: u32 = 8;
/// The parameter stands for any number of arguments.
pub(super) const SPARM_VARADIC: u32 = 16;
pub(super) const SPARM_OPTIONAL: u32 = 32;
/// With `SPARM_STR`, a string that has quotes stays as it is.
pub(super) const SPARM_CONDQUOTE: u32 = 64;
pub(super) const SPARM_UNSIGNED: u32 = 128;

#[derive(Clone, Default)]
pub(super) struct SmacParam {
    pub(super) name: Vec<u8>,
    pub(super) flags: u32,
    /// The letter of the notation of numbers, or zero.
    pub(super) radix: u8,
    /// What an empty argument stands for.
    pub(super) def: List,
}

/// A single-line macro.
#[derive(Clone, Default)]
pub(super) struct SMacro {
    pub(super) name: Rc<[u8]>,
    /// In the reverse order.
    pub(super) expansion: List,
    pub(super) magic: Magic,
    pub(super) params: Rc<[SmacParam]>,
    pub(super) nparam_min: usize,
    pub(super) in_progress: u32,
    pub(super) recursive: bool,
    pub(super) varadic: bool,
    pub(super) casesense: bool,
    pub(super) alias: bool,
}

impl SMacro {
    /// The memory for the name, which a table has as well, and for the parameters.
    fn extra(&self) -> u64 {
        let params = self.params.iter();
        let params = params.map(|param| param.name.len().saturating_add(size_of::<SmacParam>()));
        let params = params.fold(0, usize::saturating_add);
        self.name.len().saturating_mul(2).saturating_add(params) as u64
    }
}

/// What a definition has besides the name and the expansion.
#[derive(Clone, Default)]
pub(super) struct Template {
    pub(super) params: Vec<SmacParam>,
    pub(super) magic: Magic,
    pub(super) recursive: bool,
    pub(super) alias: bool,
}

/// Macros by name in any case. The newest macro of a name is the last one.
#[derive(Default)]
pub(super) struct Table {
    chains: HashMap<Box<[u8]>, Vec<usize>>,
    /// The bytes of the names, which stay when their macros are gone.
    bytes: u64,
}

/// Calls a function with the name in lower case. Short names need no allocation.
fn with_lower<T>(name: &[u8], call: impl FnOnce(&[u8]) -> T) -> T {
    let mut buffer = [0; 48];
    match buffer.get_mut(..name.len()) {
        Some(lower) => {
            lower.copy_from_slice(name);
            lower.make_ascii_lowercase();
            call(lower)
        }
        None => call(&name.to_ascii_lowercase()),
    }
}

impl Table {
    pub(super) fn get(&self, name: &[u8]) -> &[usize] {
        with_lower(name, |name| {
            self.chains.get(name).map_or(&[][..], Vec::as_slice)
        })
    }

    pub(super) fn get_mut(&mut self, name: &[u8]) -> Option<&mut Vec<usize>> {
        with_lower(name, |name| self.chains.get_mut(name))
    }

    /// Returns the memory of the name if it is new.
    pub(super) fn add(&mut self, name: &[u8], number: usize) -> u64 {
        with_lower(name, |name| match self.chains.get_mut(name) {
            Some(chain) => {
                chain.push(number);
                0
            }
            None => {
                self.chains.insert(name.into(), vec![number]);
                let bytes = (name.len() as u64).saturating_add(64);
                self.bytes = self.bytes.saturating_add(bytes);
                bytes
            }
        })
    }

    pub(super) fn memory(&self) -> u64 {
        self.bytes
    }

    pub(super) fn chains(&mut self) -> impl Iterator<Item = &mut Vec<usize>> {
        self.chains.values_mut()
    }

    /// If the table contains the macro with this number.
    pub(super) fn contains(&self, number: usize) -> bool {
        self.chains.values().any(|chain| chain.contains(&number))
    }

    pub(super) fn is_empty(&self) -> bool {
        self.chains.is_empty()
    }

    pub(super) fn clear(&mut self) {
        self.chains.clear();
        self.bytes = 0;
    }
}

/// Single-line macros. A context has a table of its own.
#[derive(Default)]
pub(super) struct SMacros {
    all: Vec<SMacro>,
    free: Vec<usize>,
    /// The bytes of the names and of the parameters.
    extra: u64,
}

impl SMacros {
    pub(super) fn get(&self, number: usize) -> Option<&SMacro> {
        self.all.get(number)
    }

    pub(super) fn get_mut(&mut self, number: usize) -> Option<&mut SMacro> {
        self.all.get_mut(number)
    }

    pub(super) fn memory(&self) -> u64 {
        // A macro has an entry in a table too.
        let macros = self
            .all
            .len()
            .saturating_mul(size_of::<SMacro>().saturating_add(100));
        self.extra.saturating_add(macros as u64)
    }

    /// Puts another macro in the place of an older one, which is the result.
    pub(super) fn replace(&mut self, number: usize, smac: SMacro) -> Option<SMacro> {
        let size = smac.extra();
        let old = std::mem::replace(self.all.get_mut(number)?, smac);
        self.extra = self.extra.saturating_sub(old.extra()).saturating_add(size);
        Some(old)
    }

    pub(super) fn add(&mut self, smac: SMacro) -> usize {
        self.extra = self.extra.saturating_add(smac.extra());
        if let Some(number) = self.free.pop() {
            if let Some(place) = self.all.get_mut(number) {
                *place = smac;
                return number;
            }
        }
        self.all.push(smac);
        self.all.len().wrapping_sub(1)
    }

    pub(super) fn remove(&mut self, tk: &mut Tokens, number: usize) {
        if let Some(smac) = self.all.get_mut(number) {
            tk.free_list(smac.expansion);
            self.extra = self.extra.saturating_sub(smac.extra());
            *smac = SMacro::default();
            self.free.push(number);
        }
    }

    pub(super) fn count(&self) -> usize {
        self.all.len()
    }

    pub(super) fn clear(&mut self) {
        self.all.clear();
        self.free.clear();
        self.extra = 0;
    }
}

/// An entry of the stack of `%push`.
#[derive(Default)]
pub(super) struct Context {
    pub(super) name: Option<Vec<u8>>,
    pub(super) localmac: Table,
    pub(super) number: u64,
}

/// Compares names, in any case unless `casesense` is set.
pub(super) fn same_name(a: &[u8], b: &[u8], casesense: bool) -> bool {
    if casesense {
        a == b
    } else {
        a.eq_ignore_ascii_case(b)
    }
}

impl Core<'_> {
    /// Finds the context of a name like `%$name`. Returns its place in the stack and the name
    /// without the prefix, or nothing for a global name and after an error.
    pub(super) fn get_ctx(&mut self, name: &[u8]) -> Result<Option<(usize, Vec<u8>)>, Halt> {
        if !name.starts_with(b"%$") {
            return Ok(None);
        }
        if self.pp.contexts.is_empty() {
            self.nonfatal(bfmt!("`", name, "': context stack is empty"))?;
            return Ok(None);
        }
        let mut tail = from(name, 2);
        let mut level = 0usize;
        while level < self.pp.contexts.len() && at(tail, 0) == b'$' {
            tail = from(tail, 1);
            level = level.wrapping_add(1);
        }
        let depth = self.pp.contexts.len().checked_sub(level.wrapping_add(1));
        let Some(depth) = depth else {
            #[rustfmt::skip]
            let msg = bfmt!(
                "`", tail, "': context stack is only ", level,
                " level", if level == 1 { "" } else { "s" }, " deep",
            );
            self.nonfatal(msg)?;
            return Ok(None);
        };
        Ok(Some((depth, tail.to_vec())))
    }

    /// The table for a context, or the global one.
    pub(super) fn smac_table(&mut self, context: Option<usize>) -> &mut Table {
        match context.and_then(|context| self.pp.contexts.get_mut(context)) {
            Some(context) => &mut context.localmac,
            None => &mut self.pp.smacros,
        }
    }

    /// The numbers of the macros with a name in any case, the newest one last.
    pub(super) fn smac_chain(&self, context: Option<usize>, name: &[u8]) -> &[usize] {
        match context.and_then(|context| self.pp.contexts.get(context)) {
            Some(context) => context.localmac.get(name),
            None => self.pp.smacros.get(name),
        }
    }
}
