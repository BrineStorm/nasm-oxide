//! Directives and the choice of the processor.

use crate::bytes::{at, bfmt, from, is_space, skip_spaces, upto};
use crate::ctype::{is_idchar, is_idstart, is_numchar, is_numstart};
use crate::error::Halt;
use crate::exprlib::{Expr, NO_SEG, is_really_simple, reloc_seg, reloc_value};
use crate::generated::directives::{DIRECTIVES, Directive};
use crate::generated::iflags::*;
use crate::generated::registers::{R_FS, R_GS};
use crate::generated::warnings::{NUM_WARNINGS, WARN_DIRECTIVE_GARBAGE_EOL};
use crate::labels::LabelType;
use crate::output::{Backend, DirResult};
use crate::quote::skip_string;
use crate::session::{Core, Pass};
use crate::stdscan::TokenVal;
use crate::token::*;
use crate::x86::tables::Iflags;

const CPU_NAMES: [(&str, u32); 37] = [
    ("default", IF_DEFAULT),
    ("8086", IF_8086),
    ("186", IF_186),
    ("286", IF_286),
    ("386", IF_386),
    ("486", IF_486),
    ("586", IF_PENT),
    ("pentium", IF_PENT),
    ("pentiummmx", IF_PENT),
    ("686", IF_P6),
    ("p6", IF_P6),
    ("ppro", IF_P6),
    ("pentiumpro", IF_P6),
    ("p2", IF_P6),
    ("pentiumii", IF_P6),
    ("p3", IF_KATMAI),
    ("katmai", IF_KATMAI),
    ("p4", IF_WILLAMETTE),
    ("willamette", IF_WILLAMETTE),
    ("prescott", IF_PRESCOTT),
    ("x64", IF_X86_64),
    ("x86-64", IF_X86_64),
    ("ia64", IF_IA64),
    ("ia-64", IF_IA64),
    ("itanium", IF_IA64),
    ("itanic", IF_IA64),
    ("merced", IF_IA64),
    ("nehalem", IF_NEHALEM),
    ("westmere", IF_WESTMERE),
    ("sandybridge", IF_SANDYBRIDGE),
    ("ivybridge", IF_FUTURE),
    ("any", IF_ANY),
    ("all", IF_ANY),
    ("latevex", IF_LATEVEX),
    ("apx", IF_APX),
    ("evex", IF_EVEX),
    ("vex", IF_VEX),
];

/// Everything that a processor of this level has.
pub(crate) fn cpu_level(level: u32) -> Iflags {
    let mut cpu = Iflags::default();
    for field in cpu
        .0
        .iter_mut()
        .skip(IF_FEATURE_FIELD)
        .take(IF_FEATURE_NFIELDS)
    {
        *field = u32::MAX;
    }
    if level >= IF_ANY {
        cpu.set(IF_LATEVEX, true);
    }
    cpu.set(level, true);
    cpu
}

impl Core<'_> {
    /// Applies the directive `CPU`.
    pub(crate) fn set_cpu(&mut self, value: &[u8]) -> Result<(), Halt> {
        let mut rest = value;
        let mut modifier = b'+';
        while !rest.is_empty() {
            let end = rest.iter().position(|byte| matches!(byte, b' ' | b','));
            let mut word = upto(rest, end.unwrap_or(rest.len()));
            rest = from(rest, word.len().wrapping_add(1));
            while let Some((&sign @ (b'+' | b'-' | b'*'), tail)) = word.split_first() {
                modifier = sign;
                word = tail;
                if word.is_empty() && modifier == b'*' {
                    self.cpu = self.cmd_cpu;
                }
            }
            if word.is_empty() {
                continue;
            }
            let mut invert = false;
            if word.len() >= 3 && upto(word, 2).eq_ignore_ascii_case(b"no") {
                invert = true;
                word = from(word, 2);
            }
            // Any beginning of a name is enough.
            let found = CPU_NAMES.iter().find(|(name, _)| {
                let start = name.as_bytes().get(..word.len());
                start.is_some_and(|start| start.eq_ignore_ascii_case(word))
            });
            let Some(&(_, level)) = found else {
                return self.nonfatal(bfmt!("unknown CPU type or flag '", word, "'"));
            };
            if (IF_8086..=IF_ANY).contains(&level) {
                self.cpu = cpu_level(level);
                continue;
            }
            match modifier {
                b'-' => invert = !invert,
                b'*' => invert ^= self.cmd_cpu.has(level),
                _ => {}
            }
            self.cpu.set(level, !invert);
        }
        Ok(())
    }

    /// The segment size in the directive `BITS`.
    pub(crate) fn get_bits(&mut self, value: &[u8]) -> Result<u8, Halt> {
        match crate::bytes::atoi(value) {
            16 => return Ok(16),
            32 if self.cpu.cpu_level_ok(IF_386) => return Ok(32),
            64 if self.cpu.cpu_level_ok(IF_X86_64) => return Ok(64),
            32 => {
                self.nonfatal("cannot specify 32-bit segment on processor below a 386")?;
            }
            64 => {
                self.nonfatal("cannot specify 64-bit segment on processor below an x86-64")?;
            }
            _ => {
                let msg = "' is not a valid segment size; must be 16, 32 or 64";
                self.nonfatal(bfmt!("`", value, msg))?;
            }
        }
        Ok(16)
    }
}

