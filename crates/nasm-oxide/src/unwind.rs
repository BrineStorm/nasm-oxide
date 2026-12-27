//! Unwind tables of Windows for the functions of a `win64` object, the option `--unwind`.
//!
//! [`Unwind`] stands between the assembler and the output format. It passes everything on, collects
//! the instructions that matter for the stack and adds `.pdata` and `.xdata` at the end.
//!
//! A function starts at a global label or at the target of a `call`. The state at its start is
//! known, and it follows the instructions and the jumps. Every range of a function with the same
//! state becomes one entry without a prologue. All of them are chained to the first entry, so
//! that Windows does not take a `jmp` between two ranges for the end of the function.

mod decode;
mod state;

use crate::assemble::{Legacy, LegacyKind, OutData};
use crate::bytes::bfmt;
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::directives::Directive;
use crate::generated::opcodes::{I_RESB, I_RESZ};
use crate::generated::warnings::WARN_OTHER;
use crate::insn::Insn;
use crate::labels::LabelType;
use crate::output::{Backend, Dfmt, DirResult, Pragma, Symbol, SymbolKind};
use crate::session::Core;
use crate::srcfile::FileName;
use decode::{Op, decode};
use state::{Info, State};
use std::collections::{BTreeMap, BTreeSet, HashMap};

/// Version 1 with the flag of a chained entry.
const CHAINED: u8 = 1 | 4 << 3;

/// An instruction that matters for the stack.
struct Step {
    start: i64,
    end: i64,
    op: Op,
}

/// The instructions of a section.
#[derive(Default)]
struct Code {
    steps: Vec<Step>,
    /// The parts of the section that consist of instructions.
    runs: Vec<(i64, i64)>,
}

impl Code {
    /// The part with an instruction at this place.
    fn run(&self, offset: i64) -> Option<(i64, i64)> {
        let index = self.runs.partition_point(|run| run.0 <= offset);
        let run = self.runs.get(index.checked_sub(1)?)?;
        (offset < run.1).then_some(*run)
    }

    fn end(&self) -> i64 {
        self.runs.last().map_or(0, |run| run.1)
    }

    /// The steps from one place to another, up to the first one that never goes on.
    fn block(&self, start: i64, end: i64) -> &[Step] {
        let first = self.steps.partition_point(|step| step.start < start);
        let rest = self.steps.get(first..).unwrap_or_default();
        let rest = rest
            .get(..rest.partition_point(|step| step.start < end))
            .unwrap_or_default();
        match rest.iter().position(|step| step.op.ends()) {
            Some(last) => rest.get(..=last).unwrap_or_default(),
            None => rest,
        }
    }
}

struct Label {
    segment: i32,
    offset: i64,
    global: bool,
    name: Vec<u8>,
}

/// A place where the state may come from somewhere else than the instruction before it.
struct Point {
    offset: i64,
    /// A function starts here.
    entry: bool,
    /// Another function comes here with something on the stack.
    conflict: bool,
    state: Option<Box<State>>,
}

/// A part of a function with the same state.
struct Range {
    start: i64,
    end: i64,
    info: Info,
    /// Whether there is a `call`.
    call: bool,
}

struct Function {
    start: i64,
    end: i64,
    ranges: Vec<Range>,
    /// The function whose first entry ends the chain.
    root: usize,
}

/// The output format with unwind tables.
pub(crate) struct Unwind {
    inner: Box<dyn Backend>,
    code: BTreeMap<i32, Code>,
    labels: Vec<Label>,
    /// The linker may drop these sections, and their tables would stay.
    comdat: BTreeSet<i32>,
    /// The source has tables of its own.
    foreign: bool,
}

/// The tables before they are written.
#[derive(Default)]
struct Tables {
    /// The section with the code, the start, the end and the place in `xdata`.
    entries: Vec<(i32, i64, i64, usize)>,
    xdata: Vec<u8>,
    /// The entries at the end of chains. Each is a place in `xdata` with a number in `entries`.
    chains: Vec<(usize, usize)>,
}

impl Unwind {
    pub(crate) fn new(inner: Box<dyn Backend>) -> Unwind {
        Unwind {
            inner,
            code: BTreeMap::new(),
            labels: Vec::new(),
            comdat: BTreeSet::new(),
            foreign: false,
        }
    }

