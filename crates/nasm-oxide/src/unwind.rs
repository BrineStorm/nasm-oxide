//! Unwind tables for the functions of a `win64` or an `elf64` object, the option `--unwind`.
//!
//! [`Unwind`] stands between the assembler and the output format. It passes everything on, collects
//! the instructions that matter for the stack and adds `.pdata` and `.xdata` at the end, or
//! `.eh_frame` for `elf64`.
//!
//! A function starts at a global label or at the target of a `call`. The state at its start is
//! known, and it follows the instructions, the jumps and the addresses of labels in registers.
//! On Windows every range of a function with the same state becomes one entry without a prologue.
//! All of them are chained to the first entry, so that Windows does not take a `jmp` between two
//! ranges for the end of the function. In `.eh_frame` every range is a row of its function.

mod back;
mod bytes;
mod decode;
mod frames;
mod state;

use crate::assemble::{Legacy, LegacyKind, OutData, OutKind};
use crate::bytes::{bfmt, is_space};
use crate::error::Halt;
use crate::exprlib::NO_SEG;
use crate::generated::directives::Directive;
use crate::generated::opcodes::{I_RESB, I_RESZ};
use crate::generated::warnings::WARN_OTHER;
use crate::insn::Insn;
use crate::labels::LabelType;
use crate::output::{Backend, Dfmt, DirResult, Pragma, Symbol, SymbolKind};
use crate::session::Core;
use crate::sign::Sign;
use crate::srcfile::FileName;
use crate::x86::opflags::IMMEDIATE;
use crate::x86::tables::Template;
use back::{Back, differs, table};
use bytes::Bytes;
pub(crate) use decode::Abi;
use decode::{Op, RSP, Target, bit, decode, trace};
use frames::{Frames, Row};
use state::{Groups, Info, Labels, State};
use std::collections::{BTreeMap, BTreeSet, HashMap};

/// Version 1 with the flag of a chained entry.
const CHAINED: u8 = 1 | 4 << 3;

/// An instruction that matters for the stack.
struct Step {
    start: i64,
    end: i64,
    op: Op,
}

/// Instructions without an effect, such as those before an aligned label.
struct Space {
    start: i64,
    end: i64,
}

/// The instructions of a section.
#[derive(Default)]
struct Code {
    steps: Vec<Step>,
    /// The parts of the section that consist of instructions.
    runs: Vec<(i64, i64)>,
    /// The parts that consist of instructions such as `nop`.
    spaces: Vec<Space>,
    /// The parts of those that consist of `int3`.
    stops: Vec<(i64, i64)>,
    /// Bytes that the source writes as data, up to the next instruction.
    bytes: Option<Bytes>,
}

impl Code {
    /// The part with an instruction at this place.
    fn run(&self, offset: i64) -> Option<(i64, i64)> {
        let index = self.runs.partition_point(|run| run.0 <= offset);
        let run = self.runs.get(index.checked_sub(1)?)?;
        (offset < run.1).then_some(*run)
    }

    /// Whether an instruction starts at this place.
    fn is_code(&self, offset: i64) -> bool {
        let step = self.steps.partition_point(|step| step.end <= offset);
        let inside = |step: &Step| step.start < offset;
        self.run(offset).is_some() && !self.steps.get(step).is_some_and(inside)
    }

    fn is_data(&self, offset: i64) -> bool {
        let step = self.steps.partition_point(|step| step.end <= offset);
        let step = self.steps.get(step);
        step.is_some_and(|step| step.start <= offset && matches!(step.op, Op::Data))
    }

    /// Whether something else than data stands between two places.
    fn has_steps(&self, start: i64, end: i64) -> bool {
        let first = self.steps.partition_point(|step| step.end <= start);
        let steps = self.steps.get(first..).unwrap_or_default().iter();
        // Data is in one piece, so the search ends soon.
        let mut steps = steps.take_while(|step| step.start < end);
        steps.any(|step| !matches!(step.op, Op::Data))
    }

    /// Whether a part of the section is nothing but space next to data. Long space may start with a
    /// jump over the rest, which may be data in the source.
    fn is_filler(&self, run: (i64, i64)) -> bool {
        let step = self.steps.partition_point(|step| step.start < run.0);
        let over = |step: &&Step| match step.op {
            Op::Jump { target, .. } => {
                step.start == run.0 && target >= run.1 && !self.is_code(target)
            }
            _ => false,
        };
        let start = self.steps.get(step).filter(over);
        let start = start.map_or(run.0, |step| step.end);
        let space = self.space(run.1);
        let empty = start >= run.1 || space.is_some_and(|space| space.start <= start);
        empty && (self.is_data(run.0.saturating_sub(1)) || self.is_data(run.1))
    }

    fn end(&self) -> i64 {
        let run = self.runs.last().map_or(0, |run| run.1);
        self.steps.last().map_or(run, |step| step.end.max(run))
    }

    /// The steps from one place to another, up to the first one that never goes on.
    fn block(&self, start: i64, end: i64) -> &[Step] {
        let first = self.steps.partition_point(|step| step.end <= start);
        let rest = self.steps.get(first..).unwrap_or_default();
        let rest = rest
            .get(..rest.partition_point(|step| step.start < end))
            .unwrap_or_default();
        match rest.iter().position(|step| step.op.ends()) {
            Some(last) => rest.get(..=last).unwrap_or_default(),
            None => rest,
        }
    }

    fn add_run(&mut self, start: i64, end: i64) {
        match self.runs.last_mut() {
            Some(run) if run.1 == start => run.1 = end,
            _ => self.runs.push((start, end)),
        }
    }

    fn add_space(&mut self, cx: &mut Core, start: i64, end: i64, stop: bool) {
        match self.spaces.last_mut() {
            Some(space) if space.end == start => space.end = end,
            _ => {
                cx.meter.keep(std::mem::size_of::<Space>());
                self.spaces.push(Space { start, end });
            }
        }
        if stop {
            match self.stops.last_mut() {
                Some(last) if last.1 == start => last.1 = end,
                _ => {
                    cx.meter.keep(16);
                    self.stops.push((start, end));
                }
            }
        }
    }

    /// Whether a function may end before this place, although the last instruction goes on. There
    /// is an `int3` or a call that never returns, and maybe some space after it.
    fn may_end(&self, place: i64) -> bool {
        let end = self.space(place).map_or(place, |space| space.start);
        let step = self.steps.partition_point(|step| step.end < end);
        let step = self.steps.get(step).filter(|step| step.end == end);
        self.stops(place) || step.is_some_and(|step| matches!(step.op, Op::Call(_)))
    }

    /// Whether there is an `int3` before this place, with only space after it.
    fn stops(&self, place: i64) -> bool {
        self.stops_after(i64::MIN, place)
    }

