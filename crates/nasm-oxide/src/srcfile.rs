//! The place in the sources that is being read, with the macros that led to it.

use std::collections::HashMap;
use std::rc::Rc;

/// The name of a source file. Equal names have equal numbers.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub(crate) struct FileName(usize);

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct SrcLocation {
    pub(crate) filename: Option<FileName>,
    pub(crate) lineno: i32,
}

pub(crate) struct MacroLocation {
    place: SrcLocation,
    /// The number of the macro in the preprocessor.
    source: usize,
}

#[derive(Default)]
pub(crate) struct SrcFile {
    names: Vec<Rc<[u8]>>,
    numbers: HashMap<Rc<[u8]>, usize>,
    top: SrcLocation,
    /// The macros being expanded, the innermost one last.
    stack: Vec<MacroLocation>,
    /// How many levels down the stack the messages are.
    error: usize,
}

impl SrcFile {
    pub(crate) fn intern(&mut self, name: &[u8]) -> FileName {
        if let Some(&number) = self.numbers.get(name) {
            return FileName(number);
        }
        let number = self.names.len();
        let name: Rc<[u8]> = name.into();
        self.names.push(Rc::clone(&name));
        self.numbers.insert(name, number);
        FileName(number)
    }

    pub(crate) fn name(&self, name: FileName) -> &[u8] {
        self.names.get(name.0).map_or(b"", |name| name)
    }

    fn bottom(&mut self) -> &mut SrcLocation {
        match self.stack.last_mut() {
            Some(level) => &mut level.place,
            None => &mut self.top,
        }
    }

    pub(crate) fn set_linnum(&mut self, line: i32) {
        self.bottom().lineno = line;
    }

    pub(crate) fn set(&mut self, line: i32, name: &[u8]) {
        let filename = Some(self.intern(name));
        self.update(SrcLocation {
            filename,
            lineno: line,
        });
    }

    pub(crate) fn update(&mut self, place: SrcLocation) {
        *self.bottom() = place;
    }

    pub(crate) fn place(&self) -> SrcLocation {
        self.stack.last().map_or(self.top, |level| level.place)
    }

    /// The name of the file that is being read.
    pub(crate) fn name_bytes(&self) -> Option<Vec<u8>> {
        let name = self.place().filename?;
        Some(self.name(name).to_vec())
    }

    pub(crate) fn place_error(&self) -> SrcLocation {
        let level = self.error.checked_sub(1);
        level
            .and_then(|level| self.stack.get(level))
            .map_or(self.top, |level| level.place)
    }

    /// Goes one macro down for the next message and returns the number of that macro.
    pub(crate) fn error_down(&mut self) -> Option<usize> {
        let source = self.stack.get(self.error)?.source;
        self.error = self.error.saturating_add(1);
        Some(source)
    }

    pub(crate) fn error_reset(&mut self) {
        self.error = 0;
    }

    pub(crate) fn macro_push(&mut self, source: usize, place: SrcLocation) {
        self.stack.push(MacroLocation { place, source });
    }

    /// The number of the macro that is being read.
    pub(crate) fn macro_current(&self) -> Option<usize> {
        self.stack.last().map(|level| level.source)
    }

    /// How many calls of this macro are being read.
    pub(crate) fn macro_count(&self, source: usize) -> usize {
        self.stack
            .iter()
            .filter(|level| level.source == source)
            .count()
    }

    pub(crate) fn macro_pop(&mut self) {
        self.stack.pop();
    }
}
