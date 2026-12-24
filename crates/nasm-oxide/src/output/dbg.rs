//! The format `dbg`, a trace of everything that an output format gets.

use std::collections::BTreeMap;

use super::{Backend, Dfmt, DirResult, Pragma, Symbol, SymbolKind, typeinfo};
use crate::assemble::{Legacy, LegacyKind, OutData, OutKind};
use crate::bytes::{at, bfmt, from, skip_spaces, upto};
use crate::error::{ERR_PASS2, Halt};
use crate::exprlib::NO_SEG;
use crate::generated::directives::{DIRECTIVES, Directive};
use crate::generated::warnings::WARN_PRAGMA_BAD;
use crate::labels::LabelType;
use crate::session::{Core, Pass};
use crate::srcfile::{FileName, SrcLocation};

const NULL_TEXT: &[u8] = b"(null)";
/// The names of the flags of data. The other flags have numbers.
const FLAGS: [&str; 2] = ["signed", "unsigned"];

struct Section {
    name: Vec<u8>,
    number: i32,
}

pub(super) struct Dbg {
    sections: Vec<Section>,
    /// The longest data that is shown.
    max_dump: u64,
    section_labels: bool,
    subsections: bool,
}

/// A macro that the source called.
struct MacroDef {
    name: Vec<u8>,
    place: SrcLocation,
    count: u64,
}

struct MacroCall {
    def: usize,
    place: SrcLocation,
    up: Option<usize>,
    down: Vec<usize>,
    done: bool,
    /// The start and the length of the code in every segment.
    ranges: BTreeMap<i32, (i64, u64)>,
}

/// The calls of macros in the last pass.
#[derive(Default)]
pub(crate) struct MacroTrace {
    defs: Vec<MacroDef>,
    calls: Vec<MacroCall>,
    top: Vec<usize>,
    current: Option<usize>,
}

fn directive_name(directive: Directive) -> Vec<u8> {
    match DIRECTIVES.iter().find(|(_, known)| *known == directive) {
        Some((name, _)) => name.as_bytes().to_vec(),
        None => bfmt!("<invalid ", i32::from(directive as u8), ">"),
    }
}

fn type_name(info: u32) -> &'static str {
    match typeinfo::kind(info) {
        0 => "unknown",
        typeinfo::LABEL => "label",
        typeinfo::BYTE => "byte",
        typeinfo::WORD => "word",
        typeinfo::DWORD => "dword",
        typeinfo::FLOAT => "float",
        typeinfo::QWORD => "qword",
        typeinfo::TBYTE => "tbyte",
        typeinfo::OWORD => "oword",
        typeinfo::YWORD => "yword",
        typeinfo::ZWORD => "zword",
        0xe0 => "common",
        0xe8 => "seg",
        0xf0 => "extern",
        0xf8 => "equ",
        _ => "<invalid type code>",
    }
}

/// Reads a number like `strtoul` with base 0. Only blanks may follow it.
fn dump_limit(text: &[u8]) -> Option<u64> {
    let digits = skip_spaces(text);
    let (negative, digits) = match at(digits, 0) {
        b'-' => (true, from(digits, 1)),
        b'+' => (false, from(digits, 1)),
        _ => (false, digits),
    };
    let hex =
        at(digits, 0) == b'0' && at(digits, 1) | 0x20 == b'x' && at(digits, 2).is_ascii_hexdigit();
    let (radix, digits) = if hex {
        (16, from(digits, 2))
    } else if at(digits, 0) == b'0' {
        (8, digits)
    } else {
        (10, digits)
    };
    let value_of = |byte: u8| char::from(byte).to_digit(radix);
    let mut value = 0u64;
    let mut count = 0usize;
    for digit in digits.iter().map_while(|&byte| value_of(byte)) {
        value = value
            .checked_mul(u64::from(radix))?
            .checked_add(u64::from(digit))?;
        count = count.wrapping_add(1);
    }
    // Without digits nothing of the text is read.
    let rest = if count == 0 {
        text
    } else {
        from(digits, count)
    };
    if !skip_spaces(rest).is_empty() {
        return None;
    }
    Some(if negative {
        value.wrapping_neg()
    } else {
        value
    })
}

fn symbol_text(start: &str, sign: &str, symbol: &Symbol) -> Vec<u8> {
    let (kind, number) = match symbol.kind {
        SymbolKind::Local => ("local", 0),
        SymbolKind::Global => ("global", 1),
        SymbolKind::Common => ("common", 2),
        SymbolKind::Fixup => ("global", 3),
    };
    let place = format!("{:08x}:{:016x}", symbol.segment, symbol.offset);
    let (colon, special) = match &symbol.special {
        Some(special) => (": ", special.as_slice()),
        None => ("", NULL_TEXT),
    };
    bfmt!(
        start,
        symbol.name,
        sign,
        place,
        format!(" {kind} ({number})"),
        colon,
        special,
        "\n"
    )
}