    /// The same for an `int3` that does not stand before `start`.
    fn stops_after(&self, start: i64, place: i64) -> bool {
        let Some(space) = self.space(place) else {
            return false;
        };
        let stop = self.stops.partition_point(|stop| stop.0 < place);
        let stop = stop.checked_sub(1).and_then(|stop| self.stops.get(stop));
        stop.is_some_and(|stop| stop.1 > start.max(space.start))
    }

    /// The space before this place. The code after it may start with a `nop` as well.
    fn space(&self, place: i64) -> Option<&Space> {
        let space = self.spaces.partition_point(|space| space.end < place);
        self.spaces.get(space).filter(|space| space.start < place)
    }

    fn add_step(&mut self, cx: &mut Core, start: i64, end: i64, op: Op) {
        if let (Op::Data, Some(last)) = (op, self.steps.last_mut()) {
            if matches!(last.op, Op::Data) && last.end == start {
                last.end = end;
                return;
            }
        }
        cx.meter.keep(std::mem::size_of::<Step>());
        self.steps.push(Step { start, end, op });
    }

    /// Decides what the last bytes are. An instruction may follow at `next`.
    fn end_bytes(&mut self, cx: &mut Core, next: Option<i64>) {
        if let Some(bytes) = self.bytes.take() {
            if bytes.are_code(next) {
                self.add_run(bytes.start, bytes.end);
                if bytes.are_whole() {
                    self.add_space(cx, bytes.start, bytes.end, bytes.stop);
                }
            } else {
                self.add_step(cx, bytes.start, bytes.end, Op::Data);
            }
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
    /// There are several when the code comes here with different tops of the stack.
    states: Vec<State>,
}

/// What to tell about a range.
#[derive(Debug, PartialEq, Eq)]
enum Table {
    /// The one of Windows.
    Codes(Info),
    /// The one of `.eh_frame`.
    Row(Row),
}

/// A part of a function with the same state.
struct Range {
    start: i64,
    end: i64,
    info: Table,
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
    abi: Abi,
    code: BTreeMap<i32, Code>,
    labels: Vec<Label>,
    /// The linker may drop these sections, and their tables would stay.
    comdat: BTreeSet<i32>,
    /// The code in these sections is a piece of a function from other files.
    pieces: BTreeSet<i32>,
    /// The source has tables of its own.
    foreign: bool,
}

/// The section with the code, the start, the end and the place in `xdata`.
type Entry = (i32, i64, i64, usize);

/// The tables before they are written.
#[derive(Default)]
struct Tables {
    entries: Vec<Entry>,
    xdata: Vec<u8>,
    /// The entries at the end of chains, each with its place in `xdata`.
    chains: Vec<(usize, Entry)>,
}

impl Unwind {
    pub(crate) fn new(inner: Box<dyn Backend>, abi: Abi) -> Unwind {
        Unwind {
            inner,
            abi,
            code: BTreeMap::new(),
            labels: Vec::new(),
            comdat: BTreeSet::new(),
            pieces: BTreeSet::new(),
            foreign: false,
        }
    }

    /// Finds the functions of every section, with the texts of warnings.
    fn functions(&self, cx: &mut Core) -> Result<Vec<Found>, Halt> {
        let mut outside = Outside::default();
        for code in self.code.values() {
            cx.meter.step(code.steps.len());
            cx.check_budget()?;
            for step in &code.steps {
                if let Op::Call(Target::Outside(segment, target)) = step.op {
                    outside.called.insert((segment, target));
                }
            }
        }
        loop {
            let count = outside.len();
            let mut found = Vec::new();
            for (segment, code) in &self.code {
                if self.comdat.contains(segment) {
                    continue;
                }
                let start = |segment| self.labels.partition_point(|label| label.segment < segment);
                let labels = start(*segment)..start(segment.saturating_add(1));
                let labels = self.labels.get(labels).unwrap_or_default();
                let mut warnings = Vec::new();
                let place = Place {
                    abi: self.abi,
                    segment: *segment,
                    piece: self.pieces.contains(segment),
                };
                let functions = analyse(cx, code, place, labels, &mut outside, &mut warnings)?;
                found.push((*segment, functions, warnings));
            }
            // A jump from one section to another may change what is known about the other one.
            if count == outside.len() {
                return Ok(found);
            }
        }
    }

    fn write_tables(&mut self, cx: &mut Core) -> Result<(), Halt> {
        if self.foreign {
            let msg = match self.abi {
                Abi::Windows => "`--unwind' adds nothing to a file that has `.pdata' or `.xdata'",
                Abi::SystemV => "`--unwind' adds nothing to a file that has `.eh_frame'",
            };
            return cx.warn(WARN_OTHER, msg);
        }
        // The space before aligned data consists of instructions too.
        let inner = &self.inner;
        self.code.retain(|segment, _| inner.is_code(*segment));
        self.labels
            .sort_by_key(|label| (label.segment, label.offset, !label.global));
        for code in self.code.values_mut() {
            code.end_bytes(cx, None);
        }
        let comdat = |segment| {
            let code = self.code.get(segment);
            code.is_some_and(|code| !code.runs.is_empty())
        };
        for _ in self.comdat.iter().filter(|segment| comdat(segment)) {
            let msg = "`--unwind' adds nothing for the functions in a COMDAT section";
            cx.warn(WARN_OTHER, msg)?;
        }
        let mut found = self.functions(cx)?;
        for warning in found.iter_mut().flat_map(|found| found.2.drain(..)) {
            cx.warn(WARN_OTHER, warning)?;
        }
        if self.abi == Abi::SystemV {
            return self.write_frames(cx, &found);
        }
        let mut tables = Tables::default();
        for (segment, functions, _) in &found {
            tables.add(cx, *segment, functions);
            cx.check_budget()?;
        }
        if tables.entries.is_empty() {
            return Ok(());
        }
        let mut bits = 64;
        let xdata = self.inner.section(cx, Some(b".xdata"), &mut bits)?;
        let mut done = 0;
        for (place, entry) in &tables.chains {
            let raw = tables.xdata.get(done..*place).unwrap_or_default();
            self.raw(cx, xdata, raw)?;
            self.entry(cx, xdata, xdata, entry)?;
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

    /// Writes `.eh_frame`.
    fn write_frames(&mut self, cx: &mut Core, found: &[Found]) -> Result<(), Halt> {
        let mut frames = Frames::default();
        for (segment, functions, _) in found {
            for function in functions {
                cx.meter.step(function.ranges.len().saturating_add(1));
                cx.meter
                    .keep(function.ranges.len().saturating_mul(16).saturating_add(64));
                cx.check_budget()?;
                let place = (*segment, function.start);
                let place_of = |label: &Label| (label.segment, label.offset);
                let first = self.labels.partition_point(|label| place_of(label) < place);
                let labels = self.labels.get(first..).unwrap_or_default().iter();
                let mut labels = labels.take_while(|label| place_of(label) == place);
                let outermost = labels.any(|label| label.name == b"_start");
                frames.add(*segment, function, outermost);
            }
        }
        if frames.data.is_empty() {
            return Ok(());
        }
        let mut bits = 64;
        let name = b".eh_frame progbits alloc noexec nowrite align=8";
        let segto = self.inner.section(cx, Some(name), &mut bits)?;
        let mut done = 0;
        for (place, segment, address) in &frames.addresses {
            let raw = frames.data.get(done..*place).unwrap_or_default();
            self.raw(cx, segto, raw)?;
            let data = Legacy {
                segto,
                kind: LegacyKind::Relative { distance: 0 },
                size: 4,
                address: *address,
                segment: *segment,
                wrt: NO_SEG,
            };
            self.inner.output(cx, &data)?;
            cx.meter.step(1);
            cx.check_budget()?;
            done = place.saturating_add(4);
        }
        self.raw(cx, segto, frames.data.get(done..).unwrap_or_default())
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
    fn entry(&mut self, cx: &mut Core, segto: i32, xdata: i32, entry: &Entry) -> Result<(), Halt> {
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
    /// Adds a table and returns its place. Every entry before it takes 12 bytes more.
    fn write(&mut self, info: &Info, version: u8) -> usize {
        let place = self.xdata.len();
        info.write(version, &mut self.xdata);
        place.saturating_add(self.chains.len().saturating_mul(12))
    }

    fn add(&mut self, cx: &mut Core, segment: i32, functions: &[Function]) {
        // Windows undoes the codes of the whole chain, so the entry at its end has none.
        let mut roots: HashMap<usize, Entry> = HashMap::new();
        let mut known: HashMap<(usize, &Info), usize> = HashMap::new();
        for (number, function) in functions.iter().enumerate() {
            for (index, range) in function.ranges.iter().enumerate() {
                cx.meter.step(1);
                cx.meter.keep(64);
                let Table::Codes(info) = &range.info else {
                    continue;
                };
                let first = index == 0 && function.root == number;
                if first {
                    let place = self.write(&Info::default(), 1);
                    // A `jmp` to the start of this entry is the end of a function for Windows, so
                    // it is the real start.
                    roots.insert(number, (segment, function.start, range.end, place));
                    if info.is_empty() {
                        self.entries.push((segment, range.start, range.end, place));
                        continue;
                    }
                }
                // The root is the first one of its functions.
                let Some(root) = roots.get(&function.root) else {
                    continue;
                };
                let place = match known.get(&(function.root, info)) {
                    Some(place) => *place,
                    None => {
                        let place = self.write(info, CHAINED);
                        // The entry itself is written between the bytes.
                        self.chains.push((self.xdata.len(), *root));
                        known.insert((function.root, info), place);
                        place
                    }
                };
                self.entries.push((segment, range.start, range.end, place));
            }
        }
    }
}

/// The most states to follow from one place.
const MOST_STATES: usize = 16;
/// The most times to start again with better entries.
const MOST_ROUNDS: usize = 8;

/// The functions of a section, with the texts of warnings.
type Found = (i32, Vec<Function>, Vec<Vec<u8>>);

/// Places that code in other sections goes to.
#[derive(Default)]
struct Outside {
    called: BTreeSet<(i32, i64)>,
    /// There is a jump to these places with something on the stack.
    unclear: BTreeSet<(i32, i64)>,
}

impl Outside {
    fn len(&self) -> usize {
        self.called.len().saturating_add(self.unclear.len())
    }
}

/// A section to look at.
#[derive(Clone, Copy)]
struct Place {
    abi: Abi,
    segment: i32,
    /// The code at its start continues a function from another file.
    piece: bool,
}

/// What is known about the places where functions start.
#[derive(Default)]
struct Entries {
    /// There is a `call` to these places.
    called: BTreeSet<i64>,
    /// These global labels are in the middle of a function.
    inner: BTreeSet<i64>,
    /// A function in another section comes here with something on the stack.
    unclear: BTreeSet<i64>,
    /// The general registers that a call of a place may change.
    changes: BTreeMap<i64, u16>,
    /// Those that a call of any other place in the section may change, apart from the usual ones.
    lost: u16,
    /// The code before these labels ends there with an `int3`.
    ended: BTreeSet<i64>,
}

/// The places where a state may arrive, in order.
fn find_points(from: Place, code: &Code, labels: &[Label], entries: &Entries) -> Vec<Point> {
    let abi = from.abi;
    let mut places = BTreeMap::new();
    let first = code.runs.first().copied();
    // The space before aligned data is no function.
    let first = first.filter(|run| !from.piece && !code.is_filler(*run));
    let mut first = first.map(|run| run.0);
    for label in labels {
        let offset = label.offset;
        let is_code = code.is_code(offset);
        // A function may start with an instruction that the source writes as data. A table has
        // nothing else than data up to the next label.
        let starts = |end| code.is_data(offset) && code.has_steps(offset, end);
        let next = || {
            let next = labels.partition_point(|other| other.offset <= offset);
            let next = labels.get(next);
            next.map_or_else(|| code.end(), |label| label.offset)
        };
        if is_code || label.global && starts(next()) {
            let entry = label.global && !entries.inner.contains(&offset);
            *places.entry(offset).or_insert(false) |= entry;
            // The code at the start of a section has a caller, even without a global label.
            first = first.filter(|first| !entry || offset > *first);
        }
    }
    let target_of = |step: &Step| match step.op {
        Op::Jump { target, .. } => Some(target),
        _ => None,
    };
    let is_place = |place: &i64| code.is_code(*place) || code.is_data(*place);
    for target in code.steps.iter().filter_map(target_of).filter(is_place) {
        places.entry(target).or_insert(false);
    }
    let called = entries.called.iter().chain(&entries.unclear);
    for place in called.copied().filter(is_place).chain(first) {
        places.insert(place, true);
    }
    let point = |(offset, entry)| Point {
        offset,
        entry,
        states: match (entry, entries.unclear.contains(&offset)) {
            (false, _) => Vec::new(),
            (true, false) => vec![State::entry(abi)],
            (true, true) => vec![State::entry(abi), State::unknown(abi)],
        },
    };
    places.into_iter().map(point).collect()
}

/// The states of a section while they spread.
struct Flow<'a> {
    abi: Abi,
    code: &'a Code,
    entries: &'a Entries,
    /// The global labels where functions start, in order.
    globals: Vec<i64>,
    points: Vec<Point>,
    /// The points to look at, with the numbers of their states.
    work: Vec<(usize, usize)>,
    groups: Groups,
    /// The labels that a jump or a `call` takes from a register, for every such place and state.
    taken: BTreeMap<(i64, usize), Option<Labels>>,
    /// The states at jumps to places that only the program knows, and at jumps to other functions.
    leaving: BTreeMap<(i64, usize), State>,
    /// The states after an `int3` at the end of a point, for the label that follows. The first value
    /// is true for labels that turned out to be the end of the code before them. The numbers are that
    /// of the label and that of the state.
    stopped: BTreeMap<(bool, usize, usize), State>,
    /// The labels after an `int3` that nothing else led to, so the code before them goes on.
    resumed: BTreeSet<usize>,
    /// Those of them that have something to do with another stack as well.
    ended: BTreeSet<i64>,
    /// The places in other sections that jumps go to, and whether something is on the stack.
    outside: BTreeSet<(i32, i64, bool)>,
    /// Global labels that the instruction before them goes on to with something on the stack.
    inner: BTreeSet<i64>,
    /// The registers that the caller does not get back at the ends of the code after a point.
    lost: BTreeMap<usize, u16>,
    /// The points that got the states of a jump to an unknown place, with the place of the jump.
    guessed: BTreeSet<(i64, usize)>,
    /// Guesses that lead to a `ret` without the return address at the top of the stack.
    wrong: BTreeSet<usize>,
    /// Pairs of guesses that lead to the same place with the same stack.
    joined: BTreeSet<(usize, usize)>,
}

impl Flow<'_> {
    fn find(&self, offset: i64) -> Option<usize> {
        let found = self
            .points
            .binary_search_by_key(&offset, |point| point.offset);
        found.ok()
    }

    /// The place of the next point, or the end of the section.
    fn next(&self, index: usize) -> i64 {
        let next = self.points.get(index.saturating_add(1));
        next.map_or_else(|| self.code.end(), |point| point.offset)
    }

    fn arrive(&mut self, index: usize, state: &State) {
        if self.resumed.contains(&index) {
            self.compare(index, state);
        }
        let Some(point) = self.points.get_mut(index) else {
            return;
        };
        if point.entry && !state.may_use_stack() {
            self.enter(index, state);
            return;
        }
        let same = point.states.iter().position(|known| known.same_top(state));
        let count = point.states.len();
        let number = match same {
            Some(number) => number,
            None if count < MOST_STATES => {
                self.groups.bytes = self.groups.bytes.saturating_add(state.size());
                point.states.push(state.clone());
                self.work.push((index, count));
                return;
            }
            None => count.saturating_sub(1),
        };
        let known = point.states.get_mut(number);
        let guesses = known.as_ref().map(|known| (known.guess, state.guess));
        if let Some((Some(one), Some(two))) = guesses {
            if one != two && self.joined.insert((one, two)) {
                self.groups.bytes = self.groups.bytes.saturating_add(32);
            }
        }
        let Some(known) = known else {
            return;
        };
        if known.merge(state, &mut self.groups) {
            self.work.push((index, number));
        }
    }

    /// A function gets the addresses of labels in registers from its caller.
    fn enter(&mut self, index: usize, state: &State) {
        let point = self.points.get_mut(index).filter(|point| point.entry);
        let known = point.and_then(|point| point.states.first_mut());
        if known.is_some_and(|known| known.receive(state, &mut self.groups)) {
            self.work.push((index, 0));
        }
    }

    /// The general registers that a call may change.
    fn call(&self, target: Target, state: &State) -> u16 {
        let volatile = self.abi.volatile();
        let others = volatile | self.entries.lost;
        let one = |place| {
            let changes = self.entries.changes.get(&place);
            changes.copied().unwrap_or(others)
        };
        match target {
            Target::Place(place) => one(place),
            Target::Register(register) => {
                let label = state.label(Some(register));
                let members = label.map(|label| self.groups.members(label));
                let changes = members.map(|places| places.into_iter().map(one));
                changes.map_or(volatile, |changes| changes.fold(0, |all, one| all | one))
            }
            Target::Outside(..) | Target::Unknown => volatile,
        }
    }

    /// Goes over an instruction.
    fn apply(&self, state: &mut State, step: &Step) {
        if let Op::Call(target) = step.op {
            state.call(self.call(target, state));
        }
        state.apply(step.op, step.end);
    }

    /// Follows the states until nothing changes.
    fn spread(&mut self, cx: &mut Core) -> Result<(), Halt> {
        while let Some((index, number)) = self.work.pop() {
            self.follow(cx, index, number)?;
            cx.meter.step(std::mem::take(&mut self.groups.steps));
            cx.meter.keep(std::mem::take(&mut self.groups.bytes));
        }
        Ok(())
    }

    /// Arrives at every one of these labels. Returns false if there is no code at any of them.
    fn arrive_group(&mut self, cx: &mut Core, label: Labels, state: &State) -> Result<bool, Halt> {
        let mut found = false;
        for target in self.members(cx, label)? {
            if let Some(index) = self.find(target) {
                self.arrive(index, state);
                found = true;
            }
        }
        Ok(found)
    }

    fn members(&self, cx: &mut Core, label: Labels) -> Result<Vec<i64>, Halt> {
        let members = self.groups.members(label);
        cx.meter.step(members.len().saturating_add(8));
        cx.check_budget()?;
        Ok(members)
    }

    /// Goes from a point to the next one with one of its states.
    fn follow(&mut self, cx: &mut Core, index: usize, number: usize) -> Result<(), Halt> {
        let (code, entries) = (self.code, self.entries);
        let end = self.next(index);
        let Some(point) = self.points.get(index) else {
            return Ok(());
        };
        let (start, Some(state)) = (point.offset, point.states.get(number)) else {
            return Ok(());
        };
        let mut state = state.clone();
        let steps = code.block(start, end);
        cx.meter
            .step(steps.len().saturating_mul(4).saturating_add(8));
        cx.check_budget()?;
        for step in steps {
            let place = (step.start, number);
            match step.op {
                Op::Jump { target, always, .. } => {
                    state.apply(step.op, step.end);
                    if let Some(found) = self.find(target) {
                        self.arrive(found, &state);
                        self.give_back(index, Some(found), &state);
                    }
                    if always {
                        self.leave(cx, place, &state);
                    }
                }
                Op::Outside {
                    segment,
                    target,
                    always,
                } => {
                    let used = state.may_use_stack();
                    self.outside.insert((segment, target, used));
                    self.give_back(index, None, &state);
                    // The other code may come back to a label with this stack.
                    if always && state.uses_stack() {
                        self.leave(cx, place, &state);
                    }
                }
                Op::Return | Op::Release => {
                    if state.uses_stack() {
                        self.wrong.extend(state.guess);
                    }
                    self.give_back(index, None, &state);
                }
                Op::End => self.give_back(index, None, &state),
                Op::Indirect(register) => {
                    let labels = state.label(register);
                    self.taken.insert(place, labels);
                    self.give_back(index, None, &state);
                    // The register may have the address of a table instead of a label.
                    let found = match labels {
                        Some(labels) => self.arrive_group(cx, labels, &state)?,
                        None => false,
                    };
                    if found {
                        self.leaving.remove(&place);
                    } else {
                        self.leave(cx, place, &state);
                    }
                }
                Op::Call(Target::Place(target)) => {
                    if let Some(found) = self.find(target) {
                        self.enter(found, &state);
                    }
                }
                Op::Call(Target::Register(register)) => {
                    let labels = state.label(Some(register));
                    self.taken.insert(place, labels);
                    if let Some(labels) = labels {
                        for target in self.members(cx, labels)? {
                            if let Some(found) = self.find(target) {
                                self.enter(found, &state);
                            }
                        }
                    }
                }
                _ => {}
            }
            self.apply(&mut state, step);
        }
        let next = index.saturating_add(1);
        // No caller gets anything back after an `int3`.
        let stops = self.stops(index, state.int3);
        if self.falls(index) && !stops {
            self.give_back(index, Some(next), &state);
        }
        let label = self.next(index);
        let ends = code.may_end(label);
        let call = matches!(steps.last(), Some(step) if matches!(step.op, Op::Call(_)));
        // A call before this point is the end only if there is no other way to get here.
        let apart = stops || ends && (call || state.guess.is_some());
        if self.goes_on(index, apart) {
            let entry = self.points.get(next).filter(|point| point.entry);
            if state.uses_stack() {
                self.inner.extend(entry.map(|point| point.offset));
            }
            if stops || call && ends {
                state.guess.get_or_insert(next);
            }
            state.int3 |= stops;
            if stops && !self.resumed.contains(&next) {
                let place = (entries.ended.contains(&label), next, number);
                if self.stopped.insert(place, state.clone()).is_none() {
                    cx.meter.keep(state.size());
                }
                return Ok(());
            }
            self.arrive(next, &state);
        }
        Ok(())
    }

    /// Goes on after an `int3` to the label that follows if nothing else leads there. The labels that
    /// ended the code before them in the last round come last.
    fn resume(&mut self, cx: &mut Core, last: bool) -> Result<(), Halt> {
        while let Some((&(ended, next, _), _)) = self.stopped.first_key_value() {
            if ended && !last {
                break;
            }
            let mut states = Vec::new();
            while let Some(entry) = self.stopped.first_entry() {
                if (entry.key().0, entry.key().1) != (ended, next) {
                    break;
                }
                states.push(entry.remove());
            }
            cx.meter.step(states.len().saturating_add(8));
            cx.check_budget()?;
            let point = self.points.get(next);
            let reached = point.is_none_or(|point| !point.states.is_empty());
            if !self.resumed.contains(&next) && (reached || self.has_table(cx, next)?) {
                continue;
            }
            self.resumed.insert(next);
            for state in &states {
                self.arrive(next, state);
            }
            self.spread(cx)?;
        }
        Ok(())
    }

    /// Whether the function around a point has a jump that may lead to any of its labels.
    fn has_table(&self, cx: &mut Core, index: usize) -> Result<bool, Halt> {
        let Some(point) = self.points.get(index) else {
            return Ok(false);
        };
        let next = self
            .globals
            .partition_point(|global| *global <= point.offset);
        let start = next
            .checked_sub(1)
            .and_then(|start| self.globals.get(start));
        let start = start.copied().unwrap_or(0);
        let end = self.globals.get(next).copied();
        let end = end.unwrap_or_else(|| self.code.end()).max(start);
        for (place, _) in self.leaving.range((start, 0)..(end, 0)) {
            cx.meter.step(8);
            cx.check_budget()?;
            let step = self.code.steps.partition_point(|step| step.start < place.0);
            let step = self.code.steps.get(step);
            if step.is_some_and(|step| matches!(step.op, Op::Indirect(_))) {
                return Ok(true);
            }
        }
        Ok(false)
    }

    /// Notes the end of the code before a label if a new state there does not fit to it.
    fn compare(&mut self, index: usize, state: &State) {
        let Some(point) = self.points.get(index) else {
            return;
        };
        // Another way to get to the label is enough to make the `int3` an end.
        if !state.int3 || point.states.iter().any(|one| one.excludes(state)) {
            self.ended.insert(point.offset);
        }
    }

    /// Whether the code after a point goes on to the next one in the same function without a jump.
    /// A function may start there if the code before it may be `apart`.
    fn goes_on(&self, index: usize, apart: bool) -> bool {
        let next = self.points.get(index.saturating_add(1));
        let apart = apart && next.is_some_and(|next| next.entry);
        !apart && self.falls(index)
    }

    /// Whether the code after a point ends with an `int3`.
    fn is_end(&self, index: usize) -> bool {
        let (next, label) = (index.saturating_add(1), self.next(index));
        let ended = self.ended.contains(&label)
            || self.entries.ended.contains(&label) && !self.resumed.contains(&next);
        ended && self.always_stops(index)
    }

    /// The same as `stops` for all states of a point.
    fn always_stops(&self, index: usize) -> bool {
        let point = self.points.get(index);
        let int3 = point.is_some_and(|point| point.states.iter().all(|state| state.int3));
        self.stops(index, int3)
    }

    /// Whether there is only space between an `int3` and the next point. If the `int3` stands before
    /// this point, every way to get here has to go on after one.
    fn stops(&self, index: usize, int3: bool) -> bool {
        let start = self
            .points
            .get(index)
            .map_or(i64::MIN, |point| point.offset);
        let start = if int3 { i64::MIN } else { start };
        self.code.stops_after(start, self.next(index))
    }

    /// Whether the code after a point may run into the next one, in the same function or not.
    fn falls(&self, index: usize) -> bool {
        let Some(point) = self.points.get(index) else {
            return false;
        };
        let end = self.next(index);
        let steps = self.code.block(point.offset, end);
        let next = self.points.get(index.saturating_add(1));
        // Something else than instructions may stand between two functions.
        let apart =
            next.is_some_and(|point| point.entry) && self.code.run(end.saturating_sub(1)).is_none();
        !apart && !steps.last().is_some_and(|step| step.op.ends())
    }

    /// Whether the code after a point goes on to the next one in the same function with this state,
    /// which is the one after the last instruction. That one may be a `call`.
    fn runs_on(&self, index: usize, state: &State, call: bool) -> bool {
        let next = index.saturating_add(1);
        let stops = self.stops(index, state.int3);
        let ends = self.code.may_end(self.next(index));
        let apart = stops || ends && (call || state.guess.is_some());
        self.goes_on(index, apart) && (!stops || self.resumed.contains(&next))
    }

    /// Notes the registers that are different where a function ends or where another one starts.
    /// With an unknown stack this may be such a place.
    fn give_back(&mut self, index: usize, next: Option<usize>, state: &State) {
        let next = next.and_then(|next| self.points.get(next));
        if next.is_none_or(|next| next.entry) && !state.uses_stack() {
            *self.lost.entry(index).or_insert(0) |= state.lost();
        }
    }

    fn leave(&mut self, cx: &mut Core, place: (i64, usize), state: &State) {
        let old = self.leaving.insert(place, state.clone());
        if old.is_none() {
            cx.meter.keep(state.size());
        }
        // The labels that already have the other states of this jump.
        if old.as_ref() != Some(state) {
            let labels = self.guessed.range((place.0, 0)..=(place.0, usize::MAX));
            let labels: Vec<usize> = labels.map(|(_, index)| *index).collect();
            cx.meter.step(labels.len().saturating_mul(4));
            for index in labels {
                let mut state = state.clone();
                state.guess = Some(index);
                self.arrive(index, &state);
            }
        }
    }

    /// The labels that an instruction takes from a register in every state.
    fn taken(&self, place: i64) -> impl Iterator<Item = Option<Labels>> + '_ {
        let taken = self.taken.range((place, 0)..=(place, usize::MAX));
        taken.map(|(_, labels)| *labels)
    }

    /// The general registers that a call of each entry may change. With `rsp` the function takes
    /// arguments from the stack.
    fn find_changes(&self, cx: &mut Core) -> Result<BTreeMap<i64, u16>, Halt> {
        // The points that follow, and which of their changes count here. What a call does to the
        // registers that are not volatile is in the states already.
        let volatile = self.abi.volatile();
        let mask = |call| if call { volatile } else { u16::MAX };
        let mut nodes = Vec::with_capacity(self.points.len());
        for (index, point) in self.points.iter().enumerate() {
            let steps = self.code.block(point.offset, self.next(index));
            cx.meter.step(steps.len().saturating_add(1));
            let mut changes = 0;
            let mut others = Vec::new();
            for step in steps {
                changes |= step.op.writes() & volatile;
                let call = matches!(step.op, Op::Call(_));
                match step.op {
                    Op::Jump { target, .. } | Op::Call(Target::Place(target)) => {
                        match self.find(target) {
                            Some(other) => others.push((other, mask(call))),
                            None => changes |= volatile,
                        }
                    }
                    Op::Indirect(_) | Op::Call(Target::Register(_)) => {
                        for labels in self.taken(step.start) {
                            let Some(labels) = labels else {
                                changes |= volatile;
                                continue;
                            };
                            for target in self.members(cx, labels)? {
                                match self.find(target) {
                                    Some(other) => others.push((other, mask(call))),
                                    None => changes |= volatile,
                                }
                            }
                        }
                    }
                    Op::Call(_) | Op::Outside { .. } => changes |= volatile,
                    Op::Release => changes |= bit(RSP),
                    // Nobody knows what these bytes do.
                    Op::Data => changes |= self.abi.kept(),
                    _ => {}
                }
            }
            changes |= self.lost.get(&index).copied().unwrap_or(0);
            // An `int3` before another function is the end of this one.
            let next = self.points.get(index.saturating_add(1));
            let apart = next.is_some_and(|next| next.entry) && self.always_stops(index);
            if self.falls(index) && !apart && !self.is_end(index) {
                others.push((index.saturating_add(1), u16::MAX));
            }
            cx.meter.keep(others.len().saturating_mul(16));
            nodes.push((changes, others));
        }
        // A jump to an unknown place changes the volatile registers anyway. Any other jump may have
        // nothing to do with the label.
        for (place, label) in &self.guessed {
            let from = self.points.partition_point(|point| point.offset <= *place);
            let node = from.checked_sub(1).and_then(|from| nodes.get_mut(from));
            if let Some((_, others)) = node {
                others.push((*label, !volatile));
            }
        }
        // Every round adds a register somewhere, so there is an end.
        loop {
            let mut changed = false;
            for index in (0..nodes.len()).rev() {
                let Some((old, others)) = nodes.get(index) else {
                    continue;
                };
                cx.meter.step(others.len().saturating_add(1));
                cx.check_budget()?;
                let others = others
                    .iter()
                    .filter_map(|(other, mask)| nodes.get(*other).map(|node| node.0 & mask));
                let new = others.fold(*old, |all, other| all | other);
                if new != *old {
                    changed = true;
                    if let Some(node) = nodes.get_mut(index) {
                        node.0 = new;
                    }
                }
            }
            if !changed {
                break;
            }
        }
        let entries = self.points.iter().zip(&nodes);
        let entries = entries.filter(|(point, _)| point.entry);
        Ok(entries
            .map(|(point, node)| (point.offset, node.0))
            .collect())
    }

    /// Makes the stack unknown after every guess that turned out to be wrong.
    fn drop_wrong(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut wrong = std::mem::take(&mut self.wrong);
        if wrong.is_empty() {
            return Ok(());
        }
        loop {
            cx.meter.step(self.joined.len().saturating_add(8));
            cx.check_budget()?;
            let count = wrong.len();
            for (one, two) in &self.joined {
                if wrong.contains(one) || wrong.contains(two) {
                    wrong.extend([*one, *two]);
                }
            }
            if wrong.len() == count {
                break;
            }
        }
        // With another way to the label, only the call before it is in doubt.
        let sure = |index: &usize| {
            let point = self.points.get(*index);
            let after_call = |place| self.code.may_end(place) && !self.code.stops(place);
            let point = point.filter(|point| after_call(point.offset));
            point.is_some_and(|point| point.states.iter().any(|state| state.guess.is_none()))
        };
        wrong.retain(|index| !sure(index));
        for index in wrong {
            self.arrive(index, &State::unknown(self.abi));
        }
        self.spread(cx)
    }

    /// The states for a label that no jump and no instruction leads to. The address of the label
    /// is in a table or goes through another function. The jump to it is in the same function, or
    /// the function goes on in another one that has it.
    fn guess(
        &mut self,
        cx: &mut Core,
        function: std::ops::Range<i64>,
        index: usize,
        offset: i64,
    ) -> Result<Vec<State>, Halt> {
        let mut count = 16_usize;
        // A jump to another function with nothing on the stack may be the end of this one, so any
        // other jump is better.
        let mut nearest = |any: bool| {
            let mut fits = |((place, _), state): &(&(i64, usize), &State)| {
                count = count.saturating_add(1);
                let step = self.code.steps.partition_point(|step| step.start < *place);
                match self.code.steps.get(step).map(|step| step.op) {
                    Some(Op::Jump { target, .. }) if function.contains(&target) => false,
                    Some(Op::Indirect(_)) => true,
                    _ => any || state.may_use_stack(),
                }
            };
            let before = self.leaving.range((function.start, 0)..(offset, 0));
            let before = before.rev().find(&mut fits);
            let after = (offset, 0)..(function.end.max(offset), 0);
            let found = before.or_else(|| self.leaving.range(after).find(&mut fits));
            found.map(|((place, _), _)| *place)
        };
        let found = nearest(false).or_else(|| nearest(true));
        let states = found.map_or_else(
            || vec![State::entry(self.abi)],
            |place| {
                let states = self.leaving.range((place, 0)..=(place, usize::MAX));
                states.map(|(_, state)| state.clone()).collect()
            },
        );
        if let Some(place) = found {
            cx.meter.keep(32);
            self.guessed.insert((place, index));
        }
        cx.meter.step(count);
        cx.check_budget()?;
        Ok(states)
    }

    /// Guesses the states of all labels that nothing leads to. Those that wait for the last turn are
    /// left out before it.
    fn guess_all(&mut self, cx: &mut Core, last: bool) -> Result<(), Halt> {
        let code = self.code;
        let mut next = 0;
        let mut start = 0;
        for index in 0..self.points.len() {
            let Some(point) = self.points.get(index) else {
                continue;
            };
            let offset = point.offset;
            while let Some(global) = self.globals.get(next).filter(|global| **global <= offset) {
                start = *global;
                next = next.saturating_add(1);
            }
            if !point.states.is_empty() || code.run(offset).is_none() {
                continue;
            }
            let mut waiting = self
                .stopped
                .range((true, index, 0)..=(true, index, usize::MAX));
            if !last && waiting.next().is_some() {
                continue;
            }
            let end = self
                .globals
                .get(next)
                .copied()
                .unwrap_or_else(|| code.end());
            for mut state in self.guess(cx, start..end, index, offset)? {
                state.guess = Some(index);
                self.arrive(index, &state);
            }
            self.spread(cx)?;
            self.resume(cx, last)?;
        }
        Ok(())
    }
}

/// Finds the state at every point.
fn find_states<'a>(
    cx: &mut Core,
    from: Place,
    code: &'a Code,
    labels: &[Label],
    entries: &'a Entries,
) -> Result<Flow<'a>, Halt> {
    let points = find_points(from, code, labels, entries);
    let size = std::mem::size_of::<State>().saturating_add(64);
    cx.meter.keep(points.len().saturating_mul(size));
    cx.check_budget()?;
    let work = points.iter().enumerate().rev();
    let work = work.flat_map(|(index, point)| (0..point.states.len()).map(move |one| (index, one)));
    let globals = labels.iter().filter(|label| label.global);
    let globals = globals.map(|label| label.offset);
    let mut flow = Flow {
        abi: from.abi,
        code,
        entries,
        globals: globals
            .filter(|offset| !entries.inner.contains(offset))
            .collect(),
        work: work.collect(),
        points,
        groups: Groups::default(),
        taken: BTreeMap::new(),
        leaving: BTreeMap::new(),
        stopped: BTreeMap::new(),
        resumed: BTreeSet::new(),
        ended: BTreeSet::new(),
        outside: BTreeSet::new(),
        inner: BTreeSet::new(),
        lost: BTreeMap::new(),
        guessed: BTreeSet::new(),
        wrong: BTreeSet::new(),
        joined: BTreeSet::new(),
    };
    flow.spread(cx)?;
    // A table may lead to a label after an `int3`, so those that something else led to in the round
    // before wait for the guesses.
    for last in [false, true] {
        flow.resume(cx, last)?;
        flow.guess_all(cx, last)?;
    }
    flow.drop_wrong(cx)?;
    Ok(flow)
}

/// Finds the functions that need tables, and warns about those with a stack that is not clear.
fn analyse(
    cx: &mut Core,
    code: &Code,
    from: Place,
    labels: &[Label],
    outside: &mut Outside,
    warnings: &mut Vec<Vec<u8>>,
) -> Result<Vec<Function>, Halt> {
    let calls = code.steps.iter().filter_map(|step| match step.op {
        Op::Call(Target::Place(target)) => Some(target),
        _ => None,
    });
    let here = |places: &BTreeSet<(i32, i64)>| {
        let places = places.range((from.segment, i64::MIN)..=(from.segment, i64::MAX));
        places.map(|place| place.1).collect::<Vec<i64>>()
    };
    let mut known = Entries {
        called: calls.chain(here(&outside.called)).collect(),
        unclear: here(&outside.unclear).into_iter().collect(),
        ..Entries::default()
    };
    let mut rounds = 0;
    let flow = loop {
        let flow = find_states(cx, from, code, labels, &known)?;
        let mut called = known.called.clone();
        let through = |step: &&Step| matches!(step.op, Op::Call(Target::Register(_)));
        for step in code.steps.iter().filter(through) {
            for labels in flow.taken(step.start).flatten() {
                let members = flow.members(cx, labels)?.into_iter();
                called.extend(members.filter(|place| flow.find(*place).is_some()));
            }
        }
        let inner = flow.inner.iter().filter(|place| !called.contains(place));
        let inner = known.inner.iter().chain(inner).copied().collect();
        let changes = flow.find_changes(cx)?;
        let ended = known.ended.union(&flow.ended).copied().collect();
        let same = (&called, &inner, &changes) == (&known.called, &known.inner, &known.changes)
            && ended == known.ended;
        // Without a list a call changes everything that it can, which is always right.
        if same || rounds > MOST_ROUNDS {
            break flow;
        }
        rounds = rounds.saturating_add(1);
        known.called = called;
        known.inner = inner;
        known.changes = changes;
        known.ended = ended;
        if rounds > MOST_ROUNDS {
            known.changes = BTreeMap::new();
            let releases = |step: &Step| matches!(step.op, Op::Release);
            let release = code.steps.iter().any(releases);
            known.lost = from.abi.kept() | if release { bit(RSP) } else { 0 };
        }
    };
    for (segment, target, used) in &flow.outside {
        let places = if *used {
            &mut outside.unclear
        } else {
            &mut outside.called
        };
        places.insert((*segment, *target));
    }

    let entries: Vec<usize> = flow
        .points
        .iter()
        .enumerate()
        .filter(|(_, point)| point.entry)
        .map(|(index, _)| index)
        .collect();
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
    let back = Back::new(cx, &flow)?;
    let mut functions: Vec<Function> = Vec::new();
    let mut jumps = Vec::new();
    for number in 0..entries.len() {
        let points = bounds(number);
        let end = end_of(&flow, &points);
        let Some(first) = flow.points.get(points.start) else {
            continue;
        };
        let start = first.offset;
        let (ranges, clear) = find_ranges(cx, &flow, back.as_ref(), points)?;
        if !clear {
            let found = labels.partition_point(|label| label.offset < start);
            let label = labels.get(found).filter(|label| label.offset == start);
            let name = label.map_or(b"?".as_slice(), |label| &label.name);
            let part: &[u8] = if ranges.is_empty() {
                b""
            } else {
                b"a part of "
            };
            let msg = bfmt!(
                "no unwind information for ",
                part,
                "`",
                name,
                "', its stack is not clear"
            );
            cx.meter.keep(msg.len());
            warnings.push(msg);
        }
        let (first, last) = (
            code.steps.partition_point(|step| step.start < start),
            code.steps.partition_point(|step| step.start < end),
        );
        if ranges.is_empty() {
            continue;
        }
        let root = functions.len();
        for step in code.steps.get(first..last).unwrap_or_default() {
            if let Op::Jump { target, always, .. } = step.op {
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
/// no tables. The second value tells whether the state is clear everywhere, and the parts where it
/// is not are missing in the list.
fn find_ranges(
    cx: &mut Core,
    flow: &Flow,
    back: Option<&Back>,
    points: std::ops::Range<usize>,
) -> Result<(Vec<Range>, bool), Halt> {
    let mut ranges: Vec<Range> = Vec::new();
    let mut clear = true;
    for index in points {
        let Some(point) = flow.points.get(index) else {
            continue;
        };
        let mut states = point.states.clone();
        if states.is_empty() {
            continue;
        }
        let end = flow.next(index);
        let steps = flow.code.block(point.offset, end);
        let count = steps.len().saturating_mul(4).saturating_add(8);
        cx.meter.step(count.saturating_mul(states.len()));
        cx.check_budget()?;
        let places = back.map(|back| back.places(cx, index)).transpose()?;
        let known = |start| places.as_ref().and_then(|places| places.at(start));
        let mut place = point.offset;
        let mut call = false;
        let mut add = |start, end, info, call| match info {
            _ if start == end => {}
            Some(info) => add_range(&mut ranges, start, end, info, call),
            None => clear = false,
        };
        for step in steps {
            call |= matches!(step.op, Op::Call(_));
            let data = matches!(step.op, Op::Data);
            let moves = |state: &State| match step.op {
                Op::Call(target) => state.needs_call(flow.call(target, state)),
                _ => step.op.moves(state),
            };
            // Whoever looks from inside of the call finds the registers as they are after it.
            let here = known(step.start);
            if flow.abi == Abi::SystemV && matches!(step.op, Op::Call(_)) {
                add(place, step.start, table(&states, here), false);
                for state in &mut states {
                    flow.apply(state, step);
                }
                add(step.start, step.end, table(&states, here), true);
                (place, call) = (step.end, false);
                continue;
            }
            // The next step has the places after this one.
            let moved = flow.abi == Abi::SystemV
                && (step.op.writes() & flow.abi.kept() != 0 || differs(here, known(step.end)));
            if data || step.op.ends() || moved || states.iter().any(moves) {
                add(
                    place,
                    step.end,
                    table(&states, here).filter(|_| !data),
                    call,
                );
                (place, call) = (step.end, false);
            }
            for state in &mut states {
                flow.apply(state, step);
            }
        }
        if !steps.last().is_some_and(|step| step.op.ends()) && place < end {
            add(place, end, table(&states, known(end)), call);
        }
    }
    if flow.abi == Abi::SystemV {
        // A function without a row has no caller, so even the simplest one needs it.
        cx.meter.keep(ranges.len().saturating_mul(64));
        return Ok((ranges, clear));
    }
    let empty = |range: &Range| {
        let empty = matches!(&range.info, Table::Codes(info) if info.is_empty());
        empty && !range.call
    };
    if ranges.iter().all(empty) {
        return Ok((Vec::new(), clear));
    }
    // The first entry is the end of the chain, and the others need something to say.
    let mut first = true;
    ranges.retain(|range| std::mem::take(&mut first) || !empty(range));
    cx.meter.keep(ranges.len().saturating_mul(64));
    Ok((ranges, clear))
}

/// The table that is right for all of these states.
fn describe(states: &[State]) -> Option<Table> {
    let (common, others) = states.split_first()?;
    if states.iter().any(State::is_uncertain) {
        return None;
    }
    let first = common.describe()?;
    if others
        .iter()
        .all(|state| state.describe().as_ref() == Some(&first))
    {
        return Some(first);
    }
    // A register may still have the address of the frame in all of them.
    let mut common = common.clone();
    for other in others {
        common.merge(other, &mut Groups::default());
    }
    common.describe().filter(|_| !common.is_uncertain())
}

fn add_range(ranges: &mut Vec<Range>, start: i64, end: i64, info: Table, call: bool) {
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

    fn insn(
        &mut self,
        cx: &mut Core,
        insn: &Insn,
        temp: &Template,
        segment: i32,
        range: std::ops::Range<i64>,
    ) {
        let (start, end) = (range.start, range.end);
        // The bytes of these arrive in `output_data`.
        if insn.opcode >= I_RESB && insn.opcode <= I_RESZ {
            return;
        }
        let code = self.code.entry(segment).or_default();
        code.end_bytes(cx, Some(start));
        if insn.bits != 64 {
            code.add_step(cx, start, end, Op::Data);
            return;
        }
        code.add_run(start, end);
        let name = insn.opcode.name();
        // Windows ends the program at 0x29, and 3 is a longer `int3`.
        let number = insn.operand(0);
        let known = number.kind & IMMEDIATE != 0 && number.segment == NO_SEG;
        let stop = matches!(name, b"int3" | b"int03")
            || name == b"int" && known && matches!(number.offset, 3 | 0x29);
        if stop || name == b"nop" {
            code.add_space(cx, start, end, stop);
        }
        let mut op = decode(insn, temp, segment, end);
        if self.abi == Abi::SystemV {
            op = trace(op, insn);
        }
        if let Some(op) = op {
            code.add_step(cx, start, end, op);
        }
    }

    fn output_data(&mut self, cx: &mut Core, data: &OutData, bytes: &[u8]) -> Result<(), Halt> {
        // Prefixes alone are a `resb` of nothing.
        if data
            .template
            .is_none_or(|template| template.0.starts_with(b"res"))
        {
            let start = data.loc.offset;
            let end = start.wrapping_add(data.size.signed());
            let known = data.kind == OutKind::Raw && data.bits == 64;
            let code = self.code.entry(data.loc.segment).or_default();
            if code.bytes.as_ref().is_some_and(|bytes| bytes.end != start) {
                code.end_bytes(cx, None);
            }
            let all = code.bytes.get_or_insert_with(|| Bytes::new(start));
            all.add(end, known.then_some(bytes));
        }
        self.inner.output_data(cx, data, bytes)
    }

    fn output(&mut self, cx: &mut Core, data: &Legacy) -> Result<(), Halt> {
        self.inner.output(cx, data)
    }

    fn section(&mut self, cx: &mut Core, name: Option<&[u8]>, bits: &mut u8) -> Result<i32, Halt> {
        let segment = self.inner.section(cx, name, bits)?;
        let mut words = name
            .unwrap_or_default()
            .split(|byte| is_space(*byte))
            .filter(|word| !word.is_empty());
        let section = words.next().unwrap_or_default();
        self.foreign |= match self.abi {
            Abi::Windows => section.starts_with(b".pdata") || section.starts_with(b".xdata"),
            Abi::SystemV => section == b".eh_frame",
        };
        if self.abi == Abi::SystemV && matches!(section, b".init" | b".fini") {
            self.pieces.insert(segment);
        }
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
