#![doc = include_str!("../README.md")]
#![forbid(unsafe_code)]
#![cfg_attr(
    not(test),
    deny(
        clippy::arithmetic_side_effects,
        clippy::expect_used,
        clippy::indexing_slicing,
        clippy::panic,
        clippy::unwrap_used
    )
)]

mod assemble;
mod assembler;
mod budget;
mod bytes;
mod cmdline;
mod ctype;
mod directiv;
mod disasm;
mod encode;
mod error;
mod eval;
mod exprlib;
mod floats;
#[allow(dead_code)]
mod generated;
mod help;
mod host;
mod insn;
mod labels;
mod limits;
mod listing;
mod numstr;
mod output;
mod parser;
mod path;
mod pragma;
mod preproc;
mod quote;
mod session;
mod sign;
mod srcfile;
mod stdscan;
mod strfunc;
mod token;
mod unwind;
mod x86;

pub use assembler::{AssembleError, Assembled, Assembler, Message, Severity};
pub use budget::Budget;
// Only for the program `ndisasm`. It may change at any time.
#[doc(hidden)]
pub use disasm::ndisasm;
pub use host::{Host, StdHost, os_bytes};
pub use session::{run, run_with};

/// The release of NASM that this port follows.
pub const NASM_VERSION: &str = "3.02";

/// The path of an optimized program `nasm`, for the crate `nasm-oxide-rs`. It exists only with the
/// feature `program`, and only if the library has no optimization. It may change at any time.
#[doc(hidden)]
pub const PROGRAM: Option<&str> = option_env!("NASM_OXIDE_PROGRAM");
