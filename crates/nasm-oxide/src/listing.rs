//! The listing file.

use crate::assemble::{OutData, OutKind};
use crate::bytes::bfmt;
use crate::error::{ERR_CRITICAL, ERR_FATAL, ERR_MASK, ERR_NOTE, ERR_WARNING, Halt};
use crate::session::Core;

const LIST_MAX_LEN: usize = 1024;
const LIST_HEXBIT: usize = 18;

/// What each `+` after `-L` turns on, on top of the one before.
const LIST_PLUS_OPTIONS: [&[u8]; 2] = [b"bdefFmps", b"ct"];
const LIST_ALL_OPTIONS_MASK: u64 = !3;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum ListType {
    Read,
    Macro,
    MacroNolist,
    Include,
    Incbin,
    Times,
    /// Facts about the instruction above.
    Info,
}

#[derive(Default)]
pub(crate) struct Listing {
    options: u64,
    /// The options of this pass. The first bit is set while the listing is being written.
    active: u64,
    cmdline: u64,
    pub(crate) user_nolist: bool,
    line: Option<Vec<u8>>,
    errors: Vec<(u32, Vec<u8>)>,
    data: Vec<u8>,
    offset: i32,
    lineno: i32,
    /// Set inside `INCBIN` and `TIMES`.
    suppress: u8,
    level: i32,
    level_e: i32,
    /// The name and the contents of the file.
    file: Option<(Vec<u8>, Vec<u8>)>,
}

fn option_mask(option: u8) -> u64 {
    let bit = match option {
        b'a'..=b'z' => option.wrapping_sub(b'a').wrapping_add(2),
        b'A'..=b'Z' => option.wrapping_sub(b'A').wrapping_add(2 + 26),
        b'0'..=b'9' => option.wrapping_sub(b'0').wrapping_add(2 + 26 * 2),
        _ => return 0,
    };
    1u64.wrapping_shl(u32::from(bit))
}

fn err_fill_char(severity: u32) -> char {
    match severity & ERR_MASK {
        kind if kind < ERR_NOTE => ' ',
        kind if kind < ERR_WARNING => '-',
        kind if kind < ERR_CRITICAL => '*',
        _ => 'X',
    }
}

impl Listing {
    pub(crate) fn memory(&self) -> u64 {
        self.file.as_ref().map_or(0, |(_, text)| text.len() as u64)
    }

    /// Whether the listing is being written and has an option.
    pub(crate) fn option(&self, option: u8) -> bool {
        self.active & option_mask(option) != 0
    }

    pub(crate) fn active_options(&self) -> u64 {
        self.active
    }

    pub(crate) fn cmdline_options(&self) -> u64 {
        self.cmdline
    }

    pub(crate) fn active(&self) -> bool {
        self.active & 1 != 0
    }

    /// Whether the option asks for a listing on every pass.
    pub(crate) fn every_pass(&self) -> bool {
        self.options & option_mask(b'p') != 0
    }

    /// Applies the text after `-L` or a pragma. Unknown letters are left alone.
    pub(crate) fn update_options(&mut self, text: &[u8], from_cmdline: bool) {
        let mut setmask = LIST_ALL_OPTIONS_MASK;
        let amask = if from_cmdline { 0 } else { setmask };
        let mut plus = LIST_PLUS_OPTIONS.iter();
        if !from_cmdline {
            // A pragma has no levels.
            plus = [].iter();
        }
        for &option in text {
            let mut mask = 0;
            match option {
                b'+' => {
                    if let Some(options) = plus.next() {
                        self.update_options(options, true);
                    }
                    setmask = LIST_ALL_OPTIONS_MASK;
                }
                b'-' => setmask = 0,
                b'*' if !from_cmdline => setmask = self.cmdline,
                b'*' => {}
                b'!' => mask = LIST_ALL_OPTIONS_MASK,
                _ => mask = option_mask(option),
            }
            if mask != 0 {
                self.options = (self.options & !mask) | (setmask & mask);
                self.active = (self.active & !mask) | (setmask & amask & mask);
            }
        }
        if from_cmdline {
            self.cmdline = self.options;
        }
    }

