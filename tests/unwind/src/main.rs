use std::ffi::c_void;
use std::sync::atomic::Ordering::Relaxed;

type Function = unsafe extern "system" fn(*mut u8, extern "system" fn());

unsafe extern "C" {
    /// The list ends with a zero.
    static functions: [Option<Function>; 1];
}

extern "system" fn callback() {
    std::hint::black_box(0);
}

fn run(rounds: u32) {
    #[repr(align(64))]
    struct Buffer([u8; 4096]);
    for value in [0, 255].into_iter().cycle().take(rounds as usize) {
        for function in list() {
            let mut buffer = Box::new(Buffer([value; 4096]));
            // SAFETY: the function writes only to the buffer.
            unsafe { function(buffer.0.as_mut_ptr(), callback) };
        }
    }
}

fn list() -> Vec<Function> {
    let first = &raw const functions as *const Option<Function>;
    // SAFETY: the list is in `functions.asm`.
    (0..)
        .map_while(|index| unsafe { *first.add(index) })
        .collect()
}

fn main() {
    let starts: Vec<_> = list()
        .iter()
        .map(|function| *function as *const c_void)
        .collect();
    // maint/fuzz_unwind.py sets it and looks at the problems itself.
    let rounds = std::env::var("UNWIND_ROUNDS").ok();
    let rounds = rounds.map(|rounds| rounds.parse::<u32>().unwrap());
    if let Some(rounds) = rounds {
        unwind_judge::CALLS.store(rounds, Relaxed);
    }
    // SAFETY: all of them are functions.
    unsafe { unwind_judge::start(&starts) };
    let thread = std::thread::Builder::new().stack_size(16 << 20);
    thread
        .spawn(move || run(rounds.unwrap_or(2)))
        .unwrap()
        .join()
        .unwrap();
    unwind_judge::explain();
    let report = unwind_judge::report();
    if rounds.is_some() {
        for (kind, start, text) in unwind_judge::problems() {
            let index = starts.iter().position(|address| *address as u64 == start);
            println!("problem {kind} {} {text}", index.unwrap());
        }
        println!("{report:?}");
        return;
    }
    println!("{report:?}");
    assert!(report.seen >= starts.len());
    assert_eq!(report.wrong, 0);
    assert_eq!((report.vectors, report.bare, report.leaves), (0, 0, 0));
}