fn flag_names(flags: u32) -> String {
    let mut names = Vec::new();
    for bit in 0..u32::BITS {
        if flags.wrapping_shr(bit) & 1 != 0 {
            match FLAGS.get(bit as usize) {
                Some(name) => names.push((*name).to_owned()),
                None => names.push(bit.to_string()),
            }
        }
    }
    names.join(",")
}

fn dump_row(row: &[u8]) -> Vec<u8> {
    let mut text = b"  data:".to_vec();
    for column in 0..16 {
        match row.get(column) {
            Some(byte) => {
                let sign = if column == 8 { '-' } else { ' ' };
                text.extend(format!("{sign}{byte:02x}").into_bytes());
            }
            None => text.extend_from_slice(b"   "),
        }
    }
    text.extend_from_slice(b"    ");
    for column in 0..16 {
        text.push(match row.get(column) {
            Some(byte @ 32..=126) => *byte,
            Some(_) => b'.',
            None => b' ',
        });
    }
    text.push(b'\n');
    text
}

impl Core<'_> {
    /// Adds a line to the trace.
    fn trace(&mut self, text: &[u8]) {
        self.meter.add(text.len() as u64);
        if let Some(out) = &mut self.out {
            out.extend_from_slice(text);
        }
    }

    /// The number and the kind of the pass.
    fn trace_pass(&self) -> String {
        let kind = match self.pass {
            Pass::Init => "init",
            Pass::Preproc => "preproc-only",
            Pass::First => "first",
            Pass::Opt => "optimize",
            Pass::Stab => "stabilize",
            Pass::Final => "final",
        };
        format!("{} ({kind})", self.pass_count())
    }

    fn trace_place(&self, place: SrcLocation) -> Vec<u8> {
        let name = place.filename.map_or(NULL_TEXT, |file| self.src.name(file));
        bfmt!(name, ":", place.lineno)
    }

    /// The segment where a pass starts.
    fn trace_default_section(&mut self) -> i32 {
        let segment = self.debug.init_seg;
        self.trace(&bfmt!("section_name on init: returning ", segment, "\n"));
        segment
    }

    fn trace_directive(&mut self, directive: Directive, value: Option<&[u8]>) {
        let text = bfmt!(
            "directive [",
            directive_name(directive),
            "] value [",
            value.unwrap_or(NULL_TEXT),
            "] pass ",
            self.trace_pass(),
            "\n"
        );
        self.trace(&text);
    }

    /// Asks the format whether it has a directive. It has all of them and writes the question.
    pub(crate) fn trace_directive_known(&mut self, directive: Directive) {
        if directive == Directive::D_GROUP {
            self.trace_default_section();
        }
        self.trace_directive(directive, None);
    }

    pub(crate) fn trace_debug_directive(&mut self, id: &[u8], value: &[u8]) {
        if self.debug.trace {
            let pass = self.trace_pass();
            let text = bfmt!(
                "dbg directive: id [",
                id,
                "] value [",
                value,
                "] pass ",
                pass
            );
            self.trace(&bfmt!(text, "\n"));
        }
    }

    pub(crate) fn trace_pragma(&mut self, name: Option<&str>, pragma: &Pragma) {
        let opname = if pragma.opname.is_empty() {
            NULL_TEXT
        } else {
            &pragma.opname
        };
        let text = bfmt!(
            "pragma ",
            pragma.facility,
            "(",
            name.unwrap_or("<default>"),
            ") ",
            opname,
            "[",
            directive_name(pragma.opcode),
            "] ",
            pragma.tail,
            "\n"
        );
        self.trace(&text);
    }

    pub(crate) fn trace_smacro(&mut self, define: bool, text: &[u8]) {
        let what = if define { "define " } else { "undef " };
        self.trace(&bfmt!("dbg define: ", what, " [", text, "]\n"));
    }

    pub(crate) fn trace_include(&mut self, start: bool, outer: SrcLocation, inner: SrcLocation) {
        let (what, arrow) = if start {
            ("start", " -> ")
        } else {
            ("end", " <- ")
        };
        let (outer, inner) = (self.trace_place(outer), self.trace_place(inner));
        let text = bfmt!(
            "dbg include: ",
            what,
            " include: ",
            outer,
            arrow,
            inner,
            "\n"
        );
        self.trace(&text);
    }

    /// Adds a macro and returns its number.
    pub(crate) fn trace_macro_def(&mut self, name: &[u8], place: SrcLocation) -> usize {
        self.meter
            .add(name.len().wrapping_add(size_of::<MacroDef>()) as u64);
        let defs = &mut self.debug.macros.defs;
        defs.push(MacroDef {
            name: name.to_vec(),
            place,
            count: 0,
        });
        defs.len().wrapping_sub(1)
    }

    /// Starts a call of a macro and returns its number.
    pub(crate) fn trace_macro_start(&mut self, def: usize) -> usize {
        self.meter.add(size_of::<MacroCall>() as u64);
        let place = self.src.place();
        let macros = &mut self.debug.macros;
        let number = macros.calls.len();
        let up = macros.current;
        macros.calls.push(MacroCall {
            def,
            place,
            up,
            down: Vec::new(),
            done: false,
            ranges: BTreeMap::new(),
        });
        match up.and_then(|up| macros.calls.get_mut(up)) {
            Some(parent) => parent.down.push(number),
            None => macros.top.push(number),
        }
        if let Some(def) = macros.defs.get_mut(def) {
            def.count = def.count.wrapping_add(1);
        }
        macros.current = Some(number);
        number
    }

    pub(crate) fn trace_macro_end(&mut self, call: Option<usize>) -> Result<(), Halt> {
        let macros = &mut self.debug.macros;
        if call != macros.current {
            let msg = "assertion inv == debug_current_macro failed in debug_macro_end";
            return Err(self.panic(bfmt!(msg, " at asm/preproc.c:7147")));
        }
        let mut up = None;
        if let Some(call) = call.and_then(|call| macros.calls.get_mut(call)) {
            call.done = true;
            up = call.up;
        }
        // This format has no macros inside of macros.
        if up.is_some() {
            let msg = "assertion inv == minv failed in debug_macro_end at asm/preproc.c:7156";
            return Err(self.panic(msg));
        }
        macros.current = None;
        Ok(())
    }

    /// Adds data to the ranges of the running macros.
    pub(crate) fn trace_macro_data(&mut self, segment: i32, start: i64, size: u64) {
        let macros = &mut self.debug.macros;
        let mut next = macros.current;
        while let Some(call) = next.and_then(|call| macros.calls.get_mut(call)) {
            let (first, len) = call.ranges.entry(segment).or_insert_with(|| {
                self.meter.add(64);
                (0, 0)
            });
            if *len == 0 {
                *first = start;
            }
            let end = start.wrapping_add_unsigned(size);
            *len = end.wrapping_sub(*first).cast_unsigned();
            next = call.up;
        }
    }

    /// Writes all calls of macros after the last pass.
    pub(crate) fn trace_macros(&mut self) -> Result<(), Halt> {
        let macros = std::mem::take(&mut self.debug.macros);
        let count = macros.defs.len() as u64;
        self.trace(&bfmt!("dbg macros: ", count, " macros defined\n"));
        self.trace(b"  macro definitions:\n");
        for def in macros.defs.iter().rev() {
            let place = self.trace_place(def.place);
            let count = def.count;
            let text = bfmt!(
                "    macro: ",
                def.name,
                ", count ",
                count,
                ", defined at ",
                place
            );
            self.trace(&bfmt!(text, "\n"));
        }
        self.trace(b"  macro invocations:\n");
        let mut left: Vec<(usize, usize)> =
            macros.top.iter().rev().map(|&call| (call, 4)).collect();
        while let Some((number, indent)) = left.pop() {
            self.meter.step(1);
            self.check_budget()?;
            let Some(call) = macros.calls.get(number) else {
                continue;
            };
            let name = macros
                .defs
                .get(call.def)
                .map_or(b"".as_slice(), |def| &def.name);
            let place = self.trace_place(call.place);
            let blanks = vec![b' '; indent];
            let ranges = call.ranges.len() as u64;
            let text = bfmt!(
                blanks,
                "macro: ",
                name,
                ", invoked at ",
                place,
                ", ",
                ranges
            );
            self.trace(&bfmt!(text, " ranges\n"));
            for (segment, &(start, len)) in &call.ranges {
                let text = if len == 0 {
                    format!("  {segment:08x}: empty\n")
                } else {
                    let end = start.wrapping_add_unsigned(len).wrapping_sub(1);
                    format!("  {segment:08x}:[{start:016x} ... {end:016x}] len {len}\n")
                };
                self.trace(&bfmt!(blanks, text));
            }
            let inner = indent.wrapping_add(2);
            // The list of inner calls is turned around when the call ends.
            if call.done {
                left.extend(call.down.iter().rev().map(|&call| (call, inner)));
            } else {
                left.extend(call.down.iter().map(|&call| (call, inner)));
            }
        }
        self.trace(b"  end macro debug information\n");
        Ok(())
    }
}

