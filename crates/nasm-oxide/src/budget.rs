//! Limits on the memory and the time of a whole session. A source cannot change them.

use crate::error::Halt;
use crate::session::Core;
use std::cell::Cell;
use std::io;
use std::sync::Arc;
use std::time::{Duration, Instant};

/// How much one call of [`run_with`](crate::run_with) may use. Beyond that the session ends with a
/// fatal error and the exit code 1. Later versions may add limits, so start with
/// [`Budget::default`] or [`Budget::UNLIMITED`] and change the fields.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[non_exhaustive]
pub struct Budget {
    /// Bytes of memory. The count is an estimate, and the real use can be a few times as high for
    /// a short time.
    pub memory: u64,
    /// Steps such as reading a line, making a token or writing the bytes of an instruction. An
    /// optimized build does about 20 million of them per second.
    pub steps: u64,
    /// The wall-clock time of the session. Unlike the steps it depends on the load of the system.
    /// `wasm32-unknown-unknown` has no clock and panics with such a limit.
    pub time: Option<Duration>,
}

impl Budget {
    /// No limits, like the program `nasm`.
    pub const UNLIMITED: Budget = Budget {
        memory: u64::MAX,
        steps: u64::MAX,
        time: None,
    };
}

impl Default for Budget {
    /// 1 GiB of memory and 10 billion steps, which take several minutes. The largest files of
    /// `rav1e` need 13 MiB and 190 million steps. The time has no limit.
    fn default() -> Budget {
        Budget {
            memory: 1 << 30,
            steps: 10_000_000_000,
            time: None,
        }
    }
}

/// What the session used so far, apart from what the parts of the session count themselves.
#[derive(Default)]
pub(crate) struct Meter {
    budget: Budget,
    /// The start, if the budget limits the time.
    start: Option<Instant>,
    /// Memory that lives until the end.
    kept: u64,
    /// Memory that the next pass does not need.
    pass: u64,
    /// Lookups count their steps too, and they only read the session.
    steps: Cell<u64>,
    /// The work of the tokens at which [`Core::check_tokens`] checks again.
    next_check: u64,
    /// The fatal error is on its way, and its messages need no more checks.
    exceeded: bool,
}

impl Meter {
    pub(crate) fn new(budget: Budget) -> Meter {
        Meter {
            budget,
            start: budget.time.map(|_| Instant::now()),
            ..Meter::default()
        }
    }

    pub(crate) fn step(&self, count: usize) {
        self.steps
            .set(self.steps.get().saturating_add(count as u64));
    }

    /// Counts the comparison of `count` texts with a text of this length.
    pub(crate) fn compare(&self, count: usize, length: usize) {
        self.step(count.saturating_mul((length >> 6).saturating_add(1)));
    }

    pub(crate) fn keep(&mut self, bytes: usize) {
        self.kept = self.kept.saturating_add(bytes as u64);
    }

    pub(crate) fn add(&mut self, bytes: u64) {
        self.pass = self.pass.saturating_add(bytes);
    }

    pub(crate) fn release(&mut self, bytes: u64) {
        self.pass = self.pass.saturating_sub(bytes);
    }

    pub(crate) fn pass_start(&mut self) {
        self.pass = 0;
    }
}

impl Core<'_> {
    /// The same as [`Core::check_budget`] for loops over tokens. It is cheap, because it looks at
    /// the budget only after many new tokens or a long text.
    #[inline]
    pub(crate) fn check_tokens(&mut self) -> Result<(), Halt> {
        let work = self.tk.work();
        if work < self.meter.next_check {
            return Ok(());
        }
        self.meter.next_check = work.saturating_add(1000);
        self.check_budget()
    }

    fn memory_used(&self) -> u64 {
        self.meter
            .kept
            .saturating_add(self.meter.pass)
            .saturating_add(self.tk.memory())
            .saturating_add(self.pp.memory())
            .saturating_add(self.list.memory())
    }

    /// Reads a file. The session ends if the file needs more memory than there is left. The
    /// caller counts the memory of the contents that it keeps.
    pub(crate) fn read_file(&mut self, name: &[u8]) -> Result<io::Result<Arc<[u8]>>, Halt> {
        let left = self.meter.budget.memory.saturating_sub(self.memory_used());
        let result = self.host.read_limited(name, left.saturating_add(1));
        if let Ok(contents) = &result {
            let size = contents.len() as u64;
            self.meter.step((size >> 6) as usize);
            self.meter.add(size);
            self.check_budget()?;
            self.meter.release(size);
        }
        Ok(result)
    }

    /// Ends the session if it used too much.
    pub(crate) fn check_budget(&mut self) -> Result<(), Halt> {
        let memory = self.memory_used();
        let meter = &self.meter;
        let steps = meter.steps.get().saturating_add(self.tk.work());
        let budget = meter.budget;
        let late = match (meter.start, budget.time) {
            (Some(start), Some(time)) => start.elapsed() > time,
            _ => false,
        };
        let cancelled = self.host.cancelled();
        let within = memory <= budget.memory && steps <= budget.steps && !late && !cancelled;
        if within || meter.exceeded {
            return Ok(());
        }
        self.meter.exceeded = true;
        let msg = if cancelled {
            "the session was cancelled".to_owned()
        } else if memory > budget.memory {
            format!(
                "the source needs more than {} bytes of memory",
                budget.memory
            )
        } else if steps > budget.steps {
            format!("the source needs more than {} steps", budget.steps)
        } else {
            let time = budget.time.unwrap_or_default();
            format!("the source needs more than {time:?} of time")
        };
        Err(self.fatal(msg))
    }
}
