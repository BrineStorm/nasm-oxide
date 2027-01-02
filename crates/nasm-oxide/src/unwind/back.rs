//! Where the value of the caller has to be for each register, followed from the ends of a function
//! upwards.
//!
//! A function gives back the registers that it has to keep. So the way back from a `ret` through
//! every `pop`, load and copy leads to the place of the value at every step, whatever the function
//! writes elsewhere.

use super::decode::{Abi, Op, RBP, RSP, bit};
use super::frames::{Row, Rule};
use super::state::{Address, State};
use super::{Flow, Step, Table, describe};
use crate::error::Halt;
use crate::session::Core;
use std::collections::BTreeSet;
use std::rc::Rc;

/// The registers that a function has to keep in an `elf64` object.
const KEPT: [u8; 6] = [3, RBP, 12, 13, 14, 15];
/// The most places to remember for a register.
const MOST_HOMES: usize = 8;
/// A number for no register. This fact says that the code can reach an end of the function without a
/// `call` right before a label, as such a call may never return.
const END: u8 = 16;
/// The size of a register in the memory.
const SIZE: i64 = 8;

/// A place for the value that the caller had in a register.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
enum Home {
    /// More places than anybody needs to know.
    Many,
    Register(u8),
    Memory(Address),
}

/// The registers of the caller and their places, in order. There are several places for a register
/// that the ends of the function take from different ones, and none if nobody knows it.
type Facts = Vec<(u8, Home)>;

/// Where every register is for the caller.
fn returned() -> Facts {
    let own = |register| (register, Home::Register(register));
    KEPT.into_iter().map(own).collect()
}

/// Whether the facts say nothing about any register, as in code without a way to the caller.
fn says_nothing(facts: &Facts) -> bool {
    facts.iter().all(|(number, _)| *number == END)
}

/// Puts facts in order, without more places for a register than there may be.
fn sort(facts: &mut Facts) {
    facts.sort_unstable();
    facts.dedup();
    for register in KEPT {
        let own = facts.iter().filter(|(number, _)| *number == register);
        if own.clone().count() > MOST_HOMES || own.clone().any(|(_, home)| *home == Home::Many) {
            facts.retain(|(number, _)| *number != register);
            facts.push((register, Home::Many));
            facts.sort_unstable();
        }
    }
}

/// What an instruction does to the places. Only the addresses that all states agree on are here. A
/// write to another one goes elsewhere, as the function still needs the value.
#[derive(Default)]
struct Effect {
    /// The places that get the value of another one, or something else.
    copies: [Option<(Home, Option<Home>)>; 2],
    /// The registers with something else.
    registers: u16,
    /// The registers that come back from a place where the function saved them.
    back: u16,
    /// The memory with something else, and its size if it is known.
    written: Option<(Address, Option<i64>)>,
    /// The memory below this address may have something else.
    below: Option<Address>,
    /// Addresses relative to the result of the instruction that ends here mean something else
    /// before it.
    aligned: Option<i64>,
    /// Nobody knows anything from before.
    all: bool,
}