    fn write_tables(&mut self, cx: &mut Core) -> Result<(), Halt> {
        if self.foreign {
            let msg = "`--unwind' adds nothing to a file that has `.pdata' or `.xdata'";
            return cx.warn(WARN_OTHER, msg);
        }
        self.labels
            .sort_by_key(|label| (label.segment, label.offset, !label.global));
        let mut tables = Tables::default();
        for (segment, code) in &self.code {
            let first = self
                .labels
                .partition_point(|label| label.segment < *segment);
            let labels = self.labels.get(first..).unwrap_or_default();
            let count = labels.partition_point(|label| label.segment == *segment);
            let labels = labels.get(..count).unwrap_or_default();
            if self.comdat.contains(segment) {
                let msg = "`--unwind' adds nothing for the functions in a COMDAT section";
                cx.warn(WARN_OTHER, msg)?;
                continue;
            }
            let functions = analyse(cx, code, labels)?;
            tables.add(cx, *segment, &functions)?;
        }
        if tables.entries.is_empty() {
            return Ok(());
        }
        let mut bits = 64;
        let xdata = self.inner.section(cx, Some(b".xdata"), &mut bits)?;
        let mut done = 0;
        for (place, number) in &tables.chains {
            let raw = tables.xdata.get(done..*place).unwrap_or_default();
            self.raw(cx, xdata, raw)?;
            if let Some(entry) = tables.entries.get(*number) {
                self.entry(cx, xdata, xdata, entry)?;
            }
            done = *place;
        }
        let raw = tables.xdata.get(done..).unwrap_or_default();
        self.raw(cx, xdata, raw)?;
        let pdata = self.inner.section(cx, Some(b".pdata"), &mut bits)?;
        for entry in &tables.entries {
            self.entry(cx, pdata, xdata, entry)?;
        }
        Ok(())
    }

    fn raw(&mut self, cx: &mut Core, segto: i32, bytes: &[u8]) -> Result<(), Halt> {
        if bytes.is_empty() {
            return Ok(());
        }
        let data = Legacy {
            segto,
            kind: LegacyKind::Raw(bytes),
            size: bytes.len() as u64,
            address: 0,
            segment: NO_SEG,
            wrt: NO_SEG,
        };
        self.inner.output(cx, &data)
    }

    /// Writes the three addresses of an entry. The format makes them relative to the image.
    fn entry(
        &mut self,
        cx: &mut Core,
        segto: i32,
        xdata: i32,
        entry: &(i32, i64, i64, usize),
    ) -> Result<(), Halt> {
        let (code, start, end, info) = *entry;
        cx.meter.step(1);
        cx.check_budget()?;
        for (segment, address) in [(code, start), (code, end), (xdata, info as i64)] {
            let data = Legacy {
                segto,
                kind: LegacyKind::Address { signed: false },
                size: 4,
                address,
                segment,
                wrt: NO_SEG,
            };
            self.inner.output(cx, &data)?;
        }
        Ok(())
    }
}

impl Tables {
    fn add(&mut self, cx: &mut Core, segment: i32, functions: &[Function]) -> Result<(), Halt> {
        let base = self.entries.len();
        // The number of the first entry of every function.
        let mut firsts = Vec::with_capacity(functions.len());
        let mut count = base;
        for function in functions {
            firsts.push(count);
            count = count.saturating_add(function.ranges.len());
        }
        let mut known: HashMap<(usize, &Info), usize> = HashMap::new();
        for (number, function) in functions.iter().enumerate() {
            let root = firsts.get(function.root).copied().unwrap_or(base);
            for (index, range) in function.ranges.iter().enumerate() {
                cx.meter.step(1);
                cx.meter.keep(64);
                cx.check_budget()?;
                let chained = index != 0 || function.root != number;
                let place = if chained {
                    *known.entry((root, &range.info)).or_insert_with(|| {
                        let place = self.xdata.len();
                        range.info.write(CHAINED, &mut self.xdata);
                        // The entry itself is written between the bytes.
                        self.chains.push((self.xdata.len(), root));
                        place
                    })
                } else {
                    let place = self.xdata.len();
                    range.info.write(1, &mut self.xdata);
                    place
                };
                // Every entry inside of the section takes 12 bytes more.
                let before = self.chains.partition_point(|chain| chain.0 <= place);
                let place = place.saturating_add(before.saturating_mul(12));
                self.entries.push((segment, range.start, range.end, place));
            }
        }
        Ok(())
    }
}

/// The places where a state may arrive, in order.
fn find_points(code: &Code, labels: &[Label]) -> Vec<Point> {
    let mut places = BTreeMap::new();
    for label in labels {
        if code.run(label.offset).is_some() {
            *places.entry(label.offset).or_insert(false) |= label.global;
        }
    }
    for step in &code.steps {
        let (target, entry) = match step.op {
            Op::Call(Some(target)) => (target, true),
            Op::Jump { target, .. } => (target, false),
            _ => continue,
        };
        if code.run(target).is_some() {
            *places.entry(target).or_insert(false) |= entry;
        }
    }
    let point = |(offset, entry)| Point {
        offset,
        entry,
        conflict: false,
        state: entry.then(|| Box::new(State::entry())),
    };
    places.into_iter().map(point).collect()
}

