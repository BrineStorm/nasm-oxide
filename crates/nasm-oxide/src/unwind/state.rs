//! What is known about the stack at one place, and the table that tells it to Windows.

use super::decode::{Op, RAX, RBP, RSP, VOLATILE, bit};
use std::collections::HashMap;
use std::rc::Rc;

/// The general registers that a function has to keep.
pub(super) const KEPT: u16 = 0b1111_0000_1110_1000;
/// `xmm6` to `xmm15`, the same for vectors.
const KEPT_VECTORS: u16 = 0xFFC0;
/// The registers for the address of the frame, the best ones first. The number 0 means that there
/// is none, so `rax` can not be one.
const FRAMES: [u8; 14] = [RBP, 3, 6, 7, 12, 13, 14, 15, 1, 2, 8, 9, 10, 11];
/// The most values on the stack to remember.
const MOST_SLOTS: usize = 40;
/// The most addresses of labels to remember for a register.
const MOST_LABELS: usize = 512;

const UWOP_PUSH_NONVOL: u8 = 0;
const UWOP_ALLOC_LARGE: u8 = 1;
const UWOP_ALLOC_SMALL: u8 = 2;
const UWOP_SET_FPREG: u8 = 3;
const UWOP_SAVE_NONVOL: u8 = 4;
const UWOP_SAVE_XMM128: u8 = 8;

/// What an address is relative to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Base {
    /// The place of the return address.
    Entry,
    /// The result of the instruction that ends here and clears the low bits of an address.
    Aligned(i64),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Address {
    base: Base,
    offset: i64,
}

impl Address {
    fn plus(self, offset: i64) -> Address {
        Address {
            base: self.base,
            offset: self.offset.wrapping_add(offset),
        }
    }

    /// The distance from another address, if it is known.
    fn from(self, other: Address) -> Option<i64> {
        let same = self.base == other.base;
        same.then(|| self.offset.wrapping_sub(other.offset))
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Value {
    Unknown,
    /// The value that this register had at the start of the function.
    Kept(u8),
    Address(Address),
    /// The address of a place in the code.
    Label(Labels),
}

impl Value {
    /// Joins the addresses of labels, and returns whether the value is another one. Returns
    /// nothing for other values.
    ///
    /// Nobody saves a register that a call may change, so its first value only matters as the
    /// address of a label from the caller.
    fn join(&mut self, other: Value, groups: &mut Groups) -> Option<bool> {
        let free = |value| matches!(value, Value::Kept(number) if VOLATILE >> number & 1 != 0);
        match (*self, other) {
            (Value::Label(one), Value::Label(two)) => {
                let all = groups.join(one, two);
                *self = all.map_or(Value::Unknown, Value::Label);
                return Some(all != Some(one));
            }
            (Value::Label(_), other) if free(other) => {}
            (old, Value::Label(_)) if free(old) => {
                *self = other;
                return Some(true);
            }
            _ => return None,
        }
        Some(false)
    }
}

/// The places in the code whose address a register may have.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Labels {
    One(i64),
    /// The number of a list in [`Groups`].
    Many(usize),
}

/// The lists of places for registers with one of several addresses.
#[derive(Default)]
pub(super) struct Groups {
    lists: Vec<Rc<[i64]>>,
    numbers: HashMap<Rc<[i64]>, usize>,
    /// The steps that nobody has counted yet.
    pub(super) steps: usize,
    /// The bytes that nobody has counted yet.
    pub(super) bytes: usize,
}

impl Groups {
    /// The places of both, or nothing if there are too many.
    fn join(&mut self, one: Labels, two: Labels) -> Option<Labels> {
        if one == two {
            return Some(one);
        }
        let mut places = self.members(one);
        let count = places.len();
        places.extend(self.members(two));
        self.steps = self.steps.saturating_add(places.len());
        places.sort_unstable();
        places.dedup();
        if places.len() == count {
            return Some(one);
        }
        if places.len() > MOST_LABELS {
            return None;
        }
        if let Some(number) = self.numbers.get(places.as_slice()) {
            return Some(Labels::Many(*number));
        }
        let number = self.lists.len();
        let size = places.len().saturating_mul(8).saturating_add(64);
        self.bytes = self.bytes.saturating_add(size);
        let list: Rc<[i64]> = places.into();
        self.lists.push(Rc::clone(&list));
        self.numbers.insert(list, number);
        Some(Labels::Many(number))
    }