impl Effect {
    /// The same instruction in all of these states, which are those before it.
    fn new(flow: &Flow, states: &[State], step: &Step) -> Effect {
        let common = |find: &dyn Fn(&State) -> Option<Address>| {
            let (first, others) = states.split_first()?;
            let found = find(first)?;
            let same = others.iter().all(|state| find(state) == Some(found));
            same.then_some(found)
        };
        let top = common(&|state| state.address(RSP));
        let kept = flow.abi.kept();
        let at = |base, offset: i64| {
            common(&|state| Some(state.address_to_keep(base, kept)?.plus(offset)))
        };
        let pushed = |size: i64| top.map(|top| top.plus(size.wrapping_neg()));
        let full = |size: i8| i64::from(size) == SIZE;
        let mut effect = Effect::default();
        let back = |to: u8, base, offset: i64| {
            let is_back = states.iter().any(|state| {
                let from = state.address_to_keep(base, kept);
                from.is_some_and(|from| state.gives_back(to, from.plus(offset)))
            });
            if is_back { bit(to) } else { 0 }
        };
        let copy = |to: u8, from: Option<Address>| {
            let to = Home::Register(to);
            [Some((to, from.map(Home::Memory))), None]
        };
        match step.op {
            Op::Push(from, size) => {
                let from = from.filter(|_| full(size)).map(Home::Register);
                let to = pushed(i64::from(size));
                effect.copies[0] = to.filter(|_| full(size)).map(|to| (Home::Memory(to), from));
                effect.written = to.map(|to| (to, Some(i64::from(size))));
            }
            Op::Pop(Some(to), size) => {
                effect.copies = copy(to, top.filter(|_| full(size)));
                effect.back = back(to, RSP, 0);
            }
            Op::PopTo(Some(place), size) => {
                let size = i64::from(size);
                let moved = if place.base == RSP { size } else { 0 };
                let to = at(place.base, place.offset.wrapping_add(moved));
                let from = top.filter(|_| size == SIZE).map(Home::Memory);
                effect.copies[0] = to.map(|to| (Home::Memory(to), from));
                effect.written = to.map(|to| (to, Some(size)));
            }
            Op::Move { to, from } => {
                effect.copies[0] = Some((Home::Register(to), Some(Home::Register(from))));
            }
            Op::Swap(one, two) => {
                let (one, two) = (Home::Register(one), Home::Register(two));
                effect.copies = [Some((one, Some(two))), Some((two, Some(one)))];
            }
            Op::Add(to, _) | Op::Address(to, _) | Op::Label(to, _) => effect.registers = bit(to),
            Op::Align(to) => {
                effect.registers = bit(to);
                effect.aligned = Some(step.end);
            }
            Op::Load(to, place) => {
                effect.copies = copy(to, at(place.base, place.offset));
                effect.back = back(to, place.base, place.offset);
            }
            Op::Store(from, place) => {
                let to = at(place.base, place.offset);
                let from = Some(Home::Register(from));
                effect.copies[0] = to.map(|to| (Home::Memory(to), from));
                effect.written = to.map(|to| (to, Some(SIZE)));
            }
            Op::StoreVector(_, place, size) => {
                let to = at(place.base, place.offset);
                effect.written = to.map(|to| (to, Some(i64::from(size))));
            }
            Op::Write(place, size, general) => {
                let to = at(place.base, place.offset);
                effect.written = to.map(|to| (to, size.map(i64::from)));
                effect.registers = general;
            }
            Op::Change { general, .. } | Op::Jump { general, .. } => effect.registers = general,
            Op::Enter(_) => {
                let (to, from) = (pushed(SIZE), Some(Home::Register(RBP)));
                effect.copies[0] = to.map(|to| (Home::Memory(to), from));
                effect.written = to.map(|to| (to, Some(SIZE)));
                effect.registers = bit(RBP);
            }
            Op::Leave => {
                effect.copies = copy(RBP, at(RBP, 0));
                effect.back = back(RBP, RBP, 0);
            }
            Op::Call(target) => {
                let changes = states.iter().map(|state| flow.call(target, state));
                effect.registers = changes.fold(flow.abi.volatile(), |all, one| all | one);
                effect.below = top;
            }
            Op::Data => effect.all = true,
            Op::Pop(None, _)
            | Op::PopTo(None, _)
            | Op::LoadVector(..)
            | Op::Outside { .. }
            | Op::Indirect(_)
            | Op::End
            | Op::Stop
            | Op::Return
            | Op::Release => {}
        }
        effect
    }

    /// Whether everything stays where it was.
    fn is_empty(&self) -> bool {
        self.copies == [None, None]
            && self.registers == 0
            && self.written.is_none()
            && self.below.is_none()
            && self.aligned.is_none()
            && !self.all
    }

    /// Where the value was before the instruction that is at this place after it.
    fn origin(&self, home: Home) -> Option<Home> {
        if self.all {
            return None;
        }
        if let Some((_, from)) = self.copies.iter().flatten().find(|(to, _)| *to == home) {
            return *from;
        }
        let lost = match home {
            Home::Many => false,
            Home::Register(register) => self.registers & bit(register) != 0,
            Home::Memory(address) => {
                let distance = |other: Address| address.from(other);
                let written = self
                    .written
                    .and_then(|(to, size)| Some((distance(to)?, size)));
                let written = written.is_some_and(|(distance, size)| {
                    distance > -SIZE && size.is_none_or(|size| distance < size)
                });
                let below = self.below.and_then(distance);
                let aligned = self.aligned.is_some_and(|end| address.is_aligned(end));
                written || aligned || below.is_some_and(|distance| distance < 0)
            }
        };
        (!lost).then_some(home)
    }

