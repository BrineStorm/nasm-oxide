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

mod error;
mod generated;
mod token;
mod x86;

/// The release of NASM that this port follows.
pub const NASM_VERSION: &str = "3.02";
