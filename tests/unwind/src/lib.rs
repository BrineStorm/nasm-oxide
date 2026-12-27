//! Steps through the functions with tables from `--unwind`. Before every instruction Windows
//! unwinds the stack to the caller, and the registers have to be those of the caller.
#![cfg(windows)]

use std::collections::BTreeMap;
use std::ffi::c_void;
use std::io::Write;
use std::ptr::null_mut;
use std::sync::atomic::{AtomicU32, AtomicU64, AtomicUsize, Ordering::SeqCst};
use std::sync::{Mutex, OnceLock};

const BREAKPOINT: u32 = 0x8000_0003;
const SINGLE_STEP: u32 = 0x8000_0004;
const TRAP_FLAG: u32 = 0x100;
const CONTINUE_EXECUTION: i32 = -1;
const CONTINUE_SEARCH: i32 = 0;
const PAGE_EXECUTE_READWRITE: u32 = 0x40;
/// How many calls of every function to watch.
pub static CALLS: AtomicU32 = AtomicU32::new(4);
/// Longer calls go on without a check.
const MOST_STEPS: u64 = 200_000;

/// The numbers of registers in `Context::general`.
const RSP: usize = 4;
const KEPT: [usize; 8] = [3, 5, 6, 7, 12, 13, 14, 15];

#[repr(C, align(16))]
#[derive(Clone, Copy)]
struct Context {
    home: [u64; 6],
    flags: u32,
    mxcsr: u32,
    segments: [u16; 6],
    eflags: u32,
    debug: [u64; 6],
    general: [u64; 16],
    rip: u64,
    float: [u8; 0xA0],
    vectors: [u128; 16],
    rest: [u8; 0x4D0 - 0x2A0],
}

const _: () = assert!(size_of::<Context>() == 0x4D0);

#[repr(C)]
struct Record {
    code: u32,
    flags: u32,
    next: *mut Record,
    address: u64,
}

#[repr(C)]
struct Pointers {
    record: *mut Record,
    context: *mut Context,
}

#[repr(C)]
#[derive(Clone, Copy)]
struct Entry {
    start: u32,
    end: u32,
    info: u32,
}

#[link(name = "kernel32")]
unsafe extern "system" {
    fn AddVectoredExceptionHandler(
        first: u32,
        handler: unsafe extern "system" fn(*mut Pointers) -> i32,
    ) -> *mut c_void;
    fn GetModuleHandleW(name: *const u16) -> *mut u8;
    fn GetCurrentThreadId() -> u32;
    fn VirtualProtect(address: *mut c_void, size: usize, new: u32, old: *mut u32) -> i32;
    fn RtlLookupFunctionEntry(pc: u64, base: *mut u64, history: *mut c_void) -> *mut Entry;
    fn RtlPcToFileHeader(pc: u64, base: *mut *mut c_void) -> *mut c_void;
    fn RtlVirtualUnwind(
        kind: u32,
        base: u64,
        pc: u64,
        entry: *mut Entry,
        context: *mut Context,
        data: *mut *mut c_void,
        frame: *mut u64,
        pointers: *mut c_void,
    ) -> *mut c_void;
}

#[cfg(feature = "start")]
unsafe extern "C" {
    fn atexit(function: extern "C" fn()) -> i32;
}

struct Watched {
    address: u64,
    /// The byte that the breakpoint replaces.
    byte: u8,
    calls: AtomicU32,
}

