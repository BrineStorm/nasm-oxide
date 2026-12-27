//! The order of the records in the file.

use super::debug::Borland;
use super::record::{
    COMDEF, COMENT, EXTDEF, GRPDEF, LNAMES, MODE32, MODEND, PUBDEF, Record, SEGDEF, Start, THEADR,
};
use super::{DEFAULT_LABEL_TYPE, EXPORT_ORDINAL, Obj, number_of};
use crate::bytes::bfmt;
use crate::error::Halt;
use crate::exprlib::SEG_ABS;
use crate::session::{Core, date_and_time};
use crate::sign::Sign;

const TRANSLATOR_COMMENT: u32 = 0;
const EXTENSION_COMMENT: u32 = 0xc0a0;
const DEBUG_COMMENT: u32 = 0xc0a1;
const LINK_PASS_COMMENT: u32 = 0x40a2;
const FILE_TIME_COMMENT: u32 = 0xc0e9;

const FAR_COMMON: u32 = 0x61;
const NEAR_COMMON: u32 = 0x62;

/// The time of a file as MS-DOS has it, from 1980 to 2107.
fn dos_time(time: i64) -> Option<u32> {
    let ([year, month, day], [hour, minute, second]) = date_and_time(time);
    if !(1980..=2107).contains(&year) {
        return None;
    }
    let value = second >> 1
        | minute << 5
        | hour << 11
        | day << 16
        | month << 21
        | year.wrapping_sub(1980) << 25;
    Some(value as u32)
}

impl Obj {
    pub(super) fn write(
        &mut self,
        cx: &mut Core,
        borland: Option<&Borland>,
        record: &mut Record,
    ) -> Result<(), Halt> {
        self.write_header(cx, borland.is_some(), record)?;
        self.write_segments(cx, record)?;
        self.write_symbols(cx, record)?;

        // The linker's first pass may stop here if there is no entry point after this.
        if borland.is_some() || self.entry.is_none() {
            record.kind = COMENT;
            record.word_be(LINK_PASS_COMMENT);
            record.byte(1);
            record.finish();
        }
        if let Some(borland) = borland {
            borland.write_types(record);
            self.write_lines(cx, borland, record)?;
        }

        let entry = self.entry.and_then(|(segment, offset)| {
            let segment = self.find_segment(segment)?;
            Some((segment, offset))
        });
        if self.entry.is_some() && entry.is_none() {
            cx.nonfatal("entry point is not in this module")?;
        }
        if borland.is_some() {
            self.write_locals(cx, entry, record)?;
        }

        for segment in &mut self.segments {
            segment.record.emit();
            cx.append(&mut record.out, &segment.record.out)?;
        }
        self.write_end(entry, record);
        Ok(())
    }

    /// Writes the comments and what a DLL exports and imports.
    fn write_header(
        &self,
        cx: &mut Core,
        has_debug: bool,
        record: &mut Record,
    ) -> Result<(), Halt> {
        let uppercase = self.uppercase;
        record.kind = THEADR;
        let source = cx.cmd.inname.clone().unwrap_or_default();
        record.name(cx, &source, uppercase)?;
        record.finish();

        record.kind = COMENT;
        record.word_be(TRANSLATOR_COMMENT);
        let comment = cx.comment();
        record.name(cx, comment.as_bytes(), uppercase)?;
        record.finish();

        let files = cx.depend_list.clone().filter(|_| !self.nodepend);
        for file in files.unwrap_or_default() {
            let time = cx.host.modified(&file);
            let time = time.and_then(|(time, zone)| dos_time(time.saturating_add(zone)));
            if let Some(time) = time {
                record.word_be(FILE_TIME_COMMENT);
                record.dword(time);
                record.name(cx, &file, uppercase)?;
                record.finish();
            }
        }

        for import in &self.imports {
            record.word_be(EXTENSION_COMMENT);
            record.byte(1);
            record.byte(u32::from(import.import_name.is_none()));
            record.name(cx, &import.name, uppercase)?;
            record.name(cx, &import.library, uppercase)?;
            match &import.import_name {
                Some(name) => record.name(cx, name, uppercase)?,
                None => record.word(import.ordinal),
            }
            record.finish();
        }
        for export in &self.exports {
            record.word_be(EXTENSION_COMMENT);
            record.byte(2);
            record.byte(export.flags.into());
            record.name(cx, &export.external, uppercase)?;
            record.name(cx, &export.internal, uppercase)?;
            if export.flags & EXPORT_ORDINAL != 0 {
                record.word(export.ordinal);
            }
            record.finish();
        }
        if has_debug {
            record.word_be(DEBUG_COMMENT);
            record.finish();
        }
        Ok(())
    }

