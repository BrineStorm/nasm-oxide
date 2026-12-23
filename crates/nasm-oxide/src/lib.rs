//! The Netwide Assembler for x86, ported to Rust.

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

mod bytes;
mod cmdline;
mod directiv;
mod error;
mod generated;
mod help;
mod host;
mod labels;
mod limits;
mod listing;
mod numstr;
mod output;
mod path;
mod preproc;
mod quote;
mod session;
mod srcfile;
mod token;
mod x86;

pub use host::{Host, StdHost, os_bytes};
pub use session::run;

/// The release of NASM that this port follows.
pub const NASM_VERSION: &str = "3.02";