static FUNCTIONS: OnceLock<Vec<Watched>> = OnceLock::new();
/// The place in the stack and the return address of every call that is under way.
static RETURNS: Mutex<Vec<(u64, u64)>> = Mutex::new(Vec::new());
/// The address of the last instruction and the top of the stack before it.
static LAST: [AtomicU64; 2] = [const { AtomicU64::new(0) }; 2];
/// The threads that go over the first instruction of a function without a check. The breakpoint
/// comes back after it.
static PASSING: Mutex<Vec<(u32, usize)>> = Mutex::new(Vec::new());
/// The functions that `THREAD` went into since it runs step by step.
static INNER: Mutex<Vec<usize>> = Mutex::new(Vec::new());
/// The thread that runs step by step.
static THREAD: AtomicU32 = AtomicU32::new(0);
static STEPS: AtomicU64 = AtomicU64::new(0);
static CHECKS: AtomicU64 = AtomicU64::new(0);
static WRONG: AtomicU64 = AtomicU64::new(0);
static CURRENT: AtomicUsize = AtomicUsize::new(0);
/// The instruction that `check` looks at, and the code that Windows unwinds at the moment.
static PLACE: AtomicU64 = AtomicU64::new(0);
static UNWOUND: AtomicU64 = AtomicU64::new(0);
/// How often every problem was seen, with the start of the function and the first place.
static PROBLEMS: Mutex<BTreeMap<(Problem, u64), (u64, u64, String)>> = Mutex::new(BTreeMap::new());

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum Problem {
    Address,
    Caller,
    Register,
    Vector,
    /// The code has no table, because the assembler gave a warning about it.
    NoTable,
    /// Windows takes a `jmp` out of the function for its end, and here the stack is still in use.
    Leaves,
}

/// The registers at the start of the function. Only the thread in `THREAD` uses it.
static mut CALLER: Context = Context {
    home: [0; 6],
    flags: 0,
    mxcsr: 0,
    segments: [0; 6],
    eflags: 0,
    debug: [0; 6],
    general: [0; 16],
    rip: 0,
    float: [0; 0xA0],
    vectors: [0; 16],
    rest: [0; 0x4D0 - 0x2A0],
};

#[derive(Debug)]
pub struct Report {
    /// All functions with tables from the assembler, and those that ran.
    pub functions: usize,
    pub seen: usize,
    pub checks: u64,
    /// The checks with a wrong general register or a wrong address.
    pub wrong: u64,
    /// The functions where a register of vectors is not that of the caller.
    pub vectors: usize,
    /// The functions that run code without a table.
    pub bare: usize,
    /// The functions that jump to other code and leave it the stack.
    pub leaves: usize,
}

pub fn report() -> Report {
    let functions = FUNCTIONS.get().map_or(&[][..], Vec::as_slice);
    let seen = |function: &&Watched| function.calls.load(SeqCst) != 0;
    let problems = PROBLEMS.lock().unwrap();
    let count = |kind| {
        problems
            .keys()
            .filter(|(problem, _)| *problem == kind)
            .count()
    };
    Report {
        functions: functions.len(),
        seen: functions.iter().filter(seen).count(),
        checks: CHECKS.load(SeqCst),
        wrong: WRONG.load(SeqCst),
        vectors: count(Problem::Vector),
        bare: count(Problem::NoTable),
        leaves: count(Problem::Leaves),
    }
}

/// Finds the functions in the tables of the program and puts breakpoints at their starts.
///
/// The tables do not tell the starts of functions that share a chain, so `more` names them.
///
/// # Safety
///
/// The addresses have to be those of functions in this program.
pub unsafe fn start(more: &[*const c_void]) {
    let functions = FUNCTIONS.get_or_init(|| {
        // SAFETY: Windows has already read the same tables.
        let mut functions = unsafe { find() };
        for address in more {
            let address = address.cast::<u8>();
            let mut base = 0;
            let entry = unsafe { RtlLookupFunctionEntry(address as u64, &mut base, null_mut()) };
            // It counts as one that never ran.
            if entry.is_null() {
                continue;
            }
            functions.push(Watched {
                address: address as u64,
                byte: unsafe { address.read() },
                calls: AtomicU32::new(0),
            });
        }
        functions.sort_by_key(|function| function.address);
        functions.dedup_by_key(|function| function.address);
        functions
    });
    assert!(!functions.is_empty(), "no tables from the assembler");
    unsafe { AddVectoredExceptionHandler(1, handler) };
    for function in functions {
        unsafe { patch(function.address, 0xCC) };
    }
}

