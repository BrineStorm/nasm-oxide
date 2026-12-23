//! Directives and the choice of the processor.

use crate::bytes::{at, bfmt, from, upto};
use crate::error::Halt;
use crate::generated::iflags::*;
use crate::session::Core;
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
        let (number, _) = crate::bytes::strtoul(value);
        match number as i32 {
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

/// Whether a line has no code. Until the preprocessor is ported, this removes the comments.
pub(crate) fn is_blank(line: &[u8]) -> bool {
    matches!(at(crate::bytes::skip_spaces(line), 0), 0 | b';')
}