    /// The places in order.
    pub(super) fn members(&self, labels: Labels) -> Vec<i64> {
        match labels {
            Labels::One(place) => vec![place],
            Labels::Many(number) => {
                let list = self.lists.get(number);
                list.map_or_else(Vec::new, |list| list.to_vec())
            }
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Saved {
    General(u8),
    Vector(u8),
    /// An address relative to the return address.
    Address(i64),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Slot {
    address: Address,
    size: i64,
    value: Saved,
}

/// Registers that only some of the ways to a label after a call have on the stack.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Split {
    /// The point of the label.
    pub(super) label: usize,
    /// The label after an `int3` that one of the ways goes through.
    pub(super) after: Option<usize>,
    /// Those of them that are still in place, with the ones of vectors in the upper half.
    registers: u32,
}

impl Split {
    pub(super) fn new(label: usize, after: Option<usize>) -> Split {
        Split {
            label,
            after,
            registers: 0,
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct State {
    registers: [Value; 16],
    /// The registers of vectors that still have the values of the caller.
    vectors: u16,
    /// The oldest one is the first.
    slots: Vec<Slot>,
    /// The registers that a call may have changed although the calling convention keeps them. The
    /// function still saves them as if they were the ones of the caller.
    doubt: u16,
    /// The registers whose value went somewhere else while it was in doubt.
    passed: u16,
    /// The point where this state started as a guess. Nothing if there is another way to get here.
    pub(super) guess: Option<usize>,
    /// The first label where this state went on after an `int3` or a call at the end of a point.
    /// Nothing if there is another way to get here.
    pub(super) stop: Option<usize>,
    /// The first of these labels that comes after an `int3`. The state may have gone on after calls
    /// before that.
    pub(super) int3: Option<usize>,
    split: Option<Split>,
}

/// The table for a range without a prologue.
#[derive(Clone, Debug, Default, PartialEq, Eq, Hash)]
pub(super) struct Info {
    /// The register with the address of the frame, and the distance in the upper bits.
    frame: u8,
    codes: Vec<u16>,
}

impl Info {
    pub(super) fn is_empty(&self) -> bool {
        self.codes.is_empty()
    }

    pub(super) fn write(&self, version: u8, out: &mut Vec<u8>) {
        // There are far fewer codes than 255.
        out.extend([version, 0, self.codes.len() as u8, self.frame]);
        for code in &self.codes {
            out.extend(code.to_le_bytes());
        }
        if self.codes.len() % 2 != 0 {
            out.extend([0, 0]);
        }
    }

    /// Adds a code for the start of the function, so the first byte stays 0.
    fn code(&mut self, operation: u8, info: u8) {
        self.codes
            .push(u16::from_le_bytes([0, operation | info << 4]));
    }

    /// Adds a register at a distance from the frame.
    fn save(&mut self, operation: u8, scale: u32, register: u8, distance: u32) {
        let scaled = distance.checked_div(scale).unwrap_or(0);
        match u16::try_from(scaled) {
            Ok(short) if scaled.wrapping_mul(scale) == distance => {
                self.code(operation, register);
                self.codes.push(short);
            }
            _ => {
                self.code(operation | 1, register);
                self.codes
                    .extend([distance as u16, (distance >> 16) as u16]);
            }
        }
    }

    /// Adds a part of the stack. The size is a multiple of 8.
    fn allocate(&mut self, size: u32) {
        match size / 8 {
            0 => {}
            count @ 1..=16 => self.code(UWOP_ALLOC_SMALL, (count as u8).wrapping_sub(1)),
            count => match u16::try_from(count) {
                Ok(count) => {
                    self.code(UWOP_ALLOC_LARGE, 0);
                    self.codes.push(count);
                }
                Err(_) => {
                    self.code(UWOP_ALLOC_LARGE, 1);
                    self.codes.extend([size as u16, (size >> 16) as u16]);
                }
            },
        }
    }
}

impl State {
    /// The state at the start of a function.
    pub(super) fn entry() -> State {
        let mut registers = std::array::from_fn(|number| Value::Kept(number as u8));
        if let Some(register) = registers.get_mut(usize::from(RSP)) {
            *register = Value::Address(Address {
                base: Base::Entry,
                offset: 0,
            });
        }
        State {
            registers,
            vectors: u16::MAX,
            slots: Vec::new(),
            doubt: 0,
            passed: 0,
            guess: None,
            stop: None,
            int3: None,
            split: None,
        }
    }

    /// The state at a place that code in another section comes to with something on the stack.
    pub(super) fn unknown() -> State {
        State {
            registers: [Value::Unknown; 16],
            vectors: 0,
            slots: Vec::new(),
            doubt: 0,
            passed: 0,
            guess: None,
            stop: None,
            int3: None,
            split: None,
        }
    }

    /// The memory that it takes.
    pub(super) fn size(&self) -> usize {
        let slots = self.slots.capacity();
        let slots = slots.saturating_mul(std::mem::size_of::<Slot>());
        slots.saturating_add(std::mem::size_of::<State>())
    }

    /// The registers that the caller has to find as they were, and that may be different now.
    pub(super) fn lost(&self) -> u16 {
        self.changed() | (self.doubt | self.passed) & KEPT
    }

    /// Those of them that are different for sure, or that nobody knows.
    fn changed(&self) -> u16 {
        let lost = |(number, value): &(u8, &Value)| **value != Value::Kept(*number);
        let values = (0..).zip(&self.registers).filter(lost);
        values.fold(0, |all, (number, _)| all | bit(number)) & KEPT
    }

    /// The registers of the caller on the stack. Those of vectors are in the upper half.
    fn on_stack(&self) -> u32 {
        let slots = self.slots.iter().map(|slot| match slot.value {
            Saved::General(register) => u32::from(bit(register)),
            Saved::Vector(register) => u32::from(bit(register)) << 16,
            Saved::Address(_) => 0,
        });
        slots.fold(0, |all, one| all | one)
    }

    /// The registers of the caller that are neither in place nor on the stack.
    fn missing(&self) -> u32 {
        let vectors = u32::from(!self.vectors & KEPT_VECTORS) << 16;
        (u32::from(self.lost()) | vectors) & !self.on_stack()
    }

    /// Those of them that are different for sure, or that nobody knows.
    fn gone(&self) -> u32 {
        let vectors = u32::from(!self.vectors & KEPT_VECTORS) << 16;
        (u32::from(self.changed()) | vectors) & !self.on_stack()
    }

    /// The label where only some of the ways had a register on the stack, if that register is gone
    /// now. No function does that, so the call before the label never returns.
    pub(super) fn take_proof(&mut self) -> Option<Split> {
        let split = self.split?;
        if split.registers & self.gone() == 0 {
            return None;
        }
        self.split.take()
    }

    /// Whether no code can go on from both states, because together they lose the caller or a
    /// register that each of them still has. The top of the stack is at one place at every label. The
    /// same place with different registers in it means two functions with stacks of the same size.
    pub(super) fn excludes(&self, other: &State) -> bool {
        if self == other {
            return false;
        }
        let tops = self.address(RSP).zip(other.address(RSP));
        if tops.is_some_and(|(top, other)| top != other) {
            return true;
        }
        let differs = |slot: &Slot| {
            let mut others = other.slots.iter();
            others.any(|one| match (slot.value, one.value) {
                (Saved::General(first), Saved::General(second)) => {
                    slot.address == one.address && first != second
                }
                _ => false,
            })
        };
        if self.slots.iter().any(differs) {
            return true;
        }
        let mut both = self.clone();
        both.merge(other, None, &mut Groups::default());
        both.missing() & !(self.missing() | other.missing()) != 0
            || both.describe().is_none() && self.describe().is_some() && other.describe().is_some()
    }

    /// Whether the top of the stack is at the same place in both states.
    pub(super) fn same_top(&self, other: &State) -> bool {
        self.get(RSP) == other.get(RSP)
    }

    /// Whether there is less on the stack than in the other state.
    pub(super) fn is_above(&self, other: &State) -> bool {
        let tops = self.address(RSP).zip(other.address(RSP));
        tops.is_some_and(|(top, other)| top.from(other).is_some_and(|distance| distance > 0))
    }

    fn get(&self, register: u8) -> Value {
        let value = self.registers.get(usize::from(register));
        value.copied().unwrap_or(Value::Unknown)
    }

    fn set(&mut self, register: u8, value: Value) {
        if let Some(old) = self.registers.get_mut(usize::from(register)) {
            *old = value;
        }
        self.doubt &= !bit(register);
        if register == RSP {
            self.drop_free();
        }
    }

    fn address(&self, register: u8) -> Option<Address> {
        match self.get(register) {
            Value::Address(address) => Some(address),
            _ => None,
        }
    }

    /// Forgets the slots below the top of the stack, as an interrupt may overwrite them.
    fn drop_free(&mut self) {
        let Some(top) = self.address(RSP) else {
            return;
        };
        self.slots.retain(|slot| match slot.address.from(top) {
            Some(distance) => distance >= 0,
            // The aligned part of the stack is below the rest.
            None => top.base != Base::Entry,
        });
    }

    pub(super) fn uses_stack(&self) -> bool {
        self.address(RSP).is_some_and(|top| {
            top != Address {
                base: Base::Entry,
                offset: 0,
            }
        })
    }

    /// The places in the code whose address this register may have.
    pub(super) fn label(&self, register: Option<u8>) -> Option<Labels> {
        match self.get(register?) {
            Value::Label(labels) => Some(labels),
            _ => None,
        }
    }

    /// Whether the top of the stack is not at the return address, or nobody knows where it is.
    pub(super) fn may_use_stack(&self) -> bool {
        self.uses_stack() || self.address(RSP).is_none()
    }

    /// Adds the addresses of labels that a function gets in registers from this state. Returns
    /// whether there is a new one.
    pub(super) fn receive(&mut self, other: &State, groups: &mut Groups) -> bool {
        let mut changed = false;
        for (value, other) in self.registers.iter_mut().zip(&other.registers) {
            if let Value::Label(_) = other {
                changed |= value.join(*other, groups).unwrap_or(false);
            }
        }
        changed
    }

    /// Whether one of these registers contains an address in the stack.
    pub(super) fn has_address(&self, registers: u16) -> bool {
        let mut values = self.registers.iter().enumerate();
        registers != 0
            && values.any(|(number, value)| {
                registers >> number & 1 != 0 && matches!(value, Value::Address(_))
            })
    }

    /// Keeps only what is true in both states. At a label after a call it notes the registers that
    /// only one of them has on the stack. Returns whether something is different now.
    pub(super) fn merge(
        &mut self,
        other: &State,
        label: Option<Split>,
        groups: &mut Groups,
    ) -> bool {
        let mut changed = false;
        let gone = self.gone() | other.gone();
        let on_stack = self.on_stack() | other.on_stack();
        for (value, other) in self.registers.iter_mut().zip(&other.registers) {
            changed |= value.join(*other, groups).unwrap_or_else(|| {
                let differs = *value != *other && *value != Value::Unknown;
                if differs {
                    *value = Value::Unknown;
                }
                differs
            });
        }
        let vectors = self.vectors & other.vectors;
        changed |= vectors != self.vectors;
        self.vectors = vectors;
        for (mask, other) in [
            (&mut self.doubt, other.doubt),
            (&mut self.passed, other.passed),
        ] {
            changed |= other & !*mask != 0;
            *mask |= other;
        }
        if other.guess.is_none() {
            changed |= self.guess.take().is_some();
        }
        if other.stop.is_none() {
            changed |= self.stop.take().is_some();
        }
        if other.int3.is_none() {
            changed |= self.int3.take().is_some();
        }
        let count = self.slots.len();
        self.slots.retain(|slot| other.slots.contains(slot));
        changed |= count != self.slots.len();
        let registers = on_stack & !self.on_stack();
        let label = label.filter(|_| registers & !gone != 0);
        let label = label.map(|label| Split { registers, ..label });
        changed | self.join_splits([other.split, label], gone)
    }

    /// Adds registers of the same label, without those that are gone in one of the states.
    fn join_splits(&mut self, others: [Option<Split>; 2], gone: u32) -> bool {
        let old = self.split;
        for other in others.into_iter().flatten() {
            let split = self.split.get_or_insert(other);
            if split.label == other.label {
                split.registers |= other.registers;
                split.after = split.after.and(other.after);
            }
        }
        self.split = self.split.and_then(|split| {
            let registers = split.registers & !gone;
            (registers != 0).then_some(Split { registers, ..split })
        });
        old != self.split
    }

    /// The memory has something else now.
    fn overwrite(&mut self, address: Address, size: i64) {
        self.slots.retain(|slot| match slot.address.from(address) {
            Some(distance) => distance >= size || distance.saturating_add(slot.size) <= 0,
            None => true,
        });
    }

    fn store(&mut self, address: Option<Address>, size: i64, value: Option<Saved>) {
        let Some(address) = address else {
            return;
        };
        let slot = value.map(|value| Slot {
            address,
            size,
            value,
        });
        if let Some(slot) = slot {
            if self.slots.contains(&slot) {
                return;
            }
        }
        self.overwrite(address, size);
        let Some(slot) = slot else {
            return;
        };
        if self.slots.len() < MOST_SLOTS {
            self.slots.push(slot);
        }
    }

    fn saved(&self, register: u8) -> Option<Saved> {
        match self.get(register) {
            Value::Kept(number) if KEPT >> number & 1 != 0 => Some(Saved::General(number)),
            Value::Address(Address {
                base: Base::Entry,
                offset,
            }) => Some(Saved::Address(offset)),
            _ => None,
        }
    }

    fn load(&self, address: Option<Address>) -> Value {
        let found = self.slots.iter().find(|slot| Some(slot.address) == address);
        match found.map(|slot| slot.value) {
            Some(Saved::General(number)) => Value::Kept(number),
            Some(Saved::Address(offset)) => Value::Address(Address {
                base: Base::Entry,
                offset,
            }),
            _ => Value::Unknown,
        }
    }

    fn add(&mut self, register: u8, value: i64) {
        let address = self.address(register);
        let value = address.map_or(Value::Unknown, |old| Value::Address(old.plus(value)));
        self.set(register, value);
    }

    fn push(&mut self, value: Option<Saved>, size: i64) {
        self.add(RSP, size.wrapping_neg());
        self.store(self.address(RSP), size, value);
    }

    fn pop(&mut self, register: Option<u8>, size: i64) {
        let value = self.load(self.address(RSP));
        self.add(RSP, size);
        if let Some(register) = register {
            let value = if size == 8 { value } else { Value::Unknown };
            self.set(register, value);
        }
    }

    /// Goes over an instruction that ends at `end`.
    pub(super) fn apply(&mut self, op: Op, end: i64) {
        let at = |state: &State, place: super::decode::Place| {
            let base = state.address(place.base);
            base.map(|base| base.plus(place.offset))
        };
        let copied = match op {
            Op::Push(Some(from), _) | Op::Store(from, _) | Op::Move { from, .. } => bit(from),
            Op::Swap(one, two) => bit(one) | bit(two),
            Op::Enter(_) => bit(RBP),
            _ => 0,
        };
        self.passed |= self.doubt & copied;
        match op {
            Op::Push(register, size) => {
                let value = register.filter(|_| size == 8);
                let value = value.and_then(|register| self.saved(register));
                self.push(value, i64::from(size));
            }
            Op::Pop(register, size) => self.pop(register, i64::from(size)),
            Op::PopTo(place, size) => {
                self.pop(None, i64::from(size));
                self.store(at(self, place), i64::from(size), None);
            }
            Op::Move { to, from } => self.set(to, self.get(from)),
            Op::Swap(one, two) => {
                let (first, second) = (self.get(one), self.get(two));
                self.set(one, second);
                self.set(two, first);
            }
            Op::Add(register, value) => self.add(register, value),
            Op::Align(register) => {
                let base = Base::Aligned(end);
                let known = self.address(register).is_some();
                // In a loop these are the values of the round before.
                for value in &mut self.registers {
                    if matches!(value, Value::Address(address) if address.base == base) {
                        *value = Value::Unknown;
                    }
                }
                self.slots.retain(|slot| slot.address.base != base);
                let address = Address { base, offset: 0 };
                let value = if known {
                    Value::Address(address)
                } else {
                    Value::Unknown
                };
                self.set(register, value);
            }
            Op::Address(to, place) => {
                let value = at(self, place).map_or(Value::Unknown, Value::Address);
                self.set(to, value);
            }
            Op::Label(to, target) => self.set(to, Value::Label(Labels::One(target))),
            Op::Load(to, place) => self.set(to, self.load(at(self, place))),
            Op::Store(from, place) => {
                self.store(at(self, place), 8, self.saved(from));
            }
            Op::LoadVector(to, place) => {
                let address = at(self, place);
                let same = self
                    .slots
                    .iter()
                    .any(|slot| Some(slot.address) == address && slot.value == Saved::Vector(to));
                let bit = 1u16.checked_shl(u32::from(to)).unwrap_or(0);
                self.vectors = if same {
                    self.vectors | bit
                } else {
                    self.vectors & !bit
                };
            }
            Op::StoreVector(from, place, size) => {
                let kept = from >= 6 && self.vectors >> from.min(15) & 1 != 0;
                let value = kept.then_some(Saved::Vector(from));
                self.store(at(self, place), i64::from(size), value);
            }
            Op::Write(place, Some(size), general) => {
                self.store(at(self, place), i64::from(size), None);
                self.change(general);
            }
            Op::Write(place, None, general) => {
                let address = at(self, place);
                let reached = |slot: &Slot| {
                    let distance = address.and_then(|address| slot.address.from(address));
                    distance.is_some_and(|distance| distance.saturating_add(slot.size) > 0)
                };
                if self.slots.iter().any(reached) {
                    *self = State::unknown();
                }
                self.change(general);
            }
            Op::Change { general, vector } => {
                self.vectors &= !vector;
                self.change(general);
            }
            // The changes of a call are in `Flow::apply`.
            Op::Jump { .. } => self.change(op.changes().unwrap_or(0)),
            Op::Enter(size) => {
                self.push(self.saved(RBP), 8);
                self.set(RBP, self.get(RSP));
                self.add(RSP, size.wrapping_neg());
            }
            Op::Leave => {
                self.set(RSP, self.get(RBP));
                self.pop(Some(RBP), 8);
            }
            Op::Data => {
                *self = State::unknown();
            }
            Op::Call(_)
            | Op::Outside { .. }
            | Op::Indirect(_)
            | Op::End
            | Op::Return
            | Op::Release => {}
        }
    }

    /// Goes over a call that may change these registers.
    pub(super) fn call(&mut self, registers: u16) {
        let mut doubt = 0;
        for (number, value) in (0..).zip(&self.registers) {
            if *value == Value::Kept(number) {
                doubt |= bit(number);
            }
        }
        doubt &= registers & KEPT;
        self.change(registers & !doubt);
        self.doubt |= doubt;
    }

    fn change(&mut self, registers: u16) {
        for (number, value) in self.registers.iter_mut().enumerate() {
            if registers >> number & 1 != 0 {
                *value = Value::Unknown;
            }
        }
    }

    /// The table for this state, unless the return address or a saved register is out of reach.
    pub(super) fn describe(&self) -> Option<Info> {
        let top = self.address(RSP);
        if let Some(top) = top {
            if top.base == Base::Entry {
                return self.table(top, top.offset, Info::default());
            }
            // The old top of the stack is in the memory.
            for slot in &self.slots {
                if let (Saved::Address(old), Some(distance)) = (slot.value, slot.address.from(top))
                {
                    let mut info = Info::default();
                    if let Ok(distance) = u32::try_from(distance) {
                        info.save(UWOP_SAVE_NONVOL, 8, RSP, distance);
                        let info = self.table(top, old, info);
                        if info.is_some() {
                            return info;
                        }
                    }
                }
            }
        }
        FRAMES.iter().find_map(|register| {
            debug_assert!(*register != RAX);
            let address = self.address(*register)?;
            if address.base != Base::Entry {
                return None;
            }
            // The lowest slot. Distances from the frame can not be negative.
            let slots = self.slots.iter().map(|slot| slot.address);
            let entry = slots.filter(|address| address.base == Base::Entry);
            let lowest = entry.map(|address| address.offset).min().unwrap_or(0);
            let steps = address.offset.saturating_sub(lowest.min(0)).max(0);
            let count = steps.saturating_add(15).checked_div(16)?.min(15);
            let frame = address.plus(count.wrapping_mul(-16));
            let mut info = Info {
                frame: *register | (count as u8) << 4,
                codes: Vec::new(),
            };
            info.code(UWOP_SET_FPREG, 0);
            self.table(frame, frame.offset, info)
        })
    }

    /// Adds the slots to a table. The frame is the address that distances count from, and `top`
    /// is the top of the stack relative to the return address after the first code.
    ///
    /// The codes before the last part only read registers. The last part goes up to the return
    /// address. The order of all codes is that of undoing them.
    fn table(&self, frame: Address, top: i64, mut info: Info) -> Option<Info> {
        if top > 0 || top % 8 != 0 {
            return None;
        }
        // The first code of a saved `rsp` has to come after the others.
        let first = if info.frame == 0 {
            std::mem::take(&mut info.codes)
        } else {
            Vec::new()
        };
        let mut pushed = Vec::new();
        // The first copy of a register is the one from the prologue. Another one is as good.
        let mut done = Vec::new();
        for slot in &self.slots {
            if done.contains(&slot.value) {
                continue;
            }
            let distance = slot.address.from(frame);
            let distance = distance.and_then(|distance| u32::try_from(distance).ok());
            let offset = slot.address.offset;
            match slot.value {
                Saved::Address(_) => {}
                // Only a filter of exceptions sees that this one is missing.
                Saved::Vector(register) => {
                    let Some(distance) = distance else {
                        continue;
                    };
                    info.save(UWOP_SAVE_XMM128, 16, register, distance);
                }
                Saved::General(register) => {
                    let above = slot.address.base == Base::Entry && (top..0).contains(&offset);
                    if above && offset % 8 == 0 {
                        pushed.push((offset, register));
                    } else {
                        let Some(distance) = distance else {
                            continue;
                        };
                        info.save(UWOP_SAVE_NONVOL, 8, register, distance);
                    }
                }
            }
            done.push(slot.value);
        }
        // Every saved register needs a copy within reach.
        let general = |slot: &&Slot| matches!(slot.value, Saved::General(_));
        let mut general = self.slots.iter().filter(general);
        if !general.all(|slot| done.contains(&slot.value)) {
            return None;
        }
        info.codes.extend(first);
        pushed.sort_unstable();
        let mut place = top;
        for (offset, register) in pushed {
            info.allocate(u32::try_from(offset.wrapping_sub(place)).ok()?);
            info.code(UWOP_PUSH_NONVOL, register);
            place = offset.wrapping_add(8);
        }
        info.allocate(u32::try_from(place.wrapping_neg()).ok()?);
        Some(info)
    }
}
