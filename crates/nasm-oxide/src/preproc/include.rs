//! Files that sources include, and the packages of standard macros.

use super::mmacro::{Line, Mstk};
use super::tok::{List, TokId};
use crate::bytes::{at, bfmt, from, upto};
use crate::error::Halt;
use crate::generated::stdmac::{STDMAC, Stdmac};
use crate::generated::warnings::WARN_PP_TRAILING;
use crate::host::strerror;
use crate::listing::ListType;
use crate::path::catfile;
use crate::session::Core;
use crate::srcfile::SrcLocation;
use std::collections::HashMap;
use std::io;
use std::sync::Arc;

// How to look for a file.

pub(super) const INC_OPTIONAL: u32 = 0;
/// A missing file is an error.
pub(super) const INC_NEEDED: u32 = 1;
/// The file is read once in a pass.
pub(super) const INC_REQUIRED: u32 = 2;
/// The file is only looked for.
pub(super) const INC_PROBE: u32 = 4;
/// Without the include path.
pub(super) const INC_EXACT: u32 = 8;

/// How deep files can include each other.
const INCLUDE_DEPTH: usize = 1000;

/// What the preprocessor does with the lines of a condition.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum CondState {
    /// Reads them. Later branches are skipped.
    IfTrue,
    /// Skips them. A later branch may be read.
    IfFalse,
    ElseTrue,
    ElseFalse,
    /// Skips them, because an earlier branch was read.
    Done,
    /// Skips every branch.
    Never,
    /// Skips every branch, because the expression has an error.
    Failed,
}

impl CondState {
    pub(super) fn emitting(self) -> bool {
        matches!(self, CondState::IfTrue | CondState::ElseTrue)
    }
}

/// Where the lines come from.
pub(super) enum Source {
    File {
        text: Arc<[u8]>,
        offset: usize,
    },
    /// The packages of [`Packages`].
    Stdmac,
}

/// A file that is being read.
pub(super) struct Include {
    pub(super) source: Source,
    /// The conditions that are open, the innermost one last.
    pub(super) conds: Vec<CondState>,
    /// Lines of macros that come before the rest of the file, the next one last.
    pub(super) expansion: Vec<Line>,
    /// Lines do not go into the listing while this is not zero.
    pub(super) nolist: u64,
    /// Lines do not change the place for messages while this is not zero.
    pub(super) noline: u64,
    pub(super) mstk: Mstk,
    pub(super) place: SrcLocation,
    pub(super) lineinc: i32,
    /// Lines that were joined to the last one.
    pub(super) lineskip: i32,
}

impl Include {
    pub(super) fn new(source: Source, place: SrcLocation) -> Include {
        Include {
            source,
            conds: Vec::new(),
            expansion: Vec::new(),
            nolist: 0,
            noline: 0,
            mstk: Mstk::default(),
            place,
            lineinc: 0,
            lineskip: 0,
        }
    }

    /// The memory of the text and of the entry.
    pub(super) fn memory(&self) -> u64 {
        match &self.source {
            Source::File { text, .. } => (text.len() as u64).saturating_add(512),
            Source::Stdmac => 512,
        }
    }

    /// Reads up to the end of a line. A backslash before it joins the next line.
    pub(super) fn line(&mut self) -> Option<Vec<u8>> {
        let Source::File { text, offset } = &mut self.source else {
            return None;
        };
        self.place.lineno = self
            .place
            .lineno
            .wrapping_add(self.lineskip)
            .wrapping_add(self.lineinc);
        self.lineskip = 0;
        let mut line = Vec::new();
        let mut joined = false;
        loop {
            let byte = text.get(*offset).copied();
            *offset = offset.saturating_add(1);
            let next = text.get(*offset).copied();
            match byte {
                None if line.is_empty() => return None,
                None | Some(0 | 0x1a) => return Some(line),
                Some(end @ (b'\r' | b'\n')) => {
                    if end == b'\r' && next == Some(b'\n') {
                        *offset = offset.saturating_add(1);
                    }
                    if !joined {
                        return Some(line);
                    }
                    joined = false;
                }
                Some(b'\\') if matches!(next, Some(b'\r' | b'\n')) => {
                    joined = true;
                    self.lineskip = self.lineskip.wrapping_add(self.lineinc);
                }
                Some(byte) => line.push(byte),
            }
        }
    }
}