    fn emit(&mut self) {
        let Some((_, out)) = &mut self.file else {
            return;
        };
        let nest = if self.level < 10 { " " } else { "" };
        if self.line.is_some() || !self.data.is_empty() {
            out.extend(format!("{:6} ", self.lineno).bytes());
            if self.data.is_empty() {
                out.extend(std::iter::repeat_n(b' ', LIST_HEXBIT + 10));
            } else {
                out.extend(format!("{:08X} ", self.offset).bytes());
                out.extend_from_slice(&self.data);
                let pad = (LIST_HEXBIT + 1).saturating_sub(self.data.len());
                out.extend(std::iter::repeat_n(b' ', pad));
            }
            if self.level_e != 0 {
                out.extend(format!("{nest}<{}>", self.level_e).bytes());
            } else if self.line.is_some() {
                out.extend(b"    ");
            }
            if let Some(line) = self.line.take() {
                out.push(b' ');
                out.extend(line);
            }
            out.push(b'\n');
            self.data.clear();
        }
        for (severity, text) in self.errors.drain(..) {
            out.extend(format!("{:6}          ", self.lineno).bytes());
            let fill = err_fill_char(severity).to_string();
            out.extend(fill.repeat(LIST_HEXBIT).bytes());
            if self.level_e != 0 {
                out.extend(format!(" {nest}<{}>", self.level_e).bytes());
            } else {
                out.extend(b"     ");
            }
            out.extend(b"  ");
            out.extend(text);
            out.push(b'\n');
        }
    }

    fn put(&mut self, offset: i64, text: &[u8]) {
        if self.data.len().saturating_add(text.len()) > LIST_HEXBIT {
            self.data.push(b'-');
            self.emit();
        }
        if self.data.is_empty() {
            self.offset = offset as i32;
        }
        self.data.extend_from_slice(text);
    }

    fn size(&mut self, offset: i64, tag: &str, size: u64) {
        let text = if self.option(b'd') {
            format!("<{tag} {size}>")
        } else {
            format!("<{tag} {size:X}h>")
        };
        self.put(offset, text.as_bytes());
    }

    /// A line of the source. A negative number means the line of the call before.
    pub(crate) fn line(&mut self, _kind: ListType, lineno: i32, line: &[u8]) {
        if self.file.is_none() || self.user_nolist {
            return;
        }
        self.emit();
        if lineno >= 0 {
            self.lineno = lineno;
        }
        self.line = Some(match line.get(..LIST_MAX_LEN - 4) {
            Some(start) => bfmt!(start, "..."),
            _ => line.to_vec(),
        });
        self.level_e = self.level;
    }

    pub(crate) fn uplevel(&mut self, kind: ListType, size: i64) {
        if self.file.is_none() {
            return;
        }
        let offset = i64::from(self.offset);
        match kind {
            ListType::Incbin if !self.option(b'c') => {
                self.suppress |= 1;
                self.size(offset, "bin", size as u64);
            }
            ListType::Times if !self.option(b't') => {
                self.suppress |= 2;
                self.size(offset, "rep", size as u64);
            }
            ListType::Incbin | ListType::Times => {}
            _ => self.level = self.level.wrapping_add(1),
        }
    }

    pub(crate) fn downlevel(&mut self, kind: ListType) {
        if self.file.is_none() {
            return;
        }
        match kind {
            ListType::Incbin => self.suppress &= !1,
            ListType::Times => self.suppress &= !2,
            _ => self.level = self.level.wrapping_sub(1),
        }
    }

    fn address(&mut self, offset: i64, brackets: [char; 2], address: i64, size: u64) {
        let [open, close] = brackets;
        let mut text = String::from(open);
        for byte in address
            .to_le_bytes()
            .iter()
            .zip(0..size)
            .map(|(byte, _)| byte)
        {
            text.push_str(&format!("{byte:02X}"));
        }
        text.push(close);
        self.put(offset, text.as_bytes());
    }