/// The tables of the assembler are chains that end with an entry without codes.
unsafe fn find() -> Vec<Watched> {
    unsafe {
        let base = GetModuleHandleW(std::ptr::null());
        let header = base.add(base.add(0x3C).cast::<u32>().read_unaligned() as usize);
        let directory = header.add(24 + 112 + 3 * 8).cast::<u32>();
        let start = base
            .add(directory.read_unaligned() as usize)
            .cast::<Entry>();
        let count = directory.add(1).read_unaligned() as usize / size_of::<Entry>();
        let mut functions = Vec::new();
        for entry in (0..count).map(|index| *start.add(index)) {
            let info = base.add(entry.info as usize);
            // Version 1 with the flag of a chain and without a prologue.
            if info.read() != 0x21 || info.add(1).read() != 0 {
                continue;
            }
            let codes = usize::from(info.add(2).read()).next_multiple_of(2);
            let first = info.add(4 + codes * 2).cast::<Entry>().read_unaligned();
            if base.add(first.info as usize).cast::<u32>().read_unaligned() == 1 {
                let address = base.add(first.start as usize);
                functions.push(Watched {
                    address: address as u64,
                    byte: address.read(),
                    calls: AtomicU32::new(0),
                });
            }
        }
        functions
    }
}

unsafe fn patch(address: u64, byte: u8) {
    let address = address as *mut u8;
    let mut old = 0;
    unsafe {
        VirtualProtect(address.cast(), 1, PAGE_EXECUTE_READWRITE, &mut old);
        address.write_volatile(byte);
        VirtualProtect(address.cast(), 1, old, &mut old);
    }
}

/// Whether the table for this place is from the assembler. Such code calls its own functions
/// without the rules of Windows, so only the caller outside of it has registers to compare.
unsafe fn is_ours(pc: u64) -> bool {
    let mut base = 0;
    unsafe {
        let entry = RtlLookupFunctionEntry(pc, &mut base, null_mut());
        if entry.is_null() {
            return false;
        }
        let entry = entry.read_unaligned();
        let info = (base + u64::from(entry.info)) as *const u8;
        let start = base + u64::from(entry.start);
        let functions = FUNCTIONS.get().map_or(&[][..], Vec::as_slice);
        let known = functions.binary_search_by_key(&start, |function| function.address);
        info.read() == 0x21 && info.add(1).read() == 0 || known.is_ok()
    }
}