/// The packages that wait to be read.
#[derive(Default)]
pub(super) struct Packages {
    waiting: Vec<&'static Stdmac>,
    /// What is left of the current one.
    text: &'static [u8],
}

impl Packages {
    pub(super) fn add(&mut self, package: &'static Stdmac) {
        if !self
            .waiting
            .iter()
            .any(|other| std::ptr::eq(*other, package))
        {
            self.waiting.push(package);
        }
    }

    pub(super) fn clear(&mut self) {
        *self = Packages::default();
    }

    pub(super) fn line(&mut self) -> Option<&'static [u8]> {
        if self.text.is_empty() {
            if self.waiting.is_empty() {
                return None;
            }
            let next = self.waiting.remove(0);
            self.text = STDMAC.get(next.start..next.end).unwrap_or_default();
        }
        let mut len = 0usize;
        let mut shift = 0u32;
        let mut pos = 0usize;
        loop {
            let byte = at(self.text, pos);
            pos = pos.wrapping_add(1);
            len |= usize::from(byte & 127).checked_shl(shift).unwrap_or(0);
            shift = shift.wrapping_add(7);
            if byte & 128 == 0 {
                break;
            }
        }
        let rest = from(self.text, pos);
        self.text = from(rest, len);
        Some(upto(rest, len))
    }
}

/// What is known about a file name.
#[derive(Clone)]
pub(super) struct FileEntry {
    path: Option<Vec<u8>>,
    /// The entry of the canonical path.
    full: usize,
    /// The pass that read the file last.
    include_pass: i64,
    exact: bool,
    canonical: Option<Vec<u8>>,
}

/// The files that were looked for. They stay known in all passes.
#[derive(Default)]
pub(super) struct Files {
    names: HashMap<Vec<u8>, usize>,
    all: Vec<FileEntry>,
}

/// The answer to a search for a file.
pub(super) struct Found {
    /// The contents, if the file was opened.
    pub(super) text: Option<Arc<[u8]>>,
    pub(super) path: Option<Vec<u8>>,
    /// The number of the entry, if there is a path.
    pub(super) entry: Option<usize>,
}

/// The contents of a file, which a probe does not read.
type Text = Option<Arc<[u8]>>;