/// The longest name in the directive `DEBUG`.
const DEBUG_ID_MAX: usize = 127;

/// Finds a directive by its name in any case.
pub(crate) fn directive_find(name: &[u8]) -> Directive {
    let name = name.to_ascii_lowercase();
    let found = DIRECTIVES.binary_search_by(|(known, _)| known.as_bytes().cmp(&name));
    let entry = found.ok().and_then(|number| DIRECTIVES.get(number));
    entry.map_or(Directive::D_unknown, |(_, directive)| *directive)
}

/// The parts of a line with a directive.
struct Line<'a> {
    name: &'a [u8],
    value: &'a [u8],
    /// The text after the bracket, empty if there are spaces before the bracket.
    tail: &'a [u8],
    garbage: bool,
}

enum Parsed<'a> {
    /// The line has no directive.
    Other,
    Corrupt,
    Directive(Line<'a>),
}

fn parse_directive_line(line: &[u8]) -> Parsed<'_> {
    let line = skip_spaces(line);
    if at(line, 0) != b'[' {
        return Parsed::Other;
    }
    let mut end = 0_usize;
    loop {
        match at(line, end) {
            b']' => break,
            0 | b';' => return Parsed::Corrupt,
            b'\'' | b'"' | b'`' => {
                end = end.wrapping_add(skip_string(from(line, end)).unwrap_or(0));
                if at(line, end) == 0 {
                    return Parsed::Corrupt;
                }
                end = end.wrapping_add(1);
            }
            _ => end = end.wrapping_add(1),
        }
    }
    let rest = from(line, end.wrapping_add(1));
    let garbage = !matches!(at(skip_spaces(rest), 0), 0 | b';');

    let inside = from(upto(line, end), 1);
    let name = skip_spaces(inside);
    let name = upto(
        name,
        name.iter().take_while(|byte| !is_space(**byte)).count(),
    );
    let used = inside.len().wrapping_sub(skip_spaces(inside).len());
    let after = from(inside, used.wrapping_add(name.len()));
    let value = if after.is_empty() {
        // The value is what follows the bracket.
        skip_spaces(rest)
    } else {
        let last = after.iter().rposition(|byte| !is_space(*byte));
        skip_spaces(upto(after, last.map_or(0, |last| last.wrapping_add(1))))
    };
    Parsed::Directive(Line {
        name,
        value,
        tail: if inside.last().is_some_and(|byte| is_space(*byte)) {
            &[]
        } else {
            rest
        },
        garbage,
    })
}