unsafe extern "system" fn handler(pointers: *mut Pointers) -> i32 {
    let (record, context) = unsafe { (&*(*pointers).record, &mut *(*pointers).context) };
    let thread = unsafe { GetCurrentThreadId() };
    match record.code {
        BREAKPOINT => {
            let functions = FUNCTIONS.get().map_or(&[][..], Vec::as_slice);
            let found =
                functions.binary_search_by_key(&record.address, |function| function.address);
            let Ok(index) = found else {
                return CONTINUE_SEARCH;
            };
            let function = &functions[index];
            unsafe { patch(function.address, function.byte) };
            context.rip = function.address;
            context.eflags |= TRAP_FLAG;
            // The check of the outer function goes on in the inner one.
            if THREAD.load(SeqCst) == thread {
                function.calls.fetch_add(1, SeqCst);
                INNER.lock().unwrap().push(index);
                unsafe { check(context) };
                return CONTINUE_EXECUTION;
            }
            let back = unsafe { (context.general[RSP] as *const u64).read() };
            let free = || THREAD.compare_exchange(0, thread, SeqCst, SeqCst).is_ok();
            if unsafe { is_ours(back) } || !free() {
                PASSING.lock().unwrap().push((thread, index));
                return CONTINUE_EXECUTION;
            }
            function.calls.fetch_add(1, SeqCst);
            INNER.lock().unwrap().push(index);
            STEPS.store(0, SeqCst);
            CURRENT.store(index, SeqCst);
            RETURNS.lock().unwrap().clear();
            returns(context, Some(back));
            unsafe {
                let mut caller = *context;
                caller.rip = back;
                caller.general[RSP] += 8;
                (&raw mut CALLER).write(caller);
                check(context);
            }
            CONTINUE_EXECUTION
        }
        SINGLE_STEP if THREAD.load(SeqCst) == thread => {
            returns(context, None);
            let caller = unsafe { (&raw const CALLER).read() };
            let back = context.general[RSP] >= caller.general[RSP];
            if back || STEPS.fetch_add(1, SeqCst) > MOST_STEPS {
                if back && context.rip != caller.rip {
                    problem(context.rip, Problem::Address, String::new);
                }
                for index in INNER.lock().unwrap().drain(..) {
                    let function = &FUNCTIONS.get().unwrap()[index];
                    if back && function.calls.load(SeqCst) < CALLS.load(SeqCst) {
                        unsafe { patch(function.address, 0xCC) };
                    }
                }
                context.eflags &= !TRAP_FLAG;
                THREAD.store(0, SeqCst);
                return CONTINUE_EXECUTION;
            }
            unsafe { check(context) };
            context.eflags |= TRAP_FLAG;
            CONTINUE_EXECUTION
        }
        SINGLE_STEP => {
            let mut passing = PASSING.lock().unwrap();
            let Some(found) = passing.iter().position(|passing| passing.0 == thread) else {
                return CONTINUE_SEARCH;
            };
            let (_, index) = passing.swap_remove(found);
            unsafe { patch(FUNCTIONS.get().unwrap()[index].address, 0xCC) };
            context.eflags &= !TRAP_FLAG;
            CONTINUE_EXECUTION
        }
        code => {
            // Errors have the two upper bits.
            if code >> 30 == 3 {
                let base = unsafe { GetModuleHandleW(std::ptr::null()) } as u64;
                let [place, checked, unwound] =
                    [context.rip, PLACE.load(SeqCst), UNWOUND.load(SeqCst)]
                        .map(|address| address.wrapping_sub(base));
                // The test harness hides what `eprintln` prints.
                let text = format!(
                    "unwind: exception {code:#x} at {place:#x}, last check of {checked:#x} in \
                     {unwound:#x}\n"
                );
                let _ = std::io::stderr().write_all(text.as_bytes());
            }
            CONTINUE_SEARCH
        }
    }
}

/// The start of the function with this code, after all links of its chain.
unsafe fn function(pc: u64) -> Option<u32> {
    let mut base = 0;
    unsafe {
        let entry = RtlLookupFunctionEntry(pc, &mut base, null_mut());
        if entry.is_null() {
            return None;
        }
        let mut entry = entry.read_unaligned();
        loop {
            let info = (base + u64::from(entry.info)) as *const u8;
            if info.read() >> 3 & 4 == 0 {
                return Some(entry.start);
            }
            let codes = usize::from(info.add(2).read()).next_multiple_of(2);
            entry = info.add(4 + codes * 2).cast::<Entry>().read_unaligned();
        }
    }
}

/// Whether the instruction is a `jmp` to code outside of the function. Windows also sees the end
/// of a function with an `add` to `rsp`, a `lea` for it or a `pop` before the `jmp`.
unsafe fn leaves(start: u64) -> bool {
    unsafe {
        let mut pc = start;
        loop {
            let code = pc as *const u8;
            let size = match code.cast::<[u8; 4]>().read() {
                [0x58..=0x5F, ..] => 1,
                [0x40..=0x4F, 0x58..=0x5F, ..] => 2,
                [0x48, 0x83, 0xC4, _] => 4,
                [0x48, 0x8D, 0x64, 0x24] => 5,
                [0x48, 0x81, 0xC4, _] => 7,
                [0x48, 0x8D, 0xA4, 0x24] => 8,
                _ => break,
            };
            pc += size;
        }
        let code = pc as *const u8;
        let after = match code.read() {
            0xE9 => {
                pc.wrapping_add_signed(5 + i64::from(code.add(1).cast::<i32>().read_unaligned()))
            }
            0xEB => pc.wrapping_add_signed(2 + i64::from(code.add(1).cast::<i8>().read())),
            _ => return false,
        };
        function(after) != function(start)
    }
}