/// The states of a section while they spread.
struct Flow<'a> {
    code: &'a Code,
    points: Vec<Point>,
    /// The points to look at.
    work: Vec<usize>,
    /// The states at jumps to places that only the program knows.
    indirect: BTreeMap<i64, Box<State>>,
}

impl Flow<'_> {
    /// The place of the next point, or the end of the section.
    fn next(&self, index: usize) -> i64 {
        let next = self.points.get(index.saturating_add(1));
        next.map_or_else(|| self.code.end(), |point| point.offset)
    }

    fn arrive(&mut self, index: usize, state: &State) {
        let Some(point) = self.points.get_mut(index) else {
            return;
        };
        if point.entry {
            point.conflict |= state.uses_stack();
            return;
        }
        let changed = match &mut point.state {
            Some(known) => known.merge(state),
            None => {
                point.state = Some(Box::new(state.clone()));
                true
            }
        };
        if changed {
            self.work.push(index);
        }
    }

    /// Follows the states until nothing changes.
    fn spread(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let code = self.code;
        while let Some(index) = self.work.pop() {
            let end = self.next(index);
            let Some(point) = self.points.get(index) else {
                continue;
            };
            let (start, Some(state)) = (point.offset, &point.state) else {
                continue;
            };
            let mut state = state.as_ref().clone();
            let steps = code.block(start, end);
            cx.meter
                .step(steps.len().saturating_mul(4).saturating_add(8));
            cx.check_budget()?;
            for step in steps {
                match step.op {
                    Op::Jump { target, .. } => {
                        let found = self
                            .points
                            .binary_search_by_key(&target, |point| point.offset);
                        if let Ok(found) = found {
                            self.arrive(found, &state);
                        }
                    }
                    Op::Indirect => {
                        self.indirect.insert(step.start, Box::new(state.clone()));
                    }
                    _ => {}
                }
                state.apply(step.op, step.end);
            }
            let last = steps.last();
            // Bytes that are not instructions may stand between two functions, and so may a call
            // that never returns.
            let falls = !last.is_some_and(|step| step.op.ends());
            let entry = self.points.get(index.saturating_add(1));
            let apart = entry.is_some_and(|point| point.entry)
                && (last.is_some_and(|step| step.end == end && matches!(step.op, Op::Call(_)))
                    || code.run(end.saturating_sub(1)).is_none());
            if falls && !apart {
                self.arrive(index.saturating_add(1), &state);
            }
        }
        Ok(())
    }

    /// The state for a label that no jump and no instruction leads to. The address of the label
    /// went into a register, so an indirect jump of the same function comes here.
    fn guess(&self, function: i64, offset: i64, end: i64) -> Box<State> {
        let before = self.indirect.range(function..offset).next_back();
        let found = before.or_else(|| self.indirect.range(offset..end.max(offset)).next());
        found.map_or_else(|| Box::new(State::entry()), |(_, state)| state.clone())
    }
}