    /// The facts before the instruction from those after it.
    fn undo(&self, facts: &Facts) -> Facts {
        let before = |(register, home): &(u8, Home)| Some((*register, self.origin(*home)?));
        let mut facts = facts.iter().filter_map(before).collect();
        sort(&mut facts);
        facts
    }

    /// The places with the same values after the instruction, and those that it copies them to.
    fn pass(&self, seen: &Facts) -> Facts {
        // The places of a register that is back may get something else from now on.
        let stays = |(register, home): &&(u8, Home)| {
            self.back & bit(*register) == 0 && self.origin(*home) == Some(*home)
        };
        let mut after: Facts = seen.iter().filter(stays).copied().collect();
        for (to, from) in self.copies.iter().flatten().filter(|_| !self.all) {
            for (register, _) in seen.iter().filter(|(_, home)| Some(*home) == *from) {
                // So may those of one that comes back from another register.
                if *to == Home::Register(*register) {
                    after.retain(|(number, _)| number != register);
                }
                let own = after.iter().filter(|(number, _)| number == register);
                if own.count() < MOST_HOMES {
                    after.push((*register, *to));
                }
            }
        }
        after.sort_unstable();
        after.dedup();
        after
    }
}

/// Where the code goes on other than at the next instruction.
#[derive(Clone, Copy)]
enum Exit {
    Point(usize),
    /// Back to the caller, or to another function that does so.
    Caller,
}

/// An instruction that matters for the places.
struct Mark {
    start: i64,
    effect: Effect,
    exits: Vec<Exit>,
    /// Whether the next instruction never follows.
    ends: bool,
}

/// The code from one point to the next.
#[derive(Default)]
struct Block {
    marks: Vec<Mark>,
    /// Where the code goes on after the last instruction.
    next: Option<Exit>,
    /// Whether the last instruction is a `call`.
    call: bool,
    /// The blocks that come here.
    from: BTreeSet<usize>,
}

/// What to know about the places at one step.
pub(super) struct Known {
    start: i64,
    facts: Rc<Facts>,
    /// The places among them that got the value of the caller on every way from the start of the
    /// function. Without a way to the caller there are no facts, and these are all such places.
    seen: Rc<Facts>,
}

/// The facts of a block before every mark and at its end. Most of them are the same as their
/// neighbors, so they share the memory.
#[derive(Default)]
struct Trace {
    facts: Vec<Rc<Facts>>,
    seen: Vec<Rc<Facts>>,
    /// The memory for both.
    size: u64,
}

/// Adds facts to a list.
fn share(
    cx: &mut Core,
    list: &mut Vec<Rc<Facts>>,
    facts: &Facts,
    size: &mut u64,
) -> Result<(), Halt> {
    let same = list.last().filter(|last| ***last == *facts).cloned();
    let more = if same.is_some() {
        16
    } else {
        facts.len().saturating_mul(32).saturating_add(64)
    };
    cx.meter.add(more as u64);
    *size = size.saturating_add(more as u64);
    list.push(same.unwrap_or_else(|| Rc::new(facts.clone())));
    cx.check_budget()
}

/// The next block of this round, or the first one of the next round.
fn next_of(
    work: &mut BTreeSet<usize>,
    later: &mut BTreeSet<usize>,
    pop: fn(&mut BTreeSet<usize>) -> Option<usize>,
) -> Option<usize> {
    if work.is_empty() {
        std::mem::swap(work, later);
    }
    pop(work)
}

/// The places for the steps of a block, in order. The last one is for the end of the block.
pub(super) struct Places {
    steps: Vec<Known>,
}

impl Places {
    /// The places before the step at this offset.
    pub(super) fn at(&self, start: i64) -> Option<&Known> {
        let number = self.steps.partition_point(|known| known.start < start);
        self.steps.get(number)
    }
}

pub(super) struct Back {
    blocks: Vec<Block>,
    /// The facts at the start of every block. They are empty without a way to the caller.
    facts: Vec<Facts>,
    /// The places that got the value of the caller on every way from the start of the function.
    seen: Vec<Option<Facts>>,
}