/// Follows the calls. Each one leaves its return address at a place in the stack.
fn returns(context: &Context, first: Option<u64>) {
    let mut returns = RETURNS.lock().unwrap();
    let top = context.general[RSP];
    let (rip, old) = (LAST[0].load(SeqCst), LAST[1].load(SeqCst));
    LAST[0].store(context.rip, SeqCst);
    LAST[1].store(top, SeqCst);
    returns.retain(|(place, _)| *place >= top);
    if let Some(back) = first {
        returns.push((top, back));
    } else if old.wrapping_sub(8) == top {
        // SAFETY: it is the top of the stack.
        let back = unsafe { (top as *const u64).read() };
        // The size of a `call`.
        if (2..=8).contains(&back.wrapping_sub(rip)) {
            returns.retain(|(place, _)| *place != top);
            returns.push((top, back));
        }
    }
}

/// Whether the register for the frame points to the stack. Windows would read from anywhere.
unsafe fn has_frame(now: &Context, caller: &Context, info: *const u8) -> bool {
    let register = usize::from(unsafe { info.add(3).read() } & 15);
    let near = now.general[RSP].saturating_sub(4096)..=caller.general[RSP] + 4096;
    register == 0 || near.contains(&now.general[register])
}

/// Unwinds a copy of the registers up to the caller.
unsafe fn check(context: &Context) {
    let caller = unsafe { (&raw const CALLER).read() };
    let mut now = *context;
    let mut bare = None;
    let mut left = false;
    CHECKS.fetch_add(1, SeqCst);
    PLACE.store(context.rip, SeqCst);
    for _ in 0..64 {
        let (mut base, mut data, mut frame) = (0, null_mut(), 0);
        UNWOUND.store(now.rip, SeqCst);
        unsafe {
            let entry = RtlLookupFunctionEntry(now.rip, &mut base, null_mut());
            if entry.is_null() {
                let mut module = null_mut();
                RtlPcToFileHeader(now.rip, &mut module);
                // Another address is the result of a wrong table.
                if !module.is_null() {
                    bare.get_or_insert(now.rip);
                }
                now.rip = (now.general[RSP] as *const u64).read();
                now.general[RSP] += 8;
            } else {
                left |= leaves(now.rip);
                let info = (base + u64::from((*entry).info)) as *const u8;
                // Windows knows where the code of a compiler sets its frame and gives it back.
                if is_ours(now.rip) && !has_frame(&now, &caller, info) {
                    now.rip = 0;
                    break;
                }
                let rip = now.rip;
                let pointers = null_mut();
                RtlVirtualUnwind(
                    0, base, rip, entry, &mut now, &mut data, &mut frame, pointers,
                );
            }
        }
        if now.general[RSP] >= caller.general[RSP] {
            break;
        }
        // Anything else is the result of a wrong table or of a missing one.
        let found = (now.general[RSP].wrapping_sub(8), now.rip);
        if !RETURNS.lock().unwrap().contains(&found) {
            break;
        }
    }
    let kept = |number: &usize| now.general[*number] == caller.general[*number];
    let kind = if now.rip != caller.rip || now.general[RSP] != caller.general[RSP] {
        Problem::Caller
    } else if !KEPT.iter().all(kept) {
        Problem::Register
    } else if now.vectors[6..] != caller.vectors[6..] {
        Problem::Vector
    } else {
        return;
    };
    let kind = if kind != Problem::Vector && left {
        Problem::Leaves
    } else {
        kind
    };
    let details = || {
        let mut text = format!("rip {:#x} for {:#x}", now.rip, caller.rip);
        for number in 0..16 {
            let (found, right) = (now.general[number], caller.general[number]);
            if (number == RSP || KEPT.contains(&number)) && found != right {
                text += &format!(", register {number} is {found:#x} for {right:#x}");
            }
        }
        for number in 6..16 {
            if now.vectors[number] != caller.vectors[number] {
                text += &format!(", xmm{number}");
            }
        }
        text
    };
    match bare {
        Some(place) => problem(place, Problem::NoTable, details),
        None => problem(context.rip, kind, details),
    }
}

