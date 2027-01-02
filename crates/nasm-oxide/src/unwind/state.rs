//! What is known about the stack at one place, and the table that tells it to others.

use super::Table;
use super::decode::{Abi, Op, RAX, RBP, RSP, bit};
use super::frames::{Frame, Row, Rule};
use std::collections::HashMap;
use std::rc::Rc;

/// The registers of vectors that a function has to keep on Windows, `xmm6` to `xmm15`.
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
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
enum Base {
    /// The place of the return address.
    Entry,
    /// The result of the instruction that ends here and clears the low bits of an address.
    Aligned(i64),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct Address {
    base: Base,
    offset: i64,
}

impl Address {
    pub(super) fn plus(self, offset: i64) -> Address {
        Address {
            base: self.base,
            offset: self.offset.wrapping_add(offset),
        }
    }

    /// The distance from another address, if it is known.
    pub(super) fn from(self, other: Address) -> Option<i64> {
        let same = self.base == other.base;
        same.then(|| self.offset.wrapping_sub(other.offset))
    }

    /// Whether it is relative to the result of the instruction that ends here.
    pub(super) fn is_aligned(self, end: i64) -> bool {
        self.base == Base::Aligned(end)
    }

    /// The distance from the address of the frame, which is 8 more than that of the return address.
    pub(super) fn in_frame(self) -> Option<i64> {
        (self.base == Base::Entry).then(|| self.offset.wrapping_sub(8))
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Value {
    Unknown,
    /// The value that this register had at the start of the function.
    Kept(u8),
    Address(Address),
    /// The address that this register had before a call that may change it. The register may still
    /// have it. Never there on Windows.
    Was(Address),
    /// The address of a place in the code.
    Label(Labels),
}

impl Value {
    /// Joins the addresses of labels, and an address with the same one from before a call. Returns
    /// whether the value is another one, or nothing for other values.
    ///
    /// Nobody saves a register that a call may change, so its first value only matters as the
    /// address of a label from the caller.
    fn join(&mut self, other: Value, abi: Abi, groups: &mut Groups) -> Option<bool> {
        let volatile = abi.volatile();
        let free = |value| matches!(value, Value::Kept(number) if volatile >> number & 1 != 0);
        match (*self, other) {
            (Value::Label(one), Value::Label(two)) => {
                let all = groups.join(one, two);
                *self = all.map_or(Value::Unknown, Value::Label);
                return Some(all != Some(one));
            }
            (Value::Address(one), Value::Was(two)) if one == two => {
                *self = other;
                return Some(true);
            }
            (Value::Was(one), Value::Address(two)) if one == two => {}
            (Value::Label(_), other) if free(other) => {}
            (old, Value::Label(_)) if free(old) => {
                *self = other;
                return Some(true);
            }
            _ => return None,
        }
        Some(false)
    }

    /// Moves an address.
    fn plus(self, offset: i64) -> Value {
        match self {
            Value::Address(address) => Value::Address(address.plus(offset)),
            Value::Was(address) => Value::Was(address.plus(offset)),
            _ => Value::Unknown,
        }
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

/// What the top of the stack did since the function wrote a slot. It only gets worse until the
/// function writes the slot again.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
enum Wear {
    /// It never went from below the slot to above it. On Windows every slot is like this.
    Fresh,
    /// It went above the slot, which is still below it.
    Left,
    /// It may be below the slot again, so the function may use the memory for something else.
    Reused,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Slot {
    address: Address,
    size: i64,
    value: Saved,
    wear: Wear,
    /// Whether a call may have changed the register since the function wrote the slot. Always false
    /// on Windows.
    called: bool,
    /// Whether the register had its value back when the function saved it at another place. The
    /// function may use the memory for something else since then. Always false on Windows.
    stale: bool,
    /// Whether the memory may have something else by now. The function may no longer need the slot,
    /// and there was a write to an address that nobody knows. Always false on Windows.
    hidden: bool,
}

impl Slot {
    /// Whether both have the same value at the same place.
    fn is_same(&self, other: &Slot) -> bool {
        (self.address, self.size, self.value) == (other.address, other.size, other.value)
    }

    /// Whether the function may no longer need the slot, whatever the register has.
    fn is_left(&self) -> bool {
        self.wear != Wear::Fresh || self.stale
    }

    /// Whether this slot is below an address, as far as that is known.
    fn is_below(&self, address: Option<Address>) -> bool {
        let distance = address.and_then(|address| self.address.from(address));
        distance.is_some_and(|distance| distance < 0)
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct State {
    abi: Abi,
    registers: [Value; 16],
    /// The registers of vectors that still have the values of the caller.
    vectors: u16,
    /// Those with the same value are in the order of trust, usually the oldest one first.
    slots: Vec<Slot>,
    /// The registers that a call may have changed although the calling convention keeps them. The
    /// function still saves them as if they were the ones of the caller.
    doubt: u16,
    /// The registers whose value went somewhere else while it was in doubt.
    passed: u16,
    /// The point where this state started as a guess. Nothing if there is another way to get here.
    pub(super) guess: Option<usize>,
    /// Whether every way to get here goes on after an `int3` at the end of a point.
    pub(super) int3: bool,
    /// The general registers that were on the stack on some of the ways to get here only, or that
    /// came from a place on the stack where nobody knows the value.
    forgotten: u16,
    /// Those of them that had such a place, or one that no table can name. A variable of the
    /// function in a register does not count.
    stray: u16,
    /// The general registers that got the value of the caller back after their last way to the
    /// stack, so the memory there may have something else by now. The bit of `rsp` stands for the
    /// old top of the stack in any register. Always 0 on Windows.
    restored: u16,
    /// The general registers with an unknown value that may be the one of the caller. Always 0 on
    /// Windows.
    maybe: u16,
    /// Whether an address in the stack may be somewhere else than in `rsp`. Always false on
    /// Windows.
    shared: bool,
}

/// The table of Windows for a range without a prologue.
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
    pub(super) fn entry(abi: Abi) -> State {
        let mut registers = std::array::from_fn(|number| Value::Kept(number as u8));
        if let Some(register) = registers.get_mut(usize::from(RSP)) {
            *register = Value::Address(Address {
                base: Base::Entry,
                offset: 0,
            });
        }
        State {
            abi,
            registers,
            vectors: abi.vectors(),
            slots: Vec::new(),
            doubt: 0,
            passed: 0,
            guess: None,
            int3: false,
            forgotten: 0,
            stray: 0,
            restored: 0,
            maybe: 0,
            shared: false,
        }
    }

    /// The state at a place that code in another section comes to with something on the stack.
    pub(super) fn unknown(abi: Abi) -> State {
        State {
            abi,
            registers: [Value::Unknown; 16],
            vectors: 0,
            slots: Vec::new(),
            doubt: 0,
            passed: 0,
            guess: None,
            int3: false,
            forgotten: 0,
            stray: 0,
            restored: 0,
            maybe: 0,
            shared: abi == Abi::SystemV,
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
        self.changed() | (self.doubt | self.passed) & self.abi.kept()
    }

    /// Those of them that are different for sure, or that nobody knows.
    fn changed(&self) -> u16 {
        let lost = |(number, value): &(u8, &Value)| **value != Value::Kept(*number);
        let values = (0..).zip(&self.registers).filter(lost);
        values.fold(0, |all, (number, _)| all | bit(number)) & self.abi.kept()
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

    /// The general registers with a place on the stack that the other state does not have.
    fn saves_without(&self, other: &State) -> u16 {
        let slots = self.slots.iter().filter(|slot| !other.has(slot));
        slots.fold(0, |all, slot| match slot.value {
            Saved::General(register) => all | bit(register),
            _ => all,
        })
    }

    fn has(&self, slot: &Slot) -> bool {
        self.slots.iter().any(|one| one.is_same(slot))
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

    /// Whether a general register may only be on the stack, and only on some of the ways to get
    /// here, or nobody knows which slot has its value. No table is right then.
    pub(super) fn is_uncertain(&self) -> bool {
        u32::from(self.forgotten) & self.gone() != 0 || self.unclear() != 0
    }

    /// The general registers that may have their value in a hidden slot or somewhere else.
    fn unclear(&self) -> u16 {
        let (mut good, mut hidden, mut called) = (0, 0, 0);
        for slot in &self.slots {
            let Saved::General(register) = slot.value else {
                continue;
            };
            let register = bit(register);
            if !slot.hidden {
                good |= register;
                continue;
            }
            hidden |= register;
            if slot.called {
                called |= register & !good;
            }
        }
        if hidden == 0 {
            return 0;
        }
        let changed = self.changed();
        // The value in the register or in a newer slot may be from the call.
        let from_call = called & (self.passed | self.doubt) & (changed | self.doubt);
        from_call | hidden & !good & changed
    }

    /// The general registers with one slot whose value is nowhere else.
    fn alone(&self) -> u16 {
        let (mut all, mut several) = (0, 0);
        for slot in &self.slots {
            if let Saved::General(register) = slot.value {
                several |= all & bit(register);
                all |= bit(register);
            }
        }
        all & !several & !self.elsewhere()
    }

    /// Those of them that have another value. A function gives back what it got, so it still needs
    /// their slots, and nothing else is there.
    fn needed(&self) -> u16 {
        self.alone() & self.changed() & !self.maybe
    }

    /// Tells which slots may have something else after a write to this address, or after one to an
    /// address that nobody knows. A function never writes to a slot that it still needs.
    fn hits(&self, address: Option<Address>) -> impl Fn(&Slot) -> bool + use<> {
        let needed = self.needed();
        let back = self.restored & (!self.changed() | self.maybe);
        move |slot| {
            let Saved::General(register) = slot.value else {
                return false;
            };
            // The write is either next to the slot, or the slot is gone already.
            let apart = address.is_some_and(|address| slot.address.from(address).is_some());
            let left = slot.is_left() || back & bit(register) != 0;
            !slot.hidden && !apart && left && needed & bit(register) == 0
        }
    }

    /// Goes over a write to this address, or to one that nobody knows.
    fn spoil(&mut self, address: Option<Address>) {
        if self.slots.is_empty() {
            return;
        }
        let hits = self.hits(address);
        for slot in &mut self.slots {
            slot.hidden |= hits(slot);
        }
    }

    /// Whether a write may go to the stack if its address is from these registers and not known.
    fn reaches(&self, registers: u16) -> bool {
        let mut values = (0..).zip(&self.registers);
        values.any(|(number, value)| {
            registers & bit(number) != 0
                && match value {
                    Value::Address(_) | Value::Was(_) => true,
                    Value::Unknown => self.shared || number == RSP,
                    // The pointers of the caller and of the code go to other places.
                    Value::Kept(_) | Value::Label(_) => false,
                }
        })
    }

    /// Whether the table may be another one after such a write.
    pub(super) fn may_hide(&self, registers: u16) -> bool {
        !self.slots.is_empty() && self.reaches(registers) && self.slots.iter().any(self.hits(None))
    }

    /// The address that a call writes to. Nobody knows it if the call may have an address in the
    /// stack.
    fn called(&self) -> Option<Address> {
        self.address(RSP).filter(|_| !self.shared)
    }

    /// The registers of the caller whose values may be in other registers, or at places that no
    /// table can name.
    fn elsewhere(&self) -> u16 {
        let mut all = self.stray;
        for (number, value) in (0..).zip(&self.registers) {
            if let Value::Kept(kept) = value {
                if *kept != number {
                    all |= bit(*kept);
                }
            }
        }
        all
    }

    /// Whether no code can go on from both states, because together they lose the caller or a
    /// register that each of them still has. The same place with different registers in it means
    /// two functions with stacks of the same size.
    pub(super) fn excludes(&self, other: &State) -> bool {
        if self == other {
            return false;
        }
        let differs = |slot: &Slot| {
            let mut others = other.slots.iter();
            others.any(|one| match (slot.value, one.value) {
                (Saved::General(first), Saved::General(second)) => {
                    let left = slot.is_left() || one.is_left();
                    slot.address == one.address && first != second && !left
                }
                _ => false,
            })
        };
        if self.slots.iter().any(differs) {
            return true;
        }
        let mut both = self.clone();
        both.merge(other, &mut Groups::default());
        both.missing() & !(self.missing() | other.missing()) != 0
            || both.describe().is_none() && self.describe().is_some() && other.describe().is_some()
    }

    /// Whether the top of the stack is at the same place in both states.
    pub(super) fn same_top(&self, other: &State) -> bool {
        self.get(RSP) == other.get(RSP)
    }

    fn get(&self, register: u8) -> Value {
        let value = self.registers.get(usize::from(register));
        value.copied().unwrap_or(Value::Unknown)
    }

    fn set(&mut self, register: u8, value: Value) {
        let top = self.address(RSP);
        // The top of the stack is either known or not.
        let value = match value {
            Value::Was(_) if register == RSP => Value::Unknown,
            value => value,
        };
        if let Some(old) = self.registers.get_mut(usize::from(register)) {
            *old = value;
        }
        self.doubt &= !bit(register);
        if value == Value::Kept(register) {
            self.note_restored(bit(register));
        }
        self.note_changed(bit(register));
        if register == RSP {
            self.drop_free(self.abi.red_zone());
            self.note_top(top);
        }
    }

    /// Notes that the values of the caller are in these registers again.
    fn note_restored(&mut self, registers: u16) {
        if self.abi == Abi::SystemV {
            self.restored |= registers;
        }
    }

    /// Notes that these registers have new values for sure. If one has its old value in one slot
    /// only, nothing else can be there.
    fn note_changed(&mut self, registers: u16) {
        self.maybe &= !registers;
        if self.slots.iter().any(|slot| slot.hidden) {
            let needed = self.needed() & registers;
            for slot in &mut self.slots {
                if let Saved::General(register) = slot.value {
                    slot.hidden &= needed & bit(register) == 0;
                }
            }
        }
    }

    /// Notes what a move of the top of the stack from this address means for the slots. A register
    /// may still have its value in a reused slot. The old top of the stack has to be somewhere
    /// else, as the wrong one would lose all callers.
    fn note_top(&mut self, old: Option<Address>) {
        let top = self.address(RSP);
        for slot in &mut self.slots {
            if slot.is_below(top) {
                if !slot.is_below(old) {
                    slot.wear = slot.wear.max(Wear::Left);
                }
            } else if slot.wear == Wear::Left {
                slot.wear = Wear::Reused;
            }
        }
        let is_top = |slot: &Slot| matches!(slot.value, Saved::Address(_));
        self.slots
            .retain(|slot| slot.wear != Wear::Reused || !is_top(slot));
    }

    /// Whether a register has the value of the caller for sure.
    fn is_in_place(&self, register: u8) -> bool {
        self.get(register) == Value::Kept(register) && self.doubt & bit(register) == 0
    }

    /// Whether a register has the value of the caller for sure.
    pub(super) fn is_untouched(&self, register: u8) -> bool {
        self.is_in_place(register) && self.maybe & bit(register) == 0
    }

    /// Whether the function saved a register at this address. With `hidden`, the place may have
    /// something else by now.
    pub(super) fn has_saved(&self, register: u8, address: Address, hidden: bool) -> bool {
        let value = Saved::General(register);
        let mut slots = self.slots.iter().filter(|slot| hidden || !slot.hidden);
        slots.any(|slot| slot.address == address && slot.value == value)
    }

    /// Whether a register gets the value of the caller back from this address. A copy from after a
    /// call that changed the register does not count.
    pub(super) fn gives_back(&self, register: u8, address: Address) -> bool {
        let value = Saved::General(register);
        let mut slots = self.slots.iter();
        let number = slots.position(|slot| slot.address == address && slot.value == value);
        number.is_some_and(|number| !self.may_be_from_a_call(register, number))
    }

    /// Whether the value of a register is at this distance from the start of the frame for sure.
    pub(super) fn is_sure(&self, register: u8, distance: i64) -> bool {
        let value = Saved::General(register);
        let mut slots = self.slots.iter().filter(|slot| !slot.hidden);
        self.passed & bit(register) == 0
            && slots.any(|slot| slot.value == value && slot.address.in_frame() == Some(distance))
    }

    /// Whether this address may have something else by now, as the function had the register back and
    /// saved it again somewhere else.
    pub(super) fn has_lost(&self, register: u8, address: Address) -> bool {
        let value = Saved::General(register);
        let mut slots = self.slots.iter();
        !slots.any(|slot| {
            slot.address == address && slot.value == value && !(slot.hidden && slot.stale)
        })
    }

    /// Whether the value of a register left its slots, so they may have something else.
    fn is_restored(&self, register: u8) -> bool {
        self.restored & !(self.doubt | self.passed) & bit(register) != 0
    }

    pub(super) fn address(&self, register: u8) -> Option<Address> {
        match self.get(register) {
            Value::Address(address) => Some(address),
            _ => None,
        }
    }

    /// The same for a register that a function called here had to give back, whether it did or not.
    pub(super) fn address_to_keep(&self, register: u8, kept: u16) -> Option<Address> {
        match self.get(register) {
            Value::Was(address) if kept & bit(register) != 0 => Some(address),
            _ => self.address(register),
        }
    }

    /// Forgets the slots below the top of the stack, as an interrupt may overwrite them. Some bytes
    /// next to the top may be safe.
    fn drop_free(&mut self, safe: i64) {
        let Some(top) = self.address(RSP) else {
            return;
        };
        self.slots.retain(|slot| match slot.address.from(top) {
            Some(distance) => distance >= safe.wrapping_neg(),
            // The aligned part of the stack is below the rest.
            None => top.base != Base::Entry,
        });
    }

    /// Forgets the slots, as the top of the stack comes from somewhere and may be above them.
    fn lose_top(&mut self) {
        self.note_stray(self.on_stack() as u16);
        self.slots.clear();
    }

    /// Notes that these registers have a copy that nobody can follow.
    fn note_stray(&mut self, registers: u16) {
        self.forgotten |= registers;
        self.stray |= registers;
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
                changed |= value.join(*other, self.abi, groups).unwrap_or(false);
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

    /// Keeps only what is true in both states. Returns whether something is different now.
    pub(super) fn merge(&mut self, other: &State, groups: &mut Groups) -> bool {
        let mut changed = false;
        // The register may have another place on the stack now and lose it later.
        let some = self.saves_without(other) | other.saves_without(self);
        let mut maybe = other.maybe;
        if self.abi == Abi::SystemV {
            maybe |= self.changed() ^ other.changed();
        }
        for (value, other) in self.registers.iter_mut().zip(&other.registers) {
            changed |= value.join(*other, self.abi, groups).unwrap_or_else(|| {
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
            (&mut self.forgotten, other.forgotten | some),
            (&mut self.stray, other.stray | some),
            (&mut self.restored, other.restored),
            (&mut self.maybe, maybe),
        ] {
            changed |= other & !*mask != 0;
            *mask |= other;
        }
        if other.guess.is_none() {
            changed |= self.guess.take().is_some();
        }
        changed |= other.shared && !self.shared;
        self.shared |= other.shared;
        changed |= self.int3 && !other.int3;
        self.int3 &= other.int3;
        let count = self.slots.len();
        let mut marked = false;
        self.slots.retain_mut(|slot| {
            let Some(same) = other.slots.iter().find(|one| one.is_same(slot)) else {
                return false;
            };
            marked |= same.wear > slot.wear || same.called && !slot.called;
            marked |= same.stale && !slot.stale || same.hidden && !slot.hidden;
            slot.wear = slot.wear.max(same.wear);
            slot.called |= same.called;
            slot.stale |= same.stale;
            slot.hidden |= same.hidden;
            true
        });
        changed |= marked || count != self.slots.len();
        changed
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
            // This may be the only copy of the register, in a place that no table can name.
            if let Some(Saved::General(register)) = value {
                self.note_stray(bit(register));
            }
            return;
        };
        let mut slot = value.map(|value| Slot {
            address,
            size,
            value,
            wear: Wear::Fresh,
            called: false,
            stale: false,
            hidden: false,
        });
        let register = match value {
            Some(Saved::General(register)) => Some(register),
            Some(Saved::Address(_)) => Some(RSP),
            _ => None,
        };
        // The other slots of a restored register are out of date, so this one comes before them.
        let again = register.filter(|register| self.is_restored(*register));
        if let Some(slot) = slot.filter(|_| again.is_none()) {
            let mut slots = self.slots.iter();
            let good = |same: &Slot| !same.is_left() && !same.hidden;
            if slots.any(|same| good(same) && same.is_same(&slot)) {
                return;
            }
        }
        self.overwrite(address, size);
        self.spoil(Some(address));
        let Some(slot) = &mut slot else {
            return;
        };
        // The older slots may be out of date, and the register may have a value from a call.
        let unsure = again.is_none()
            && matches!(slot.value, Saved::General(register) if self.restored & bit(register) != 0);
        if unsure {
            for one in self.slots.iter_mut().filter(|one| one.value == slot.value) {
                one.stale = true;
                slot.stale = true;
            }
        }
        let slot = *slot;
        if self.slots.len() < MOST_SLOTS {
            let doubt = self.doubt | self.passed;
            let sure = register.is_some_and(|register| doubt & bit(register) == 0);
            let worse = |one: &Slot| one.value == slot.value && (one.is_left() || one.hidden);
            let place = if let Some(register) = again {
                self.restored &= !bit(register);
                if let Saved::General(_) = slot.value {
                    let others = self.slots.iter_mut();
                    for one in others.filter(|one| one.value == slot.value) {
                        one.stale = true;
                    }
                }
                Some(0)
            } else {
                // The older slots stay better than the value from after a call.
                self.slots.iter().position(worse).filter(|_| sure)
            };
            self.slots.insert(place.unwrap_or(self.slots.len()), slot);
        } else if let Saved::General(register) = slot.value {
            self.note_stray(bit(register));
        }
    }

    fn saved(&self, register: u8) -> Option<Saved> {
        match self.get(register) {
            Value::Kept(number) if self.abi.kept() >> number & 1 != 0 => {
                Some(Saved::General(number))
            }
            Value::Address(Address {
                base: Base::Entry,
                offset,
            }) => Some(Saved::Address(offset)),
            _ => None,
        }
    }

    /// The value that a register gets from the memory.
    fn load(&self, register: Option<u8>, address: Option<Address>) -> Value {
        // A hidden slot has the value for sure only if it is nowhere else.
        let last = |register| self.alone() & bit(register) != 0;
        let good = |slot: &&Slot| {
            let own = register.filter(|register| slot.value == Saved::General(*register));
            !slot.hidden || own.is_some_and(last)
        };
        let found = self.slots.iter().find(|slot| Some(slot.address) == address);
        match found.filter(good).map(|slot| slot.value) {
            Some(Saved::General(number)) => Value::Kept(number),
            Some(Saved::Address(offset)) => Value::Address(Address {
                base: Base::Entry,
                offset,
            }),
            _ => Value::Unknown,
        }
    }

    /// Whether this is a place of the function, and not one for its arguments.
    fn is_own(&self, address: Address) -> bool {
        address.base != Base::Entry || address.offset < self.abi.arguments()
    }

    /// Whether a register may get the value of the caller from an address that a call may have
    /// changed.
    fn may_load(&self, register: u8, address: Value) -> bool {
        let Value::Was(address) = address else {
            return false;
        };
        let own = Saved::General(register);
        let mut slots = self.slots.iter();
        let saved = slots.any(|slot| slot.address == address && slot.value == own);
        saved || self.is_own(address) && self.stray & bit(register) != 0
    }

    /// Sets a register to a value from the memory. If nobody knows what is at a place of the
    /// function, the value may be the one of the caller on some of the ways to get here.
    fn restore(&mut self, register: u8, address: Option<Address>, value: Value) {
        let own = address.is_some_and(|address| self.is_own(address));
        let mut maybe = 0;
        if own && value == Value::Unknown {
            if self.abi == Abi::SystemV {
                maybe = self.stray & bit(register);
            }
            self.forgotten |= bit(register) & self.abi.kept();
        }
        let mut slots = self.slots.iter();
        let number = slots.position(|slot| Some(slot.address) == address);
        if let Some(slot) = number.and_then(|number| self.slots.get(number)) {
            // The value of a hidden slot may be the one of its register.
            if let (true, Value::Unknown, Saved::General(owner)) = (slot.hidden, value, slot.value)
            {
                self.note_stray(bit(owner));
                maybe |= bit(owner) & bit(register);
            }
        }
        self.set(register, value);
        self.maybe |= maybe;
        // The function may no longer need the other slots either.
        self.restored |= maybe;
        self.doubt_again(register, number.unwrap_or(0));
        if matches!(value, Value::Address(_)) {
            self.note_restored(bit(RSP));
        }
    }

    /// Whether a copy of a register may be from a call, and the value of the caller in one of the
    /// first slots, which are older than the copy.
    fn may_be_from_a_call(&self, register: u8, older: usize) -> bool {
        let own = |slot: &Slot| slot.called && slot.value == Saved::General(register);
        self.passed & bit(register) != 0 && self.slots.iter().take(older).any(own)
    }

    /// Goes over a new value of a register, which may be from a call.
    fn doubt_again(&mut self, register: u8, older: usize) {
        let is_kept = self.get(register) == Value::Kept(register);
        if is_kept && self.may_be_from_a_call(register, older) {
            self.doubt |= bit(register);
        }
    }

    fn add(&mut self, register: u8, value: i64) {
        self.set(register, self.get(register).plus(value));
    }

    fn push(&mut self, value: Option<Saved>, size: i64) {
        self.add(RSP, size.wrapping_neg());
        self.store(self.address(RSP), size, value);
    }

    fn pop(&mut self, register: Option<u8>, size: i64) {
        let address = self.address(RSP);
        let value = self.load(register, address);
        self.add(RSP, size);
        if let Some(register) = register {
            let value = if size == 8 { value } else { Value::Unknown };
            self.restore(register, address, value);
        }
    }

    /// Goes over an instruction that ends at `end`.
    pub(super) fn apply(&mut self, op: Op, end: i64) {
        let at = |state: &State, place: super::decode::Place| {
            let base = state.address(place.base);
            base.map(|base| base.plus(place.offset))
        };
        // The register stays as it is, and its place on the stack too.
        if matches!(op, Op::Move { to, from } | Op::Swap(to, from) if to == from && to != RSP) {
            return;
        }
        let copied = match op {
            Op::Push(Some(from), _) | Op::Store(from, _) | Op::Move { from, .. } => bit(from),
            Op::Swap(one, two) => bit(one) | bit(two),
            Op::Enter(_) => bit(RBP),
            _ => 0,
        };
        self.passed |= self.doubt & copied;
        self.note_stray(self.maybe & copied);
        let top = match op {
            Op::Push(from, _) => from == Some(RSP),
            Op::Store(from, _) => from == RSP,
            Op::Move { to, from } => from == RSP && to != RSP,
            Op::Address(to, place) => place.base == RSP && to != RSP,
            Op::Swap(one, two) => one == RSP || two == RSP,
            Op::Change { shares, .. } => shares,
            Op::Enter(_) => true,
            _ => false,
        };
        self.shared |= top && self.abi == Abi::SystemV;
        let far = |base| match self.address(base) {
            Some(_) => 0,
            None => bit(base),
        };
        let written = match op {
            Op::Change { address, .. } => address,
            Op::PopTo(None, _) => u16::MAX,
            Op::PopTo(Some(place), _)
            | Op::Store(_, place)
            | Op::StoreVector(_, place, _)
            | Op::Write(place, ..) => far(place.base),
            Op::Push(..) | Op::Enter(_) => far(RSP),
            _ => 0,
        };
        if self.reaches(written) {
            self.spoil(None);
        }
        match op {
            Op::Push(register, size) => {
                let value = register.filter(|_| size == 8);
                let value = value.and_then(|register| self.saved(register));
                self.push(value, i64::from(size));
            }
            Op::Pop(register, size) => self.pop(register, i64::from(size)),
            Op::PopTo(place, size) => {
                self.pop(None, i64::from(size));
                let address = place.and_then(|place| at(self, place));
                self.store(address, i64::from(size), None);
            }
            Op::Move { to, from } => {
                self.set(to, self.get(from));
                self.doubt_again(to, MOST_SLOTS);
            }
            Op::Swap(one, two) => {
                let (first, second) = (self.get(one), self.get(two));
                self.set(one, second);
                self.set(two, first);
                self.doubt_again(one, MOST_SLOTS);
                self.doubt_again(two, MOST_SLOTS);
            }
            Op::Add(register, value) => self.add(register, value),
            Op::Align(register) => {
                let base = Base::Aligned(end);
                let known = self.address(register).is_some();
                // In a loop these are the values of the round before.
                for value in &mut self.registers {
                    if let Value::Address(address) | Value::Was(address) = value {
                        if address.base == base {
                            *value = Value::Unknown;
                        }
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
                self.set(to, self.get(place.base).plus(place.offset));
            }
            Op::Label(to, target) => self.set(to, Value::Label(Labels::One(target))),
            Op::Load(to, place) => {
                let address = at(self, place);
                let back = self.may_load(to, self.get(place.base).plus(place.offset));
                self.restore(to, address, self.load(Some(to), address));
                if back {
                    self.maybe |= bit(to);
                    self.restored |= bit(to);
                }
            }
            Op::Store(from, place) => {
                self.store(at(self, place), 8, self.saved(from));
                if self.abi == Abi::SystemV {
                    self.drop_free(self.abi.red_zone());
                }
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
                    *self = State::unknown(self.abi);
                }
                self.change(general);
            }
            Op::Change {
                general, vector, ..
            } => {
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
                *self = State::unknown(self.abi);
            }
            Op::Call(_)
            | Op::Outside { .. }
            | Op::Indirect(_)
            | Op::End
            | Op::Stop
            | Op::Return
            | Op::Release => {}
        }
        // Everything else moves an unknown top from where it was.
        let taken = match op {
            Op::Move { to, .. } | Op::Load(to, _) => to == RSP,
            Op::Pop(to, _) => to == Some(RSP),
            Op::Address(to, place) => to == RSP && place.base != RSP,
            Op::Swap(one, two) => one == RSP || two == RSP,
            Op::Leave => true,
            _ => false,
        };
        if taken && self.address(RSP).is_none() {
            self.lose_top();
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
        doubt &= registers & self.abi.kept();
        self.spoil(self.called());
        let old = self.registers;
        self.lose(registers & !doubt);
        // A call may also leave them as they are.
        self.doubt |= doubt;
        if self.abi == Abi::SystemV {
            for (number, (value, old)) in (0..).zip(self.registers.iter_mut().zip(old)) {
                if let (Value::Unknown, Value::Address(was) | Value::Was(was)) = (*value, old) {
                    if number != RSP {
                        *value = Value::Was(was);
                    }
                }
            }
            for slot in &mut self.slots {
                if let Saved::General(register) = slot.value {
                    slot.called |= doubt & bit(register) != 0;
                }
            }
        }
        self.drop_free(0);
    }

    fn change(&mut self, registers: u16) {
        self.lose(registers);
        self.note_changed(registers);
    }

    /// Forgets the values of these registers.
    fn lose(&mut self, registers: u16) {
        let moves = registers & bit(RSP) != 0 && self.address(RSP).is_some();
        for (number, value) in self.registers.iter_mut().enumerate() {
            if registers >> number & 1 != 0 {
                *value = Value::Unknown;
            }
        }
        // The top of the stack may be below any slot now.
        if moves {
            self.note_top(None);
        }
    }

    /// The table for this state, unless the return address or a saved register is out of reach.
    pub(super) fn describe(&self) -> Option<Table> {
        match self.abi {
            Abi::Windows => self.codes().map(Table::Codes),
            Abi::SystemV => self.row().map(Table::Row),
        }
    }

    /// Whether a new value in one of these registers makes the table wrong.
    pub(super) fn needs(&self, registers: u16) -> bool {
        // The table says nothing about a hidden slot, and nothing about a restored register, one in
        // the red zone or one with an old slot until it has another value.
        let old = |slot: &Slot| match slot.value {
            Saved::General(number) => {
                let old = slot.hidden || slot.is_left() || self.is_free(slot);
                bit(number) & registers != 0 && (old || self.is_restored(number))
            }
            _ => false,
        };
        self.has_address(registers)
            || self.abi == Abi::SystemV && registers != 0 && self.slots.iter().any(old)
    }

    /// Whether a call makes the table wrong if it changes these registers.
    pub(super) fn needs_call(&self, registers: u16) -> bool {
        let free = |slot: &Slot| self.is_free(slot);
        self.needs(registers)
            || self.abi == Abi::SystemV && self.slots.iter().any(free)
            || !self.slots.is_empty() && self.slots.iter().any(self.hits(self.called()))
    }

    /// Whether this slot is below the top of the stack.
    fn is_free(&self, slot: &Slot) -> bool {
        slot.is_below(self.address(RSP))
    }

    /// Where the frame is, if the table can tell it.
    pub(super) fn frame(&self) -> Option<Frame> {
        // The address of the frame is 8 more than that of the return address.
        let above = |offset: i64| u32::try_from(8_i64.checked_sub(offset)?).ok();
        let in_register = |register: u8| {
            let address = self.address(register)?;
            let found = address.base == Base::Entry;
            let distance = above(address.offset).filter(|_| found)?;
            Some(Frame::Register(register, distance))
        };
        let in_memory = |slot: &Slot| match slot.value {
            Saved::Address(old) => {
                let distance = slot.address.from(self.address(RSP)?)?;
                Some(Frame::Memory(distance, above(old)?))
            }
            _ => None,
        };
        let top = self.address(RSP).filter(|top| top.base == Base::Entry);
        match top {
            // The return address is gone.
            Some(top) if top.offset > 0 => None,
            Some(_) => in_register(RSP),
            None => {
                let kept = |register: &u8| self.abi.kept() & bit(*register) != 0;
                let (kept, others): (Vec<u8>, Vec<u8>) = FRAMES.iter().partition(|one| kept(one));
                let kept = kept.into_iter().find_map(in_register);
                let memory = self.slots.iter().find_map(in_memory);
                let other = others.into_iter().chain([RAX]).find_map(in_register);
                // The memory may have something else once the old top is back in a register.
                if self.is_restored(RSP) {
                    kept.or(other).or(memory)
                } else {
                    kept.or(memory).or(other)
                }
            }
        }
    }

    /// The row of `.eh_frame` for this state.
    fn row(&self) -> Option<Row> {
        let frame = self.frame()?;
        let mut saved: Vec<(u8, Rule)> = Vec::new();
        let mut missing = 0;
        let mut done = 0;
        for slot in self.slots.iter().filter(|slot| !slot.hidden) {
            let Saved::General(register) = slot.value else {
                continue;
            };
            let old = slot.is_left() || self.is_free(slot) || self.is_restored(register);
            if done & bit(register) != 0 || old && self.is_in_place(register) {
                continue;
            }
            let rule = match slot.address.base {
                Base::Entry => slot.address.in_frame().map(Rule::Frame),
                Base::Aligned(_) => [RSP].iter().chain(&FRAMES).find_map(|register| {
                    let distance = slot.address.from(self.address(*register)?)?;
                    Some(Rule::Register(*register, distance))
                }),
            };
            match rule {
                Some(rule) => {
                    done |= bit(register);
                    saved.push((register, rule));
                }
                None => missing |= bit(register),
            }
        }
        saved.sort_unstable_by_key(|(register, _)| *register);
        (missing & !done == 0).then_some(Row { frame, saved })
    }

    /// The codes of Windows for this state.
    fn codes(&self) -> Option<Info> {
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
        // The first copy of a register is the one from the prologue. Another one may have something
        // else by now, so there is no table without the first one.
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
                        info.save(UWOP_SAVE_NONVOL, 8, register, distance?);
                    }
                }
            }
            done.push(slot.value);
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