/// Finds the functions that need tables, and warns about those with a stack that is not clear.
fn analyse(cx: &mut Core, code: &Code, labels: &[Label]) -> Result<Vec<Function>, Halt> {
    let points = find_points(code, labels);
    let size = std::mem::size_of::<State>().saturating_add(64);
    cx.meter.keep(points.len().saturating_mul(size));
    cx.check_budget()?;
    let entries: Vec<usize> = points
        .iter()
        .enumerate()
        .filter(|(_, point)| point.entry)
        .map(|(index, _)| index)
        .collect();
    let mut flow = Flow {
        code,
        points,
        work: entries.iter().rev().copied().collect(),
        indirect: BTreeMap::new(),
    };
    flow.spread(cx)?;
    let count = flow.points.len();
    // Each function with the points before the next one.
    let bounds = |number: usize| {
        let first = entries.get(number).copied().unwrap_or(count);
        let next = entries.get(number.saturating_add(1)).copied();
        first..next.unwrap_or(count)
    };
    let end_of = |flow: &Flow, points: &std::ops::Range<usize>| {
        let next = flow.points.get(points.end);
        next.map_or_else(|| code.end(), |point| point.offset)
    };
    for number in 0..entries.len() {
        let points = bounds(number);
        let end = end_of(&flow, &points);
        let start = flow
            .points
            .get(points.start)
            .map_or(0, |point| point.offset);
        for index in points {
            let Some(point) = flow.points.get(index) else {
                continue;
            };
            if point.state.is_none() {
                let state = flow.guess(start, point.offset, end);
                if let Some(point) = flow.points.get_mut(index) {
                    point.state = Some(state);
                }
                flow.work.push(index);
                flow.spread(cx)?;
            }
        }
    }

    let mut functions: Vec<Function> = Vec::new();
    let mut jumps = Vec::new();
    for number in 0..entries.len() {
        let points = bounds(number);
        let end = end_of(&flow, &points);
        let Some(first) = flow.points.get(points.start) else {
            continue;
        };
        let start = first.offset;
        let ranges = if first.conflict {
            None
        } else {
            find_ranges(cx, &flow, points)?
        };
        let Some(ranges) = ranges else {
            let found = labels.partition_point(|label| label.offset < start);
            let label = labels.get(found).filter(|label| label.offset == start);
            let name = label.map_or(b"?".as_slice(), |label| &label.name);
            let msg = bfmt!(
                "no unwind information for `",
                name,
                "', its stack is not clear"
            );
            cx.warn(WARN_OTHER, msg)?;
            continue;
        };
        let (first, last) = (
            code.steps.partition_point(|step| step.start < start),
            code.steps.partition_point(|step| step.start < end),
        );
        if ranges.is_empty() {
            continue;
        }
        let root = functions.len();
        for step in code.steps.get(first..last).unwrap_or_default() {
            if let Op::Jump { target, always } = step.op {
                if always && !(start..end).contains(&target) {
                    jumps.push((root, target));
                }
            }
        }
        functions.push(Function {
            start,
            end,
            ranges,
            root,
        });
    }
    join_chains(&mut functions, &jumps);
    Ok(functions)
}

/// Gives the functions one chain when there is a jump into the middle of one from another.
fn join_chains(functions: &mut [Function], jumps: &[(usize, i64)]) {
    fn root(functions: &mut [Function], mut number: usize) -> usize {
        while let Some(next) = functions.get(number).map(|function| function.root) {
            if next == number {
                break;
            }
            let after = functions.get(next).map_or(next, |function| function.root);
            if let Some(function) = functions.get_mut(number) {
                function.root = after;
            }
            number = next;
        }
        number
    }
    for (from, target) in jumps {
        let found = functions.partition_point(|function| function.start <= *target);
        let Some(to) = found.checked_sub(1) else {
            continue;
        };
        let inside = functions.get(to);
        if inside.is_some_and(|function| function.start != *target && *target < function.end) {
            let (one, two) = (root(functions, *from), root(functions, to));
            if let Some(function) = functions.get_mut(one.max(two)) {
                function.root = one.min(two);
            }
        }
    }
    for number in 0..functions.len() {
        let root = root(functions, number);
        if let Some(function) = functions.get_mut(number) {
            function.root = root;
        }
    }
}

/// Splits a function into ranges with the same state. The list is empty for a function that needs
/// no tables. There is no list when the state is not clear somewhere.
fn find_ranges(
    cx: &mut Core,
    flow: &Flow,
    points: std::ops::Range<usize>,
) -> Result<Option<Vec<Range>>, Halt> {
    let mut ranges: Vec<Range> = Vec::new();
    for index in points {
        let Some(point) = flow.points.get(index) else {
            continue;
        };
        let Some(state) = &point.state else {
            continue;
        };
        let mut state = state.as_ref().clone();
        let end = flow.next(index);
        let steps = flow.code.block(point.offset, end);
        cx.meter
            .step(steps.len().saturating_mul(4).saturating_add(8));
        cx.check_budget()?;
        let mut place = point.offset;
        let mut call = false;
        for step in steps {
            call |= matches!(step.op, Op::Call(_));
            let last = step.op.ends();
            if !last && !step.op.moves(&state) {
                state.apply(step.op, step.end);
                continue;
            }
            let Some(info) = state.describe() else {
                return Ok(None);
            };
            add_range(&mut ranges, place, step.end, info, call);
            state.apply(step.op, step.end);
            (place, call) = (step.end, false);
        }
        if !steps.last().is_some_and(|step| step.op.ends()) && place < end {
            let Some(info) = state.describe() else {
                return Ok(None);
            };
            add_range(&mut ranges, place, end, info, call);
        }
    }
    if ranges
        .iter()
        .all(|range| range.info.is_empty() && !range.call)
    {
        return Ok(Some(Vec::new()));
    }
    // The first entry is the end of the chain, and the others need something to say.
    let mut first = true;
    ranges.retain(|range| std::mem::take(&mut first) || range.call || !range.info.is_empty());
    cx.meter.keep(ranges.len().saturating_mul(64));
    Ok(Some(ranges))
}