fn problem(place: u64, kind: Problem, details: impl Fn() -> String) {
    if !matches!(kind, Problem::Vector | Problem::NoTable | Problem::Leaves) {
        WRONG.fetch_add(1, SeqCst);
    }
    let start = FUNCTIONS.get().unwrap()[CURRENT.load(SeqCst)].address;
    let mut problems = PROBLEMS.lock().unwrap();
    let new = || (0, place, details());
    problems.entry((kind, start)).or_insert_with(new).0 += 1;
}

/// The kind of every problem, the start of the function and the place in it.
pub fn problems() -> Vec<(String, u64, String)> {
    let problems = PROBLEMS.lock().unwrap();
    let list = problems
        .iter()
        .map(|((kind, start), (count, place, details))| {
            let distance = place.wrapping_sub(*start) as i64;
            let text = format!("{count} times, first at {distance:#x}, {details}");
            (format!("{kind:?}"), *start, text)
        });
    list.collect()
}

/// Prints every function with a problem.
pub fn explain() {
    for ((kind, start), (count, place, details)) in &*PROBLEMS.lock().unwrap() {
        let (start, place) = (name(*start), name(*place));
        eprintln!("unwind: {kind:?} {count} times in {start}, first at {place}, {details}");
    }
}

/// The name of the symbol before the address, from the debug information of the program.
fn name(address: u64) -> String {
    #[repr(C)]
    struct Symbol {
        size: u32,
        kind: u32,
        reserved: [u64; 2],
        index: u32,
        length: u32,
        base: u64,
        flags: u32,
        value: u64,
        address: u64,
        register: u32,
        scope: u32,
        tag: u32,
        name_length: u32,
        most: u32,
        name: [u8; 260],
    }
    #[link(name = "dbghelp")]
    unsafe extern "system" {
        fn SymInitialize(process: *mut c_void, path: *const u8, modules: i32) -> i32;
        fn SymFromAddr(
            process: *mut c_void,
            address: u64,
            distance: *mut u64,
            symbol: *mut Symbol,
        ) -> i32;
    }
    static READY: OnceLock<()> = OnceLock::new();
    // The number of the current process.
    let process = usize::MAX as *mut c_void;
    READY.get_or_init(|| {
        unsafe { SymInitialize(process, null_mut(), 1) };
    });
    // SAFETY: zeros are valid for all fields.
    let mut symbol: Symbol = unsafe { std::mem::zeroed() };
    (symbol.size, symbol.most) = (88, 256);
    let mut distance = 0;
    if unsafe { SymFromAddr(process, address, &mut distance, &mut symbol) } == 0 {
        let base = unsafe { GetModuleHandleW(std::ptr::null()) } as u64;
        return format!("{:#x}", address.wrapping_sub(base));
    }
    let length = symbol.name.iter().position(|byte| *byte == 0).unwrap_or(0);
    let name = String::from_utf8_lossy(&symbol.name[..length]);
    format!("{name}+{distance:#x}")
}

/// Starts before `main`, for programs that know nothing about this crate.
#[cfg(feature = "start")]
#[used]
#[unsafe(link_section = ".CRT$XCU")]
static START: extern "C" fn() = {
    extern "C" fn run() {
        unsafe {
            start(&[]);
            atexit(finish);
        }
    }
    run
};

#[cfg(feature = "start")]
extern "C" fn finish() {
    explain();
    let report = report();
    eprintln!("unwind: {report:?}");
    if report.wrong != 0 {
        std::process::abort();
    }
}