impl Core<'_> {
    /// Reads a file. Linux opens a directory like a file and finds nothing in it.
    pub(super) fn read_source(&mut self, name: &[u8]) -> Result<io::Result<Arc<[u8]>>, Halt> {
        Ok(match self.read_file(name)? {
            Err(error) if error.kind() == io::ErrorKind::IsADirectory => Ok(Arc::from([])),
            result => result,
        })
    }

    fn try_source(&mut self, name: &[u8], probe: bool) -> Result<Option<Text>, Halt> {
        if probe {
            return Ok(self.host.exists(name).then_some(None));
        }
        Ok(self.read_source(name)?.ok().map(Some))
    }

    /// The contents of a file that the output format needs. A directory has none.
    pub(crate) fn pp_input(&mut self, file: &[u8]) -> Result<Option<Arc<[u8]>>, Halt> {
        let Found { text, path, .. } = self.inc_fopen(file, false, 0)?;
        if text.as_ref().is_some_and(|text| text.is_empty()) {
            if let Some(path) = path {
                if let Err(error) = self.host.size(&path) {
                    if error.kind() == io::ErrorKind::IsADirectory {
                        return Ok(None);
                    }
                }
            }
        }
        Ok(text)
    }

    /// Looks for a file, also in the include path. Returns the contents, the path and whether
    /// the name itself is the path.
    /// A probe does not read the file.
    fn inc_fopen_search(
        &mut self,
        file: &[u8],
        exact: bool,
        probe: bool,
    ) -> Result<Option<(Text, Vec<u8>, bool)>, Halt> {
        if let Some(text) = self.try_source(file, probe)? {
            return Ok(Some((text, file.to_vec(), true)));
        }
        if exact {
            return Ok(None);
        }
        let windows = self.host.windows_paths();
        let mut number = 0usize;
        while let Some(dir) = self.cmd.include_path.get(number) {
            let is_empty = dir.is_empty();
            let path = catfile(dir, file, windows);
            if let Some(text) = self.try_source(&path, probe)? {
                return Ok(Some((text, path, is_empty)));
            }
            number = number.wrapping_add(1);
        }
        Ok(None)
    }

    /// Opens a file or looks whether it exists.
    pub(super) fn inc_fopen(
        &mut self,
        file: &[u8],
        dependency: bool,
        mode: u32,
    ) -> Result<Found, Halt> {
        let pass = self.pass_count();
        let mut mode = mode;
        let probe = mode & INC_PROBE != 0;
        let too_deep = self.pp.istk.len() >= INCLUDE_DEPTH;
        let mut skip_open = probe;
        let mut text = None;
        let mut path = None;
        let mut entry = None;
        if let Some(&number) = self.pp.files.names.get(file) {
            if let Some(known) = self.pp.files.all.get(number) {
                entry = Some(number);
                path = known.path.clone();
                if (mode & INC_EXACT != 0) != known.exact {
                    if mode & INC_EXACT != 0 {
                        path = None;
                    } else if path.is_none() {
                        entry = None;
                    }
                }
            }
        }

        let number = match entry {
            Some(number) => number,
            None => {
                // A file that is new at the limit counts as missing from then on.
                let found = if too_deep && !probe {
                    None
                } else {
                    self.inc_fopen_search(file, mode & INC_EXACT != 0, probe)?
                };
                if let Some((contents, name, exact)) = found {
                    text = contents;
                    path = Some(name);
                    if exact {
                        mode |= INC_EXACT;
                    }
                }
                self.add_file(file, path.clone(), mode & INC_EXACT != 0)
            }
        };

        if dependency {
            self.add_dependency(path.as_deref().unwrap_or(file));
        }

        let full = self
            .pp
            .files
            .all
            .get(number)
            .map_or(number, |known| known.full);
        let mut error = strerror(&io::Error::from(io::ErrorKind::NotFound));
        if let Some(path) = &path {
            let seen = self.pp.files.all.get(full);
            let seen = seen.is_some_and(|full| full.include_pass >= pass);
            // Only `%require` skips a file that this pass has read.
            skip_open |= mode & INC_REQUIRED != 0 && seen;
            if !skip_open {
                if too_deep {
                    error = "Too many open files".into();
                } else if text.is_none() {
                    match self.read_source(path)? {
                        Ok(contents) => text = Some(contents),
                        Err(reason) => error = strerror(&reason),
                    }
                }
                if text.is_some() {
                    if let Some(full) = self.pp.files.all.get_mut(full) {
                        full.include_pass = pass;
                    }
                }
            }
        }
        if text.is_none() && !skip_open && mode & INC_NEEDED != 0 {
            let msg = bfmt!("unable to open include file `", file, "': ", error);
            self.nonfatal(msg)?;
        }
        Ok(Found {
            text,
            entry: path.is_some().then_some(number),
            path,
        })
    }

    /// Remembers the result of a search under the name and the canonical path.
    fn add_file(&mut self, file: &[u8], path: Option<Vec<u8>>, exact: bool) -> usize {
        let canonical = path.as_ref().map(|path| self.host.canonical(path));
        let length = canonical.as_ref().map_or(0, Vec::len);
        self.meter
            .keep(file.len().saturating_add(length.saturating_mul(4)));
        self.meter.keep(512);
        let files = &mut self.pp.files;
        let number = files.all.len();
        files.all.push(FileEntry {
            path,
            full: number,
            include_pass: 0,
            exact,
            canonical: canonical.clone(),
        });
        files.names.insert(file.to_vec(), number);
        if let Some(canonical) = canonical {
            if canonical != file {
                let full = match files.names.get(&canonical) {
                    Some(&full) => full,
                    None => {
                        let full = files.all.len();
                        files.all.push(FileEntry {
                            path: Some(canonical.clone()),
                            full,
                            include_pass: 0,
                            exact: true,
                            canonical: Some(canonical.clone()),
                        });
                        files.names.insert(canonical, full);
                        full
                    }
                };
                if let Some(entry) = files.all.get_mut(number) {
                    entry.full = full;
                }
            }
        }
        number
    }

    pub(super) fn canonical_path(&self, entry: usize) -> Option<Vec<u8>> {
        self.pp.files.all.get(entry)?.canonical.clone()
    }

    pub(super) fn add_dependency(&mut self, file: &[u8]) {
        if let Some(list) = &mut self.depend_list {
            if self.depend_seen.insert(file.to_vec()) {
                self.meter
                    .keep(file.len().saturating_mul(2).saturating_add(150));
                list.push(file.to_vec());
            }
        }
    }

    /// Expands a list that should be a file name. Returns the name and the token with its
    /// quotes, or nothing after an error. The list is freed except for that token.
    pub(super) fn tlist_filename(
        &mut self,
        list: List,
        name: &[u8],
    ) -> Result<Option<(Vec<u8>, TokId)>, Halt> {
        let list = self.expand_smacro_noreset(list)?;
        let list = self.tk.zap_white(list);
        let Some(token) = list.filter(|_| self.tk.string(list)) else {
            self.nonfatal(bfmt!("`", name, "' expects a file name"))?;
            self.tk.free_list(list);
            return Ok(None);
        };
        let rest = self.tk.cut(token);
        if self.tk.skip_white(rest).is_some() {
            let msg = bfmt!("trailing garbage after `", name, "' ignored");
            self.warn(WARN_PP_TRAILING, msg)?;
        }
        self.tk.free_list(rest);
        let copy = self.tk.dup_token(None, token);
        self.unquote_token_cstr(copy)?;
        let file = super::tokenize::c_str(self.tk.text(copy)).to_vec();
        self.tk.free_token(copy);
        Ok(Some((file, token)))
    }

    /// Starts to read packages as if they were an included file.
    pub(super) fn pp_start_stdmac(&mut self) {
        let hidden = u64::from(!self.list.option(b'b'));
        let place = self.pp.istk.last().map(|istk| istk.place);
        let mut include = Include::new(Source::Stdmac, place.unwrap_or_default());
        include.nolist = hidden;
        include.noline = hidden;
        if hidden == 0 {
            self.list.uplevel(ListType::Include, 0);
            self.src.update(SrcLocation::default());
        }
        if hidden == 0 {
            include.place = self.src.place();
            if self.pp.trace {
                self.trace_include(true, place.unwrap_or_default(), include.place);
            }
        }
        self.meter.add(include.memory());
        self.pp.istk.push(include);
    }

    /// Goes back to the file that included this one.
    pub(super) fn pop_include_stack(&mut self) -> Result<(), Halt> {
        let Some(include) = self.pp.istk.last() else {
            return Ok(());
        };
        if !include.conds.is_empty() {
            let what = match include.source {
                Source::File { .. } => "file",
                Source::Stdmac => "macro package",
            };
            return Err(self.fatal(bfmt!("expected `%endif' before end of ", what)));
        }
        let (nolist, noline, inner) = (include.nolist, include.noline, include.place);
        if let Some(include) = self.pp.istk.pop() {
            self.meter.release(include.memory());
            for line in include.expansion {
                self.pp.lines = self.pp.lines.saturating_sub(1);
                self.tk.free_list(line.first);
            }
        }
        if nolist == 0 {
            self.list.downlevel(ListType::Include);
        }
        if noline == 0 {
            let place = self.pp.istk.last().map(|istk| istk.place);
            let place = place.unwrap_or_default();
            if self.pp.trace {
                self.trace_include(false, place, inner);
            }
            self.src.update(place);
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn lines() {
        let source = Source::File {
            text: Arc::from(&b"a\r\nb\\\n c\rd\x1ae\\x\n\nf"[..]),
            offset: 0,
        };
        let mut include = Include::new(source, SrcLocation::default());
        include.lineinc = 1;
        let mut lines = Vec::new();
        while let Some(line) = include.line() {
            lines.push((include.place.lineno, String::from_utf8(line).unwrap()));
        }
        let lines: Vec<_> = lines.iter().map(|(n, line)| (*n, line.as_str())).collect();
        let expected = [
            (1, "a"),
            (2, "b c"),
            (4, "d"),
            (5, "e\\x"),
            (6, ""),
            (7, "f"),
        ];
        assert_eq!(lines, expected);
    }
}