    /// Shows data on the way to the output. Without bytes only their count is shown.
    pub(crate) fn output(&mut self, data: &OutData, bytes: Option<&[u8]>) {
        if self.file.is_none() || self.suppress != 0 || self.user_nolist {
            return;
        }
        let size = data.size;
        let offset = data.loc.offset;
        let short = usize::try_from(size).unwrap_or(usize::MAX);
        match data.kind {
            OutKind::Zero if size > 16 => self.size(offset, "zero", size),
            OutKind::Raw if size == 0 => {
                if self.data.is_empty() {
                    self.offset = offset as i32;
                }
            }
            OutKind::Raw | OutKind::Zero => {
                let Some(bytes) = bytes else {
                    return self.size(offset, "len", size);
                };
                let mut offset = offset;
                for byte in bytes {
                    self.put(offset, format!("{byte:02X}").as_bytes());
                    offset = offset.wrapping_add(1);
                }
            }
            OutKind::Address => self.address(offset, ['[', ']'], data.toffset, size),
            OutKind::Relative => self.address(offset, ['(', ')'], data.toffset, size),
            OutKind::Segment => {
                self.put(offset, &bfmt!("[", b"ss".repeat(short.min(8)), "]"));
            }
            OutKind::Reserve if size > 8 => self.size(offset, "res", size),
            OutKind::Reserve => self.put(offset, &b"??".repeat(short)),
        }
    }

    pub(crate) fn set_offset(&mut self, offset: u64) {
        self.offset = offset as i32;
    }
}

impl Core<'_> {
    pub(crate) fn list_init(&mut self, name: &[u8]) -> Result<(), Halt> {
        self.list_cleanup();
        if name.is_empty() {
            return Ok(());
        }
        if self.host.write(name, b"").is_err() {
            return self.nonfatal(bfmt!("unable to open listing file `", name, "'"));
        }
        let list = &mut self.list;
        list.file = Some((name.to_vec(), Vec::new()));
        list.active = list.options | 1;
        list.lineno = 0;
        list.errors.clear();
        list.level = 0;
        list.suppress = 0;
        list.user_nolist = false;
        Ok(())
    }

    pub(crate) fn list_cleanup(&mut self) {
        self.list.emit();
        self.list_abandon();
    }

    /// Writes the listing without the line that is not complete yet.
    pub(crate) fn list_abandon(&mut self) {
        if let Some((name, text)) = self.list.file.take() {
            // A listing that cannot be written gives no message.
            let _ = self.host.write(&name, &text);
            self.list.active = 0;
        }
    }

    pub(crate) fn list_error(&mut self, severity: u32, text: Vec<u8>) {
        if self.list.file.is_none() {
            return;
        }
        self.meter.add((text.len() as u64).saturating_add(32));
        self.list.errors.push((severity, text));
        if severity & ERR_MASK >= ERR_FATAL {
            self.list.emit();
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn options() {
        let mut list = Listing::default();
        list.update_options(b"+", true);
        assert!(list.every_pass());
        assert_eq!(list.options & option_mask(b't'), 0);
        list.update_options(b"+-p", true);
        assert!(!list.every_pass());
        list.update_options(b"++", true);
        assert_ne!(list.options & option_mask(b't'), 0);
        assert_eq!(list.active, 0);
    }

    #[test]
    fn long_lines_are_cut() {
        let mut list = Listing {
            file: Some(Default::default()),
            ..Listing::default()
        };
        list.line(ListType::Read, 1, &[b'x'; 2000]);
        assert_eq!(list.line.as_ref().map(Vec::len), Some(1023));
        list.line(ListType::Read, 1, &[b'x'; 1020]);
        assert_eq!(list.line.as_ref().map(Vec::len), Some(1023));
        list.line(ListType::Read, 1, &[b'x'; 1019]);
        assert_eq!(list.line.as_ref().map(Vec::len), Some(1019));
    }
}
