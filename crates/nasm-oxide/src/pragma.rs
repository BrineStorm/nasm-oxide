//! The directive `%pragma`.

use crate::bytes::{bfmt, from, is_space, skip_spaces, upto};
use crate::directiv::directive_find;
use crate::error::{ERR_PASS2, Halt};
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_PRAGMA_BAD, WARN_PRAGMA_EMPTY, WARN_PRAGMA_UNKNOWN};
use crate::output::{Backend, DirResult, Pragma};
use crate::session::Core;

/// Splits off a word.
fn word(text: &[u8]) -> (&[u8], &[u8]) {
    let text = skip_spaces(text);
    let end = text.iter().position(|byte| is_space(*byte));
    let end = end.unwrap_or(text.len());
    (upto(text, end), from(text, end))
}

impl Core<'_> {
    pub(crate) fn process_pragma(&mut self, be: &mut dyn Backend, text: &[u8]) -> Result<(), Halt> {
        let (facility, rest) = word(text);
        if facility.is_empty() {
            let msg = "empty %pragma directive, ignored";
            return self.warn(ERR_PASS2 | WARN_PRAGMA_EMPTY, msg);
        }
        let (opname, rest) = word(rest);
        let tail = skip_spaces(rest);
        let end = tail.iter().rposition(|byte| !is_space(*byte));
        let pragma = Pragma {
            facility: facility.to_vec(),
            opname: opname.to_vec(),
            opcode: if opname.is_empty() {
                Directive::D_none
            } else {
                directive_find(opname)
            },
            tail: upto(tail, end.map_or(0, |end| end.saturating_add(1))).to_vec(),
        };
        let name = facility.to_ascii_lowercase();
        let result = match name.as_slice() {
            b"asm" | b"file" | b"input" | b"preproc" => DirResult::Unknown,
            b"limit" => {
                if self.set_limit(&pragma.opname, &pragma.tail)? {
                    DirResult::Ok
                } else {
                    DirResult::Error
                }
            }
            b"list" => {
                if pragma.opcode == Directive::D_OPTIONS {
                    self.list.update_options(&pragma.tail, false);
                    DirResult::Ok
                } else {
                    DirResult::Unknown
                }
            }
            b"ignore" => DirResult::Ok,
            _ => match self.output_pragma(be, &pragma)? {
                Some(result) => result,
                None if self.debug.trace && (name == b"debug" || name == b"dbgdbg") => {
                    let own = (name == b"dbgdbg").then_some("dbgdbg");
                    self.trace_pragma(own, &pragma);
                    DirResult::Ok
                }
                // The other debug formats have no pragmas.
                None if name == b"debug"
                    || name == self.debug.format.as_bytes()
                    || name == b"elf"
                        && self.cmd.ofmt.shortname == "elfx32"
                        && self.debug.format == "stabs" =>
                {
                    DirResult::Unknown
                }
                // Pragmas of other formats and of later releases are silently ignored.
                None => return Ok(()),
            },
        };
        match result {
            DirResult::Ok | DirResult::Error => Ok(()),
            DirResult::Unknown if pragma.opcode == Directive::D_none => {
                let msg = bfmt!("empty %pragma ", pragma.facility);
                self.warn(ERR_PASS2 | WARN_PRAGMA_BAD, msg)
            }
            DirResult::Unknown => {
                let msg = bfmt!("unknown %pragma ", pragma.facility, " ", pragma.opname);
                self.warn(ERR_PASS2 | WARN_PRAGMA_UNKNOWN, msg)
            }
            DirResult::BadParam => {
                let msg = bfmt!(
                    "bad argument to %pragma ",
                    pragma.facility,
                    " ",
                    pragma.opname
                );
                // The message appears twice for the output format.
                if name == b"output" {
                    self.nonfatal(&msg)?;
                }
                self.nonfatal(msg)
            }
        }
    }

    /// Nothing means that the pragma is for something else.
    fn output_pragma(
        &mut self,
        be: &mut dyn Backend,
        pragma: &Pragma,
    ) -> Result<Option<DirResult>, Halt> {
        let format = self.cmd.ofmt.shortname;
        let generic = pragma.facility.eq_ignore_ascii_case(b"output");
        let name = if generic {
            format.as_bytes()
        } else {
            &pragma.facility
        };
        let mut matched = generic || name.eq_ignore_ascii_case(format.as_bytes());
        for own in be.pragma_names() {
            if name.eq_ignore_ascii_case(own.as_bytes()) {
                matched = true;
                let result = be.pragma(self, Some(own), pragma)?;
                if result != DirResult::Unknown {
                    return Ok(Some(result));
                }
            }
        }
        if !matched {
            return Ok(None);
        }
        let result = be.pragma(self, None, pragma)?;
        if result != DirResult::Unknown {
            return Ok(Some(result));
        }
        // Pragmas that all formats have.
        Ok(Some(match pragma.opcode {
            Directive::D_PREFIX
            | Directive::D_GPREFIX
            | Directive::D_SUFFIX
            | Directive::D_GSUFFIX
            | Directive::D_POSTFIX
            | Directive::D_GPOSTFIX
            | Directive::D_LPREFIX
            | Directive::D_LSUFFIX
            | Directive::D_LPOSTFIX => {
                self.labels.set_mangle(pragma.opcode, &pragma.tail);
                DirResult::Ok
            }
            _ => DirResult::Unknown,
        }))
    }
}
