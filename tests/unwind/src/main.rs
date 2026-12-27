use std::ffi::c_void;

type Function = unsafe extern "system" fn(*mut u8, extern "system" fn());

unsafe extern "C" {
    /// The list ends with a zero.
    static functions: [Option<Function>; 1];
}

extern "system" fn callback() {
    std::hint::black_box(0);
}

fn run() {
    #[repr(align(64))]
    struct Buffer([u8; 4096]);
    for value in [0, 255] {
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
    // SAFETY: all of them are functions.
    unsafe { unwind_judge::start(&starts) };
    let thread = std::thread::Builder::new().stack_size(16 << 20);
    thread.spawn(run).unwrap().join().unwrap();
    unwind_judge::explain();
    let report = unwind_judge::report();
    println!("{report:?}");
    assert!(report.seen >= starts.len());
    assert_eq!(report.wrong, 0);
    assert_eq!((report.vectors, report.bare, report.leaves), (0, 0, 0));
}