impl Dbg {
    pub(super) fn new() -> Dbg {
        Dbg {
            sections: Vec::new(),
            max_dump: 128,
            section_labels: true,
            subsections: false,
        }
    }

    fn add_section(&mut self, cx: &mut Core, text: &[u8], what: &str) -> Result<i32, Halt> {
        let blank = |byte: &u8| matches!(byte, b' ' | b'\t');
        let end = text.iter().position(blank).unwrap_or(text.len());
        let (name, tail) = (upto(text, end), skip_spaces(from(text, end)));
        cx.meter.step(self.sections.len());
        if let Some(section) = self.sections.iter().find(|section| section.name == name) {
            return Ok(section.number);
        }
        let number = cx.seg_alloc();
        cx.meter.keep(name.len().wrapping_add(size_of::<Section>()));
        self.sections.push(Section {
            name: name.to_vec(),
            number,
        });
        let pass = cx.trace_pass();
        let start = bfmt!(what, " ", text, " (", tail, ") pass ", pass);
        cx.trace(&bfmt!(start, " : returning ", number, "\n"));
        if self.section_labels {
            cx.backend_label(self, name, number.wrapping_add(1), 0)?;
        }
        Ok(number)
    }
}

impl Backend for Dbg {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let input = cx.cmd.inname.clone().unwrap_or_default();
        let output = cx.cmd.outname.clone().unwrap_or_default();
        cx.trace(b"NASM Output format debug dump\n");
        cx.trace(&bfmt!("input file  = ", input, "\n"));
        cx.trace(&bfmt!("output file = ", output, "\n"));
        cx.debug.init_seg = cx.seg_alloc();
        Ok(())
    }

    fn debug_init(&mut self, cx: &mut Core, _dfmt: &Dfmt) -> Result<(), Halt> {
        cx.trace(b"dbg init: debug information enabled\n");
        Ok(())
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        let end = format!("({line}) segment {segment:x}\n");
        let text = bfmt!("dbg linenum: ", cx.src.name(file), end);
        cx.trace(&text);
        Ok(())
    }

    fn debug_deflabel(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        cx.trace(&symbol_text("dbg deflabel: ", " = ", symbol));
        Ok(())
    }

    fn debug_typevalue(&mut self, cx: &mut Core, info: u32) {
        let (name, count) = (type_name(info), info.wrapping_shr(8));
        cx.trace(format!("dbg typevalue: {name}({count:X})\n").as_bytes());
    }

    fn reset(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let pass = cx.trace_pass();
        cx.trace(&bfmt!("*** pass reset: pass = ", pass, "\n"));
        Ok(())
    }

    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        cx.trace(&symbol_text("deflabel ", " := ", symbol));
        Ok(())
    }

    fn output_data(&mut self, cx: &mut Core, data: &OutData, bytes: &[u8]) -> Result<(), Halt> {
        let kind = match data.kind {
            OutKind::Raw => "rawdata",
            OutKind::Reserve => "reserve",
            OutKind::Zero => "zerodata",
            OutKind::Address => "address",
            OutKind::Relative => "reladdr",
            OutKind::Segment => "segment",
        };
        let (segment, offset) = (data.loc.segment, data.loc.offset);
        let (bits, flags) = (data.bits, flag_names(data.flags));
        let (insoffs, inslen, size) = (data.insoffs as i32, data.inslen as i32, data.size);
        let mut text = format!(
            "out to {segment:x}:{offset:x} {kind}({flags}) bits {bits} insoffs {insoffs}/{inslen} \
             size {size}"
        );
        match data.template {
            Some((name, index, operands)) => {
                let name = String::from_utf8_lossy(name);
                text.push_str(&format!(" ins {name}#{index}({operands})"));
            }
            None => text.push_str(" no ins (plain data)"),
        }
        if matches!(
            data.kind,
            OutKind::Address | OutKind::Relative | OutKind::Segment
        ) {
            text.push_str(&format!(" target {:x}:{:x}", data.tsegment, data.toffset));
            if data.twrt != NO_SEG {
                text.push_str(&format!(" wrt {:x}", data.twrt));
            }
        }
        if data.kind == OutKind::Relative {
            text.push_str(&format!(" relbase {:x}", data.relbase));
        }
        text.push('\n');
        cx.trace(text.as_bytes());
        if data.kind == OutKind::Raw {
            if size > self.max_dump {
                cx.trace(format!("  data: <{size} bytes>\n").as_bytes());
            } else {
                for row in bytes.chunks(16) {
                    cx.check_budget()?;
                    cx.trace(&dump_row(row));
                }
            }
        }
        self.output(cx, &data.legacy(bytes))
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        let (segto, size, segment) = (data.segto, data.size, data.segment);
        let text = if let LegacyKind::Address { .. } = data.kind {
            let (address, wrt) = (data.address as i32, data.wrt);
            let len = (size as i32).wrapping_abs();
            format!("{segto:x}, len = {len}: addr {address:08x} (seg {segment:08x}, wrt {wrt:08x})")
        } else {
            let (kind, len) = match data.kind {
                LegacyKind::Raw(_) => ("rawdata".to_owned(), size),
                LegacyKind::Reserve => ("reserved.".to_owned(), size),
                LegacyKind::Address { .. } | LegacyKind::Relative { .. } => {
                    let address = data.address;
                    let start = match size {
                        1 => format!("rel1adr {:02x}", address as u8),
                        2 => format!("rel2adr {:04x}", address as u16),
                        4 => format!("rel4adr {:08x}", address as u32),
                        8 => format!("rel8adr {address:016x}"),
                        _ => return Err(cx.panic("relative address of a wrong size")),
                    };
                    let distance = match data.kind {
                        LegacyKind::Relative { distance } => distance,
                        _ => 0,
                    };
                    (format!("{start} (seg {segment:08x})"), distance as u64)
                }
            };
            format!("{segto:x}, len = {} (0x{len:x}): {kind}", len.cast_signed())
        };
        cx.trace(&bfmt!("  legacy: out to ", text, "\n"));
        Ok(())
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        match name {
            Some(name) => self.add_section(cx, name, "section_names"),
            None => {
                *bits = 16;
                Ok(cx.trace_default_section())
            }
        }
    }

    fn herelabel(
        &mut self,
        cx: &mut Core,
        name: &[u8],
        kind: LabelType,
        segment: i32,
        subsection: &mut i32,
    ) -> (i32, bool) {
        let (mut new, mut copy_offset) = (segment, false);
        if self.subsections && kind != LabelType::Local {
            if *subsection == NO_SEG {
                *subsection = cx.seg_alloc();
                copy_offset = true;
            }
            new = *subsection;
        }
        let kind = kind as u8;
        let end = format!(" type {kind} (seg {segment:08x}) -> {new:08x}\n");
        cx.trace(&bfmt!("herelabel ", name, end));
        (new, copy_offset)
    }

    fn sectalign(&mut self, cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        cx.trace(format!("set alignment ({segment}) for segment ({align})\n").as_bytes());
        Ok(())
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        let Some(text) = value else {
            cx.trace_directive_known(directive);
            return Ok(DirResult::Ok);
        };
        if directive == Directive::D_GROUP {
            self.add_section(cx, text, "directive:group")?;
        }
        cx.trace_directive(directive, value);
        Ok(DirResult::Ok)
    }

    fn pragma(
        &mut self,
        cx: &mut Core,
        name: Option<&'static str>,
        pragma: &Pragma,
    ) -> Result<DirResult, Halt> {
        cx.trace_pragma(name, pragma);
        match pragma.opcode {
            Directive::D_MAXDUMP => {
                if pragma.tail.eq_ignore_ascii_case(b"unlimited") {
                    self.max_dump = u64::MAX;
                } else if let Some(limit) = dump_limit(&pragma.tail) {
                    self.max_dump = limit;
                } else {
                    let msg = "invalid %pragma dbg maxdump argument";
                    cx.warn(WARN_PRAGMA_BAD | ERR_PASS2, msg)?;
                    return Ok(DirResult::Error);
                }
            }
            Directive::D_NOSECLABELS => self.section_labels = false,
            Directive::D_SUBSECTIONS_VIA_SYMBOLS => self.subsections = true,
            _ => {}
        }
        Ok(DirResult::Ok)
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        if cx.debug.on {
            cx.trace(b"dbg cleanup: called\n");
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn limits() {
        assert_eq!(dump_limit(b""), Some(0));
        assert_eq!(dump_limit(b"16"), Some(16));
        assert_eq!(dump_limit(b"0x1F "), Some(31));
        assert_eq!(dump_limit(b"010"), Some(8));
        assert_eq!(dump_limit(b"08"), None);
        assert_eq!(dump_limit(b"0x"), None);
        assert_eq!(dump_limit(b"-"), None);
        assert_eq!(dump_limit(b"-1"), Some(u64::MAX));
        assert_eq!(dump_limit(b"18446744073709551616"), None);
    }
}