impl Back {
    pub(super) fn new(cx: &mut Core, flow: &Flow) -> Result<Option<Back>, Halt> {
        if flow.abi != Abi::SystemV {
            return Ok(None);
        }
        let count = flow.points.len();
        let mut blocks = Vec::with_capacity(count);
        for index in 0..count {
            blocks.push(find_block(cx, flow, index)?);
        }
        for index in 0..count {
            let block = blocks.get(index);
            let exits = block.map(|block| {
                let exits = block.marks.iter().flat_map(|mark| &mark.exits);
                exits.chain(&block.next).copied().collect::<Vec<Exit>>()
            });
            for exit in exits.unwrap_or_default() {
                if let Exit::Point(to) = exit {
                    if let Some(block) = blocks.get_mut(to) {
                        block.from.insert(index);
                        cx.meter.step(8);
                        cx.meter.keep(16);
                    }
                }
            }
        }
        let mut back = Back {
            blocks,
            facts: vec![Facts::new(); count],
            seen: vec![None; count],
        };
        back.go_up(cx)?;
        back.go_down(cx, flow)?;
        Ok(Some(back))
    }

    fn arrive(&self, exit: Exit) -> Facts {
        match exit {
            Exit::Point(index) => self.facts.get(index).cloned().unwrap_or_default(),
            Exit::Caller => {
                let mut facts = returned();
                facts.push((END, Home::Many));
                facts
            }
        }
    }

    /// Follows the facts from the end of a block to its start. `show` gets those at the end and
    /// before every mark.
    fn climb(
        &self,
        cx: &mut Core,
        index: usize,
        mut show: impl FnMut(&mut Core, &Facts) -> Result<(), Halt>,
    ) -> Result<Facts, Halt> {
        let Some(block) = self.blocks.get(index) else {
            return Ok(Facts::new());
        };
        let mut facts = block.next.map_or_else(Facts::new, |exit| self.arrive(exit));
        if block.call {
            facts.retain(|(number, _)| *number != END);
        }
        show(cx, &facts)?;
        for mark in block.marks.iter().rev() {
            if mark.ends {
                facts.clear();
            }
            for exit in &mark.exits {
                facts.extend(self.arrive(*exit));
            }
            cx.meter.step(facts.len().saturating_add(8));
            sort(&mut facts);
            facts = mark.effect.undo(&facts);
            show(cx, &facts)?;
        }
        cx.check_budget()?;
        Ok(facts)
    }

    /// Follows the facts upwards until nothing changes.
    fn go_up(&mut self, cx: &mut Core) -> Result<(), Halt> {
        let mut work: BTreeSet<usize> = (0..self.blocks.len()).collect();
        // The blocks after this one wait for the next round, as more of them may change before it.
        let mut later = BTreeSet::new();
        while let Some(index) = next_of(&mut work, &mut later, BTreeSet::pop_last) {
            let facts = self.climb(cx, index, |_, _| Ok(()))?;
            let Some(known) = self.facts.get_mut(index).filter(|known| **known != facts) else {
                continue;
            };
            cx.meter.keep(facts.len().saturating_mul(32));
            *known = facts;
            if let Some(block) = self.blocks.get(index) {
                for from in &block.from {
                    let round = if *from < index { &mut work } else { &mut later };
                    round.insert(*from);
                }
            }
        }
        Ok(())
    }