fn add_range(ranges: &mut Vec<Range>, start: i64, end: i64, info: Info, call: bool) {
    if let Some(last) = ranges.last_mut() {
        if last.end == start && last.info == info {
            last.end = end;
            last.call |= call;
            return;
        }
    }
    ranges.push(Range {
        start,
        end,
        info,
        call,
    });
}

impl Backend for Unwind {
    fn init(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.inner.init(cx)
    }

    fn debug_init(&mut self, cx: &mut Core, dfmt: &Dfmt) -> Result<(), Halt> {
        self.inner.debug_init(cx, dfmt)
    }

    fn linenum(
        &mut self,
        cx: &mut Core,
        file: FileName,
        line: i32,
        segment: i32,
    ) -> Result<(), Halt> {
        self.inner.linenum(cx, file, line, segment)
    }

    fn debug_deflabel(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        self.inner.debug_deflabel(cx, symbol)
    }

    fn debug_typevalue(&mut self, cx: &mut Core, info: u32) {
        self.inner.debug_typevalue(cx, info);
    }

    fn reset(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.code.clear();
        self.inner.reset(cx)
    }

    /// The labels arrive once, before the last pass.
    fn symdef(&mut self, cx: &mut Core, symbol: &Symbol) -> Result<(), Halt> {
        let global = symbol.kind == SymbolKind::Global;
        if (global || symbol.kind == SymbolKind::Local) && symbol.segment != NO_SEG {
            cx.meter.keep(symbol.name.len().saturating_add(64));
            self.labels.push(Label {
                segment: symbol.segment,
                offset: symbol.offset,
                global,
                name: symbol.name.clone(),
            });
        }
        self.inner.symdef(cx, symbol)
    }

    fn insn(&mut self, cx: &mut Core, insn: &Insn, segment: i32, start: i64, end: i64) {
        if insn.bits != 64 || (insn.opcode >= I_RESB && insn.opcode <= I_RESZ) {
            return;
        }
        let code = self.code.entry(segment).or_default();
        match code.runs.last_mut() {
            Some(run) if run.1 == start => run.1 = end,
            _ => code.runs.push((start, end)),
        }
        if let Some(op) = decode(insn, segment, end) {
            cx.meter.keep(std::mem::size_of::<Step>());
            code.steps.push(Step { start, end, op });
        }
    }

    fn output_data(&mut self, cx: &mut Core, data: &OutData, bytes: &[u8]) -> Result<(), Halt> {
        self.inner.output_data(cx, data, bytes)
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        self.inner.output(cx, data)
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        let segment = self.inner.section(cx, name, bits)?;
        let mut words = name
            .unwrap_or_default()
            .split(u8::is_ascii_whitespace)
            .filter(|word| !word.is_empty());
        let section = words.next().unwrap_or_default();
        self.foreign |= section.starts_with(b".pdata") || section.starts_with(b".xdata");
        let comdat = |word: &[u8]| {
            let start = word.get(..7);
            start.is_some_and(|start| start.eq_ignore_ascii_case(b"comdat="))
        };
        if words.any(comdat) {
            self.comdat.insert(segment);
        }
        Ok(segment)
    }

    fn herelabel(
        &mut self,
        cx: &mut Core,
        name: &[u8],
        kind: LabelType,
        segment: i32,
        subsection: &mut i32,
    ) -> (i32, bool) {
        self.inner.herelabel(cx, name, kind, segment, subsection)
    }

    fn sectalign(&mut self, cx: &mut Core, segment: i32, align: u32) -> Result<(), Halt> {
        self.inner.sectalign(cx, segment, align)
    }

    fn segbase(&mut self, cx: &mut Core, segment: i32) -> Result<i32, Halt> {
        self.inner.segbase(cx, segment)
    }

    fn directive(
        &mut self,
        cx: &mut Core,
        directive: Directive,
        value: Option<&[u8]>,
    ) -> Result<DirResult, Halt> {
        self.inner.directive(cx, directive, value)
    }

    fn pragma_names(&self) -> &'static [&'static str] {
        self.inner.pragma_names()
    }

    fn pragma(
        &mut self,
        cx: &mut Core,
        name: Option<&'static str>,
        pragma: &Pragma,
    ) -> Result<DirResult, Halt> {
        self.inner.pragma(cx, name, pragma)
    }

    fn cleanup(&mut self, cx: &mut Core) -> Result<(), Halt> {
        self.write_tables(cx)?;
        self.inner.cleanup(cx)
    }
}