impl Core<'_> {
    /// Evaluates the text of a directive, where every symbol must be known.
    fn evaluate_value(&mut self, be: &mut dyn Backend, value: &[u8]) -> Result<Option<Expr>, Halt> {
        self.scan.reset(value);
        let mut tv = TokenVal::invalid();
        self.evaluate(be, &mut tv, &mut 0, true, None)
    }

    /// Whether a directive exists.
    pub(crate) fn directive_valid(
        &mut self,
        be: &mut dyn Backend,
        name: &[u8],
    ) -> Result<bool, Halt> {
        let directive = directive_find(name);
        Ok(if directive <= Directive::D_corrupt {
            false
        } else if directive < Directive::D_ofmt {
            true
        } else if directive < Directive::D_pragma_tokens {
            be.directive(self, directive, None)? == DirResult::Ok
        } else {
            false
        })
    }

    /// Whether a directive exists, for the preprocessor.
    pub(crate) fn directive_known(&mut self, name: &[u8]) -> bool {
        let directive = directive_find(name);
        if directive < Directive::D_ofmt {
            directive > Directive::D_corrupt
        } else if self.cmd.ofmt.traces {
            let known = directive > Directive::D_ofmt && directive < Directive::D_pragma_tokens;
            if known {
                self.trace_directive_known(directive);
            }
            known
        } else {
            directive < Directive::D_pragma_tokens && self.cmd.ofmt.directives.contains(&directive)
        }
    }

    /// Runs the directive in a line, if there is one.
    pub(crate) fn process_directives(
        &mut self,
        be: &mut dyn Backend,
        line: &[u8],
    ) -> Result<bool, Halt> {
        let line = match parse_directive_line(line) {
            Parsed::Other => return Ok(false),
            Parsed::Corrupt => {
                self.nonfatal("invalid directive line")?;
                return Ok(true);
            }
            Parsed::Directive(line) => line,
        };
        if line.garbage {
            let msg = "garbage found on line after directive";
            self.warn(WARN_DIRECTIVE_GARBAGE_EOL, msg)?;
        }
        self.directive_tail = line.tail.to_vec();
        if !self.run_directive(be, line.name, line.value)? {
            let msg = bfmt!("invalid parameter to [", line.name, "] directive");
            self.nonfatal(msg)?;
        }
        Ok(true)
    }

    /// Returns false if the parameter is wrong and the message is not printed yet.
    fn run_directive(
        &mut self,
        be: &mut dyn Backend,
        name: &[u8],
        value: &[u8],
    ) -> Result<bool, Halt> {
        let directive = directive_find(name);
        match directive {
            Directive::D_SEGMENT | Directive::D_SECTION => {
                let mut bits = self.globl.bits;
                let segment = be.section(self, Some(value), &mut bits)?;
                if segment == NO_SEG {
                    // The message of the other formats has the name without the attributes.
                    let whole = ["aout", "aoutb", "as86"].contains(&self.cmd.ofmt.shortname);
                    let value = if whole {
                        value
                    } else {
                        value.split(|&c| is_space(c)).next().unwrap_or(value)
                    };
                    self.nonfatal(bfmt!("segment name `", value, "' not recognized"))?;
                } else {
                    self.globl.bits = bits;
                    self.switch_segment(segment);
                }
            }
            Directive::D_SECTALIGN => self.sectalign(be, value)?,
            Directive::D_BITS => self.globl.bits = self.get_bits(value)?,
            Directive::D_GLOBAL => self.declare(be, name, value, LabelType::Global)?,
            Directive::D_STATIC => self.declare(be, name, value, LabelType::Static)?,
            Directive::D_EXTERN => self.declare(be, name, value, LabelType::Extern)?,
            Directive::D_REQUIRED => self.declare(be, name, value, LabelType::Required)?,
            Directive::D_COMMON => self.declare(be, name, value, LabelType::Common)?,
            Directive::D_ABSOLUTE => self.go_absolute(be, value)?,
            Directive::D_DEBUG => self.check_debug_directive(value)?,
            Directive::D_WARNING => {
                if at(value, 0) | 0x20 != b'p' {
                    self.set_warning_status(value)?;
                } else if value.eq_ignore_ascii_case(b"push") {
                    self.meter.add(NUM_WARNINGS as u64);
                    self.err.push_warnings();
                } else if value.eq_ignore_ascii_case(b"pop") {
                    self.pop_warnings()?;
                }
            }
            Directive::D_CPU => self.set_cpu(value)?,
            Directive::D_LIST => match at(value, 0) {
                b'+' => self.list.user_nolist = false,
                b'-' => self.list.user_nolist = !self.list.option(b'F'),
                _ => return Ok(false),
            },
            Directive::D_DEFAULT => return self.set_defaults(value),
            Directive::D_FLOAT => {
                if !self.float.option(value) {
                    self.nonfatal(bfmt!("unknown 'float' directive: ", value))?;
                }
            }
            Directive::D_DOLLARHEX => {
                if let Some(flag) = self.get_boolean_option(be, value)? {
                    self.globl.dollarhex = flag;
                }
            }
            Directive::D_PRAGMA => self.process_pragma(be, value)?,
            Directive::D_PREFIX
            | Directive::D_GPREFIX
            | Directive::D_SUFFIX
            | Directive::D_GSUFFIX
            | Directive::D_POSTFIX
            | Directive::D_GPOSTFIX
            | Directive::D_LPREFIX
            | Directive::D_LSUFFIX
            | Directive::D_LPOSTFIX => self.labels.set_mangle(directive, value),
            _ => {
                let known =
                    if directive > Directive::D_ofmt && directive < Directive::D_pragma_tokens {
                        match be.directive(self, directive, Some(value))? {
                            DirResult::Unknown => false,
                            DirResult::Ok | DirResult::Error => true,
                            DirResult::BadParam => return Ok(false),
                        }
                    } else {
                        false
                    };
                if !known {
                    self.nonfatal(bfmt!("unrecognized directive [", name, "]"))?;
                }
            }
        }
        Ok(true)
    }

    fn sectalign(&mut self, be: &mut dyn Backend, value: &[u8]) -> Result<(), Halt> {
        if value.is_empty() {
            return Ok(());
        }
        let Some(expr) = self.evaluate_value(be, value)? else {
            return Ok(());
        };
        let align = expr.first().map_or(0, |term| term.value) as u64;
        if !align.is_power_of_two() {
            // The scanner has already changed the strings in this text.
            let msg = bfmt!(
                "segment alignment `",
                self.scan.text(0),
                "' is not power of two"
            );
            self.nonfatal(msg)?;
        } else if align > 0x7fff_ffff {
            let msg = bfmt!(
                "absurdly large segment alignment `",
                self.scan.text(0),
                "' (2^",
                align.trailing_zeros(),
                ")"
            );
            self.nonfatal(msg)?;
        }
        if self.location.segment != NO_SEG {
            be.sectalign(self, self.location.segment, align as u32)?;
        }
        Ok(())
    }

    /// The directives that set the type of a label.
    fn declare(
        &mut self,
        be: &mut dyn Backend,
        directive: &[u8],
        value: &[u8],
        kind: LabelType,
    ) -> Result<(), Halt> {
        let (name, mut valid) = match value.strip_prefix(b"$") {
            Some(name) => {
                let first = at(name, 0);
                let number = self.globl.dollarhex && is_numstart(first);
                (name, is_idchar(first) && !number)
            }
            None => (value, is_idstart(at(value, 0))),
        };
        let end = name
            .iter()
            .position(|byte| *byte == b':' || is_space(*byte))
            .unwrap_or(name.len());
        let (name, rest) = (upto(name, end), from(name, end));
        valid &= name.iter().all(|byte| is_idchar(*byte));
        if !valid {
            let msg = bfmt!(
                "identifier expected after ",
                directive,
                ", got `",
                value,
                "'"
            );
            return self.nonfatal(msg);
        }

        let spaced = is_space(at(rest, 0));
        let rest = skip_spaces(rest);
        let colon = rest.iter().position(|byte| *byte == b':');
        let special = colon.map(|colon| from(rest, colon.wrapping_add(1)));
        let size = spaced.then(|| upto(rest, colon.unwrap_or(rest.len())));

        let mut number = 0;
        if kind == LabelType::Common {
            let read = match size {
                Some(size) => self.readnum(size)?,
                None => None,
            };
            if read.is_none() {
                let how = if size.is_some() { "invalid" } else { "no" };
                self.nonfatal(bfmt!(how, " size specified in common declaration"))?;
            }
            number = read.unwrap_or(0);
        } else if size.is_some() {
            self.nonfatal(bfmt!("invalid syntax in ", directive, " declaration"))?;
        }

        if self.declare_label(name, kind, special)?
            && (kind == LabelType::Common || kind.is_extern())
        {
            self.define_label(be, name, 0, number, false)?;
        }
        Ok(())
    }

    fn go_absolute(&mut self, be: &mut dyn Backend, value: &[u8]) -> Result<(), Halt> {
        if let Some(expr) = self.evaluate_value(be, value)? {
            if self.is_reloc(&expr) {
                self.absolute.segment = reloc_seg(&expr);
                self.absolute.offset = reloc_value(&expr);
            } else {
                let msg = "cannot use non-relocatable expression as ABSOLUTE address";
                self.nonfatal(msg)?;
            }
        } else if self.pass <= Pass::First {
            self.absolute.offset = 0x100;
        } else {
            self.nonfatal("invalid ABSOLUTE address")?;
        }
        self.in_absolute = true;
        self.location.segment = NO_SEG;
        self.location.offset = self.absolute.offset;
        Ok(())
    }

    fn check_debug_directive(&mut self, value: &[u8]) -> Result<(), Halt> {
        let (text, mut bad) = match value.strip_prefix(b"$") {
            Some(text) => {
                let first = at(text, 0);
                let number = self.globl.dollarhex && is_numchar(first);
                (text, !is_idchar(first) || number)
            }
            None => (value, !is_idstart(at(value, 0))),
        };
        let length = text.iter().take_while(|byte| !is_space(**byte)).count();
        let name = upto(text, length.min(DEBUG_ID_MAX));
        bad |= !name.iter().all(|byte| is_idchar(*byte));
        if bad {
            self.nonfatal("identifier expected after DEBUG")?;
        } else if length > DEBUG_ID_MAX {
            self.nonfatal("DEBUG identifier too long")?;
        } else if self.pass == Pass::Final {
            self.trace_debug_directive(name, skip_spaces(from(text, length)));
        }
        Ok(())
    }

    fn set_defaults(&mut self, value: &[u8]) -> Result<bool, Halt> {
        self.scan.reset(value);
        let mut tv = TokenVal::invalid();
        let mut applies = EAF_NOTFSGS;
        let mut eat_colon = false;
        loop {
            self.stdscan(&mut tv)?;
            if tv.t_type <= 0 {
                return Ok(true);
            }
            match tv.t_type {
                TOKEN_REG | TOKEN_SPECIAL | TOKEN_PREFIX => match tv.t_integer as i32 {
                    R_FS => {
                        applies = EAF_FS;
                        eat_colon = true;
                        continue;
                    }
                    R_GS => {
                        applies = EAF_GS;
                        eat_colon = true;
                        continue;
                    }
                    S_REL => {
                        self.globl.rel |= applies;
                        self.globl.reldef |= applies;
                    }
                    S_ABS => {
                        self.globl.rel &= !applies;
                        self.globl.reldef |= applies;
                    }
                    P_BND => self.globl.bnd = true,
                    P_NOBND => self.globl.bnd = false,
                    _ => return Ok(false),
                },
                TOKEN_COMMA => {}
                TOKEN_COLON if eat_colon => {
                    eat_colon = false;
                    continue;
                }
                _ => return Ok(false),
            }
            eat_colon = false;
            applies = EAF_NOTFSGS;
        }
    }

    /// Reads a switch such as `on`, `no` or an expression. Nothing means an error.
    pub(crate) fn get_boolean_option(
        &mut self,
        be: &mut dyn Backend,
        text: &[u8],
    ) -> Result<Option<bool>, Halt> {
        self.scan.reset(skip_spaces(text));
        let mut tv = TokenVal::invalid();
        self.stdscan(&mut tv)?;
        match tv.t_type {
            TOKEN_EOS | TOKEN_RBRACKET | TOKEN_COMMA => return Ok(Some(true)),
            TOKEN_ID => match tv.t_charptr.to_ascii_lowercase().as_slice() {
                b"yes" | b"true" | b"on" => return Ok(Some(true)),
                b"no" | b"false" | b"off" => return Ok(Some(false)),
                _ => {}
            },
            _ => {}
        }
        let Some(expr) = self.evaluate(be, &mut tv, &mut 0, true, None)? else {
            return Ok(None);
        };
        if !is_really_simple(&expr) {
            self.nonfatal("boolean flag expression must be a constant")?;
            return Ok(None);
        }
        Ok(Some(reloc_value(&expr) != 0))
    }
}

/// Whether a line has no code. Until the preprocessor is ported, this removes the comments.
pub(crate) fn is_blank(line: &[u8]) -> bool {
    matches!(at(skip_spaces(line), 0), 0 | b';')
}