    /// Follows the values of the caller from the starts of the functions.
    fn go_down(&mut self, cx: &mut Core, flow: &Flow) -> Result<(), Halt> {
        let (mut work, mut later) = (BTreeSet::new(), BTreeSet::new());
        for (index, point) in flow.points.iter().enumerate().filter(|(_, one)| one.entry) {
            if let Some(seen) = self
                .seen
                .get_mut(index)
                .filter(|_| !point.states.is_empty())
            {
                *seen = Some(returned());
                work.insert(index);
            }
        }
        while let Some(index) = next_of(&mut work, &mut later, BTreeSet::pop_first) {
            let trace = self.follow(cx, index)?;
            let Some(block) = self.blocks.get(index) else {
                continue;
            };
            let mut ways = Vec::new();
            for (mark, seen) in block.marks.iter().zip(&trace.seen) {
                ways.extend(mark.exits.iter().map(|exit| (*exit, seen, Some(mark))));
            }
            let last = block.next.into_iter().zip(trace.seen.last());
            ways.extend(last.map(|(exit, seen)| (exit, seen, None)));
            for (exit, seen, mark) in ways {
                let Exit::Point(to) = exit else {
                    continue;
                };
                let (Some(facts), Some(known)) = (self.facts.get(to), self.seen.get_mut(to)) else {
                    continue;
                };
                // The caller comes to the start of a function as well.
                if known.is_some() && flow.points.get(to).is_some_and(|point| point.entry) {
                    continue;
                }
                let mut new = Facts::clone(seen);
                if !says_nothing(facts) {
                    new.retain(|fact| facts.contains(fact));
                } else if let Some(mark) = mark {
                    new = mark.effect.pass(seen);
                }
                if let Some(known) = known {
                    new.retain(|fact| known.contains(fact));
                }
                if known.as_ref() != Some(&new) {
                    *known = Some(new);
                    let round = if to > index { &mut work } else { &mut later };
                    round.insert(to);
                }
            }
            cx.meter.release(trace.size);
        }
        Ok(())
    }

    /// The places with the value of the caller before every mark of a block, and those at its end.
    fn follow(&self, cx: &mut Core, index: usize) -> Result<Trace, Halt> {
        let mut trace = Trace::default();
        let Trace { facts, seen, size } = &mut trace;
        self.climb(cx, index, |cx, one| share(cx, facts, one, size))?;
        facts.reverse();
        let first = self.seen.get(index).cloned().flatten();
        let reached = first.is_some();
        share(cx, seen, &first.unwrap_or_default(), size)?;
        let marks = self.blocks.get(index).map(|block| block.marks.as_slice());
        for (mark, after) in marks.unwrap_or_default().iter().zip(facts.iter().skip(1)) {
            let came = |(register, home): &&(u8, Home)| {
                let origin = mark.effect.origin(*home);
                let before = seen.last().filter(|_| reached);
                let before = before.zip(origin);
                before.is_some_and(|(seen, origin)| seen.contains(&(*register, origin)))
            };
            let mut new: Facts = after.iter().filter(came).copied().collect();
            // Nothing from the end of the function says which places matter here.
            if let Some(seen) = seen.last().filter(|_| says_nothing(after) && !mark.ends) {
                new = mark.effect.pass(seen);
                cx.meter.step(seen.len().saturating_mul(4));
            }
            cx.meter.step(after.len().saturating_mul(4));
            share(cx, seen, &new, size)?;
        }
        Ok(trace)
    }

    /// The places for every step of a block.
    pub(super) fn places(&self, cx: &mut Core, index: usize) -> Result<Places, Halt> {
        let Trace { facts, seen, size } = self.follow(cx, index)?;
        cx.meter.release(size);
        let marks = self.blocks.get(index).map(|block| block.marks.as_slice());
        let starts = marks.unwrap_or_default().iter().map(|mark| mark.start);
        let starts = starts.chain([i64::MAX]);
        let known = starts.zip(facts.into_iter().zip(seen));
        let known = known.map(|(start, (facts, seen))| Known { start, facts, seen });
        Ok(Places {
            steps: known.collect(),
        })
    }
}

/// The instructions that matter between a point and the next one.
fn find_block(cx: &mut Core, flow: &Flow, index: usize) -> Result<Block, Halt> {
    let mut block = Block::default();
    let Some(point) = flow.points.get(index).filter(|one| !one.states.is_empty()) else {
        return Ok(block);
    };
    let mut states = point.states.clone();
    let steps = flow.code.block(point.offset, flow.next(index));
    let count = steps.len().saturating_mul(4).saturating_add(8);
    cx.meter.step(count.saturating_mul(states.len()));
    cx.check_budget()?;
    for step in steps {
        let effect = Effect::new(flow, &states, step);
        let exits = find_exits(cx, flow, &states, step)?;
        let ends = step.op.ends();
        if ends || !exits.is_empty() || !effect.is_empty() {
            let size = std::mem::size_of::<Mark>();
            cx.meter
                .keep(size.saturating_add(exits.len().saturating_mul(16)));
            block.marks.push(Mark {
                start: step.start,
                effect,
                exits,
                ends,
            });
        }
        for state in &mut states {
            flow.apply(state, step);
        }
    }
    let next = index.saturating_add(1);
    let call = matches!(steps.last(), Some(step) if matches!(step.op, Op::Call(_)));
    if states.iter().any(|state| flow.runs_on(index, state, call)) {
        block.next = Some(goes_to(flow, next, &states));
        block.call = call;
    }
    Ok(block)
}

