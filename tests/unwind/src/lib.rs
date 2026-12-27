//! Steps through the functions with tables from `--unwind`. Before every instruction Windows
//! unwinds the stack to the caller, and the registers have to be those of the caller.
#![cfg(windows)]

use std::ffi::c_void;
use std::ptr::null_mut;
use std::sync::OnceLock;
use std::sync::atomic::{AtomicU32, AtomicU64, AtomicUsize, Ordering::SeqCst};

const BREAKPOINT: u32 = 0x8000_0003;
const SINGLE_STEP: u32 = 0x8000_0004;
const TRAP_FLAG: u32 = 0x100;
const CONTINUE_EXECUTION: i32 = -1;
const CONTINUE_SEARCH: i32 = 0;
const PAGE_EXECUTE_READWRITE: u32 = 0x40;
/// How many calls of every function to watch.
const CALLS: u32 = 4;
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
/// The thread that runs step by step.
static THREAD: AtomicU32 = AtomicU32::new(0);
static STEPS: AtomicU64 = AtomicU64::new(0);
static CHECKS: AtomicU64 = AtomicU64::new(0);
static WRONG: AtomicU64 = AtomicU64::new(0);
static VECTORS: AtomicU64 = AtomicU64::new(0);
static LAST_VECTOR: AtomicUsize = AtomicUsize::new(usize::MAX);
static CURRENT: AtomicUsize = AtomicUsize::new(0);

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
    pub vectors: u64,
}

pub fn report() -> Report {
    let functions = FUNCTIONS.get().map_or(&[][..], Vec::as_slice);
    let seen = |function: &&Watched| function.calls.load(SeqCst) != 0;
    Report {
        functions: functions.len(),
        seen: functions.iter().filter(seen).count(),
        checks: CHECKS.load(SeqCst),
        wrong: WRONG.load(SeqCst),
        vectors: VECTORS.load(SeqCst),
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
            assert!(!entry.is_null(), "a function without a table");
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
            function.calls.fetch_add(1, SeqCst);
            // The check of the outer function goes on in the inner one.
            if THREAD.load(SeqCst) == thread {
                context.eflags |= TRAP_FLAG;
                unsafe { check(context) };
                return CONTINUE_EXECUTION;
            }
            if THREAD.compare_exchange(0, thread, SeqCst, SeqCst).is_ok() {
                STEPS.store(0, SeqCst);
                CURRENT.store(index, SeqCst);
                unsafe {
                    let mut caller = *context;
                    caller.rip = (caller.general[RSP] as *const u64).read();
                    caller.general[RSP] += 8;
                    (&raw mut CALLER).write(caller);
                    check(context);
                }
                context.eflags |= TRAP_FLAG;
            }
            CONTINUE_EXECUTION
        }
        SINGLE_STEP if THREAD.load(SeqCst) == thread => {
            let caller = unsafe { (&raw const CALLER).read() };
            let back = context.general[RSP] >= caller.general[RSP];
            if back || STEPS.fetch_add(1, SeqCst) > MOST_STEPS {
                if back && context.rip != caller.rip {
                    fail(context, "the function returned to another place");
                }
                let function = &FUNCTIONS.get().unwrap()[CURRENT.load(SeqCst)];
                if back && function.calls.load(SeqCst) < CALLS {
                    unsafe { patch(function.address, 0xCC) };
                }
                context.eflags &= !TRAP_FLAG;
                THREAD.store(0, SeqCst);
                return CONTINUE_EXECUTION;
            }
            unsafe { check(context) };
            context.eflags |= TRAP_FLAG;
            CONTINUE_EXECUTION
        }
        code => {
            // Errors have the two upper bits.
            if code >> 30 == 3 {
                let base = unsafe { GetModuleHandleW(std::ptr::null()) } as u64;
                let place = context.rip.wrapping_sub(base);
                eprintln!("unwind: exception {code:#x} at {place:#x}");
            }
            CONTINUE_SEARCH
        }
    }
}

/// Unwinds a copy of the registers up to the caller.
unsafe fn check(context: &Context) {
    let caller = unsafe { (&raw const CALLER).read() };
    let mut now = *context;
    CHECKS.fetch_add(1, SeqCst);
    for _ in 0..64 {
        let (mut base, mut data, mut frame) = (0, null_mut(), 0);
        unsafe {
            let entry = RtlLookupFunctionEntry(now.rip, &mut base, null_mut());
            if entry.is_null() {
                now.rip = (now.general[RSP] as *const u64).read();
                now.general[RSP] += 8;
            } else {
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
    }
    if now.rip != caller.rip || now.general[RSP] != caller.general[RSP] {
        return fail(context, "wrong caller");
    }
    if KEPT
        .iter()
        .any(|number| now.general[*number] != caller.general[*number])
    {
        return fail(context, "wrong register");
    }
    let current = CURRENT.load(SeqCst);
    if now.vectors[6..] != caller.vectors[6..] && LAST_VECTOR.swap(current, SeqCst) != current {
        VECTORS.fetch_add(1, SeqCst);
        tell(context, "wrong register of vectors");
    }
}

fn fail(context: &Context, what: &str) {
    if WRONG.fetch_add(1, SeqCst) < 40 {
        tell(context, what);
    }
}

fn tell(context: &Context, what: &str) {
    let start = FUNCTIONS.get().unwrap()[CURRENT.load(SeqCst)].address;
    let base = unsafe { GetModuleHandleW(std::ptr::null()) } as u64;
    let (start, place) = (start - base, context.rip.wrapping_sub(base));
    eprintln!("unwind: {what} at {place:#x} in the function at {start:#x}");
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
    let report = report();
    eprintln!("unwind: {report:?}");
    if report.wrong != 0 {
        std::process::abort();
    }
}