    /// Writes the names, the segments and the groups.
    fn write_segments(&self, cx: &mut Core, record: &mut Record) -> Result<(), Halt> {
        record.kind = LNAMES;
        record.byte(0);
        for segment in &self.segments {
            record.name(cx, &segment.name, self.uppercase)?;
            for name in [&segment.class, &segment.overlay].into_iter().flatten() {
                record.name(cx, name, self.uppercase)?;
            }
            record.commit();
        }
        for group in &self.groups {
            record.name(cx, &group.name, self.uppercase)?;
            record.commit();
        }
        record.emit();

        // The first name is empty.
        let mut names = 1u32;
        let mut next_name = || {
            names = names.wrapping_add(1);
            names
        };
        record.kind = SEGDEF;
        for segment in &self.segments {
            let mut length = segment.position;
            let mut flags = segment.combine << 2;
            if segment.use32 {
                flags |= 1;
            } else if length == 0x1_0000 {
                // Old linkers may need this.
                length = 0;
                flags |= 2;
            }
            let is_absolute = segment.align >= SEG_ABS;
            flags |= match segment.align {
                _ if is_absolute => 0,
                4096.. => 0xc0,
                256.. => 0x80,
                16.. => 0x60,
                4.. => 0xa0,
                2.. => 0x40,
                _ => 0x20,
            };
            record.byte(flags);
            if is_absolute {
                let frame = segment.align.wrapping_sub(SEG_ABS);
                record.number(frame.unsigned());
                record.byte(0);
            }
            record.number(length);
            record.index(next_name());
            for name in [&segment.class, &segment.overlay] {
                record.index(if name.is_some() { next_name() } else { 1 });
            }
            record.finish();
        }

        record.kind = GRPDEF;
        for group in &self.groups {
            for name in &group.waiting {
                let msg = bfmt!(
                    "group `",
                    group.name,
                    "' contains undefined segment `",
                    name,
                    "'"
                );
                cx.nonfatal(msg)?;
            }
            record.index(next_name());
            for &segment in &group.segments {
                record.byte(0xff);
                record.index(number_of(segment));
            }
            record.finish();
        }
        Ok(())
    }

    /// Writes the symbols for other files and those from them.
    fn write_symbols(&self, cx: &mut Core, record: &mut Record) -> Result<(), Halt> {
        record.kind = PUBDEF;
        record.start = Start::Public;
        for (number, segment) in self.segments.iter().enumerate() {
            let [group, number] = self.segment_place(number);
            record.params = [group, number, 0];
            for public in &segment.publics {
                record.name(cx, &public.name, self.uppercase)?;
                record.number(public.offset);
                record.byte(0);
                record.commit();
            }
            record.emit();
        }
        record.params = [0; 3];
        for public in &self.publics {
            let [_, _, frame] = record.params;
            if frame != public.frame {
                record.emit();
                record.params = [0, 0, public.frame];
            }
            record.name(cx, &public.name, self.uppercase)?;
            record.number(public.offset);
            record.byte(0);
            record.commit();
        }
        record.emit();

        record.start = Start::Nothing;
        for external in &self.externals {
            let size = external.common_size;
            let kind = if size == 0 { EXTDEF } else { COMDEF };
            if record.kind != kind {
                record.emit();
                record.kind = kind;
            }
            record.name(cx, &external.name, self.uppercase)?;
            record.index(0);
            if size != 0 {
                let element = external.common_element;
                if element != 0 {
                    record.byte(FAR_COMMON);
                    record.variable(size.checked_div(element).unwrap_or(size).unsigned());
                    record.variable(element.unsigned());
                } else {
                    record.byte(NEAR_COMMON);
                    record.variable(size.unsigned());
                }
            }
            record.commit();
        }
        record.emit();
        Ok(())
    }

    /// Writes the labels for the debugger.
    fn write_locals(
        &self,
        cx: &mut Core,
        entry: Option<(usize, u32)>,
        record: &mut Record,
    ) -> Result<(), Halt> {
        record.kind = COMENT;
        record.start = Start::Symbols;
        let mut write = |name: &[u8], kind: u32, segment: usize, offset: u32| {
            record.name(cx, name, self.uppercase)?;
            record.word(kind);
            let [group, number] = self.segment_place(segment);
            record.index(group);
            record.index(number);
            record.number(offset);
            record.commit();
            Ok(())
        };
        if let Some((segment, offset)) = entry {
            // Borland has no dots in the names of labels.
            write(b"start_of_program", DEFAULT_LABEL_TYPE, segment, offset)?;
        }
        for (number, segment) in self.segments.iter().enumerate() {
            for local in &segment.locals {
                write(&local.name, local.kind, number, local.offset)?;
            }
        }
        if !record.is_empty() {
            record.emit();
        }
        Ok(())
    }

    fn write_end(&self, entry: Option<(usize, u32)>, record: &mut Record) {
        record.start = Start::Nothing;
        let segment = entry.and_then(|(segment, _)| self.segments.get(segment));
        let use32 = segment.map_or(self.use32, |segment| segment.use32);
        record.kind = if use32 { MODE32 } else { MODEND };
        if let Some((segment, offset)) = entry {
            let [group, number] = self.segment_place(segment);
            record.byte(0xc1);
            // TLINK crashes without the frame.
            if group != 0 {
                record.byte(0x10);
                record.index(group);
            } else {
                record.byte(0);
                record.index(number);
            }
            record.index(number);
            record.number(offset);
        } else {
            record.byte(0);
        }
        record.finish();
    }
}

#[cfg(test)]
mod tests {
    use super::dos_time;

    #[test]
    fn file_times() {
        assert_eq!(dos_time(315_532_799), None);
        assert_eq!(dos_time(315_532_800), Some(0x0021_0000));
        assert_eq!(dos_time(1_000_000_000), Some(0x2b29_0dd4));
    }
}