/// A jump to the start of a function with nothing on the stack leaves the function.
fn goes_to(flow: &Flow, index: usize, states: &[State]) -> Exit {
    let entry = flow.points.get(index).is_none_or(|point| point.entry);
    if entry && !states.iter().any(State::may_use_stack) {
        Exit::Caller
    } else {
        Exit::Point(index)
    }
}

/// Where an instruction goes other than to the next one. Nothing is there for a place that nobody
/// knows if something is on the stack.
fn find_exits(
    cx: &mut Core,
    flow: &Flow,
    states: &[State],
    step: &Step,
) -> Result<Vec<Exit>, Halt> {
    let free = !states.iter().any(State::may_use_stack);
    let caller = |is: bool| if is { vec![Exit::Caller] } else { Vec::new() };
    Ok(match step.op {
        Op::Jump { target, .. } => match flow.find(target) {
            Some(index) => vec![goes_to(flow, index, states)],
            None => caller(free),
        },
        Op::Outside { .. } => caller(free),
        Op::Indirect(_) => {
            let mut found = BTreeSet::new();
            for labels in flow.taken(step.start).flatten() {
                let members = flow.members(cx, labels)?.into_iter();
                found.extend(members.filter_map(|place| flow.find(place)));
            }
            let guessed = flow
                .guessed
                .range((step.start, 0)..=(step.start, usize::MAX));
            found.extend(guessed.map(|(_, index)| *index));
            cx.meter.step(found.len().saturating_mul(4));
            if found.is_empty() {
                caller(free)
            } else {
                let exits = found.into_iter().map(|index| goes_to(flow, index, states));
                exits.collect()
            }
        }
        // The stack of some other way through the function may not fit.
        Op::Return | Op::Release => caller(!states.iter().all(State::uses_stack)),
        _ => Vec::new(),
    })
}

