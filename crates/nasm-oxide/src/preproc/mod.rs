//! The preprocessor. So far it only reads lines and removes comments.

use crate::bytes::{bfmt, from, is_space, upto};
use crate::directiv::is_blank;
use crate::error::{ERR_NOFILE, Halt};
use crate::host::strerror;
use crate::listing::ListType;
use crate::session::Core;
use crate::srcfile::SrcLocation;
use std::sync::Arc;

/// Text from the command line that comes before the source.
#[derive(Debug, PartialEq, Eq)]
pub(crate) enum Predef {
    Include(Vec<u8>),
    Define(Vec<u8>),
    Undefine(Vec<u8>),
    /// A directive and what follows it.
    Command(Option<&'static str>, Vec<u8>),
}

/// The file being read.
struct Include {
    text: Arc<[u8]>,
    offset: usize,
    place: SrcLocation,
    lineinc: i32,
    /// Lines that were joined to the last one.
    lineskip: i32,
}

#[derive(Default)]
pub(crate) struct Preproc {
    pub(crate) predef: Vec<Predef>,
    istk: Option<Include>,
}

impl Include {
    /// Reads up to the end of a line. A backslash before it joins the next line.
    fn line(&mut self) -> Option<Vec<u8>> {
        self.place.lineno = self
            .place
            .lineno
            .wrapping_add(self.lineskip)
            .wrapping_add(self.lineinc);
        self.lineskip = 0;
        let mut line = Vec::new();
        let mut joined = false;
        loop {
            let byte = self.text.get(self.offset).copied();
            self.offset = self.offset.saturating_add(1);
            let next = self.text.get(self.offset).copied();
            match byte {
                None if line.is_empty() => return None,
                None | Some(0 | 0x1a) => return Some(line),
                Some(end @ (b'\r' | b'\n')) => {
                    if end == b'\r' && next == Some(b'\n') {
                        self.offset = self.offset.saturating_add(1);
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

/// Puts directives without brackets into brackets. Macros could do this too, and this
/// function goes away with the port of the preprocessor.
fn directive_shim(line: Vec<u8>) -> Vec<u8> {
    let text = line.trim_ascii();
    let end = text.iter().position(|&c| is_space(c)).unwrap_or(text.len());
    let word = upto(text, end).to_ascii_lowercase();
    let tail = from(text, end).trim_ascii();
    let (name, value): (&[u8], &[u8]) = match word.as_slice() {
        b"use16" => (b"bits", b"16"),
        b"use32" => (b"bits", b"32"),
        b"use64" => (b"bits", b"64"),
        b"bits" | b"org" | b"section" | b"segment" | b"default" | b"cpu" | b"global"
        | b"extern" | b"common" | b"static" | b"required" | b"absolute" | b"float"
            if !tail.is_empty() && !tail.starts_with(b":") =>
        {
            (&word, tail)
        }
        _ => return line,
    };
    bfmt!("[", name, " ", value, "]")
}

impl Core<'_> {
    /// Opens the source for a pass.
    pub(crate) fn pp_reset(&mut self, file: &[u8]) -> Result<(), Halt> {
        let text = match self.host.read(file) {
            Ok(text) => text,
            // Linux opens a directory like a file and finds nothing in it.
            Err(error) if error.kind() == std::io::ErrorKind::IsADirectory => Arc::from([]),
            Err(error) => {
                let error = strerror(&error);
                let msg = bfmt!("unable to open input file `", file, "' ", error);
                return Err(self.fatalf(ERR_NOFILE, msg));
            }
        };
        self.src.set(0, file);
        self.pp.istk = Some(Include {
            text,
            offset: 0,
            place: self.src.place(),
            lineinc: 1,
            lineskip: 0,
        });
        if let Some(list) = &mut self.depend_list
            && !list.iter().any(|name| name == file)
        {
            list.push(file.to_vec());
        }
        if !self.pp.predef.is_empty() {
            return Err(self.not_ported("options that define macros"));
        }
        Ok(())
    }

    /// The next line after the preprocessor, or nothing at the end of the source.
    pub(crate) fn pp_getline(&mut self) -> Result<Option<Vec<u8>>, Halt> {
        let Some(include) = &mut self.pp.istk else {
            return Ok(None);
        };
        let line = include.line();
        let lineno = include.place.lineno;
        self.src.set_linnum(lineno);
        let Some(line) = line else {
            self.pp.istk = None;
            self.list.downlevel(ListType::Include);
            self.src.update(SrcLocation::default());
            return Ok(None);
        };
        self.list.line(ListType::Read, lineno, &line);
        let line = if self.cmd.trivial {
            line
        } else if is_blank(&line) {
            Vec::new()
        } else if line.contains(&b'%') || line.windows(3).any(|part| part == b"__?") {
            return Err(self.not_ported("the preprocessor"));
        } else {
            directive_shim(line)
        };
        if self.list.option(b'e') && !line.is_empty() {
            let text = bfmt!(" ;;; ", line);
            self.list.line(ListType::Macro, -1, &text);
        }
        Ok(Some(line))
    }

    pub(crate) fn pp_cleanup_pass(&mut self) {
        self.pp.istk = None;
    }

    /// Whether the preprocessor hides a message. Nothing does that without macros.
    pub(crate) fn pp_suppress_error(&self, _severity: u32) -> bool {
        false
    }

    /// Shows the macros that led to a message.
    pub(crate) fn pp_error_list_macros(&mut self, _severity: u32) -> Result<(), Halt> {
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn lines() {
        let mut include = Include {
            text: Arc::from(&b"a\r\nb\\\n c\rd\x1ae\\x\n\nf"[..]),
            offset: 0,
            place: SrcLocation::default(),
            lineinc: 1,
            lineskip: 0,
        };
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