/// The table for a step with these states.
pub(super) fn table(states: &[State], known: Option<&Known>) -> Option<Table> {
    let old = describe(states);
    let some = |known: &&Known| !says_nothing(&known.facts) || !known.seen.is_empty();
    let Some(known) = known.filter(some) else {
        return old;
    };
    let (first, others) = states.split_first()?;
    let frame = first.frame();
    let Some(frame) = frame.filter(|one| others.iter().all(|it| it.frame().as_ref() == Some(one)))
    else {
        return old;
    };
    let old = match old {
        Some(Table::Row(row)) => Some(row),
        _ => None,
    };
    let mut saved = Vec::new();
    if says_nothing(&known.facts) {
        for register in KEPT {
            let rule = rule_of(states, &known.seen, old.as_ref(), register)?;
            saved.extend(rule.map(|rule| (register, rule)));
        }
        return Some(Table::Row(Row { frame, saved }));
    }
    let ends = known.facts.iter().any(|(number, _)| *number == END);
    for register in KEPT {
        let own = known.facts.iter().filter(|(number, _)| *number == register);
        let homes: Vec<Home> = own.map(|(_, home)| *home).collect();
        let kept = states.iter().all(|state| state.is_untouched(register));
        let here = Home::Register(register);
        // The code may also come from a `call` that never returns, and then the way from there to
        // the end of the function says nothing about it.
        let back = homes.len() == 1 && known.seen.contains(&(register, here));
        if homes.contains(&here) && (kept || back) {
            continue;
        }
        let places = homes.iter().filter_map(|home| match home {
            Home::Memory(address) => Some((address.in_frame()?, *address)),
            _ => None,
        });
        let places: Vec<(i64, Address)> = places.collect();
        // One of several places may have something else already on a way to this step. So may the only
        // one, if the register is back and the way to the end is from a `call` that never returns.
        let only = homes.len() == 1 && (ends || !kept);
        // The function may have saved the register again and given that place to something else.
        let again = old.as_ref().and_then(|row| row.rule(register));
        if let (true, [(distance, address)], Some(Rule::Frame(other))) =
            (only && !ends, places.as_slice(), again)
        {
            let is_sure = states.iter().all(|state| state.is_sure(register, other));
            let mut all = states.iter();
            let is_lost = all.any(|state| state.has_lost(register, *address));
            if other != *distance && is_sure && is_lost {
                saved.push((register, Rule::Frame(other)));
                continue;
            }
        }
        let has = |address| {
            let mut all = states.iter();
            let got = only || known.seen.contains(&(register, Home::Memory(address)));
            got && all.all(|state| state.has_saved(register, address, only))
        };
        // A place in the memory is surer than a register that a function called here may change. The
        // highest one is usually from the start of the function.
        let sure = places.iter().filter(|(_, address)| has(*address)).max();
        let rule = match (sure, places.as_slice()) {
            (Some((distance, _)), _) => Some(Rule::Frame(*distance)),
            _ if kept => None,
            (None, [(distance, address)]) if homes.len() == 1 => {
                if !known.seen.contains(&(register, Home::Memory(*address))) {
                    return None;
                }
                Some(Rule::Frame(*distance))
            }
            (None, []) if !homes.contains(&Home::Many) => old.as_ref()?.rule(register),
            (None, _) => {
                let rule = old.as_ref()?.rule(register)?;
                // A copy of something else, when the value of the caller is known to be elsewhere.
                let is_copy = |(distance, address): &(i64, Address)| {
                    rule == Rule::Frame(*distance)
                        && !known.seen.contains(&(register, Home::Memory(*address)))
                };
                if places.iter().any(is_copy) {
                    return None;
                }
                Some(rule)
            }
        };
        saved.extend(rule.map(|rule| (register, rule)));
    }
    Some(Table::Row(Row { frame, saved }))
}

/// The rule for a register in code without a way to the caller, from the places that have its value.
/// Nothing if nobody knows one.
fn rule_of(
    states: &[State],
    seen: &Facts,
    old: Option<&Row>,
    register: u8,
) -> Option<Option<Rule>> {
    let own = seen.iter().filter(|(number, _)| *number == register);
    let homes: Vec<Home> = own.map(|(_, home)| *home).collect();
    let here = homes.contains(&Home::Register(register));
    // The memory below the top of the stack may have something else at any time.
    let is_safe = |address: Address| {
        let mut all = states.iter();
        all.all(|state| {
            let top = state.address(RSP).and_then(|top| address.from(top));
            top.is_some_and(|distance| distance >= 0) || state.has_saved(register, address, true)
        })
    };
    let places = homes.iter().filter_map(|home| match home {
        Home::Memory(address) if is_safe(*address) => address.in_frame(),
        _ => None,
    });
    let places: Vec<i64> = places.collect();
    let kept = states.iter().all(|state| state.is_untouched(register));
    match old.map(|row| row.rule(register)) {
        // The register still has the value, or has it again.
        Some(None) if here || kept => return Some(None),
        Some(Some(Rule::Frame(distance)))
            if states.iter().all(|state| state.is_sure(register, distance)) =>
        {
            return Some(Some(Rule::Frame(distance)));
        }
        Some(Some(Rule::Frame(distance))) if places.contains(&distance) => {
            return Some(Some(Rule::Frame(distance)));
        }
        // The value may be gone, as this code never gives it back.
        Some(None) if homes.is_empty() => return Some(None),
        // A place relative to an aligned address.
        Some(Some(rule @ Rule::Register(..))) if homes.len() > usize::from(here) => {
            return Some(Some(rule));
        }
        _ => {}
    }
    match places.into_iter().max() {
        Some(distance) => Some(Some(Rule::Frame(distance))),
        // A function called here may change the register.
        None => kept.then_some(None),
    }
}

/// Whether the table may be another one after a step because of these places.
pub(super) fn differs(one: Option<&Known>, two: Option<&Known>) -> bool {
    match (one, two) {
        (Some(one), Some(two)) => (&one.facts, &one.seen) != (&two.facts, &two.seen),
        (one, two) => one.is_some() != two.is_some(),
    }
}
