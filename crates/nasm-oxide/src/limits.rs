//! Limits on the work of the assembler, set by the command line and by pragmas.

use crate::bytes::bfmt;
use crate::error::{ERR_USAGE, ERR_WARNING, Halt};
use crate::generated::warnings::{WARN_OTHER, WARN_PRAGMA_BAD, WARN_PRAGMA_UNKNOWN};
use crate::session::{Core, Pass};

pub(crate) const LIMIT_PASSES: usize = 0;
pub(crate) const LIMIT_STALLED: usize = 1;
pub(crate) const LIMIT_MACRO_LEVELS: usize = 2;
pub(crate) const LIMIT_MACRO_TOKENS: usize = 3;
pub(crate) const LIMIT_MMACROS: usize = 4;
pub(crate) const LIMIT_REP: usize = 5;
pub(crate) const LIMIT_EVAL: usize = 6;
pub(crate) const LIMIT_LINES: usize = 7;
pub(crate) const LIMIT_PARAMS: usize = 8;
pub(crate) const LIMIT_MAX: usize = 9;

/// From here on a limit is the same as no limit.
pub(crate) const LIMIT_MAX_VAL: i64 = i64::MAX >> 1;

pub(crate) type Limits = [i64; LIMIT_MAX];

pub(crate) struct LimitInfo {
    pub(crate) name: &'static str,
    pub(crate) help: &'static str,
    pub(crate) default: i64,
    pub(crate) max: i64,
}

const fn info(name: &'static str, help: &'static str, default: i64, max: i64) -> LimitInfo {
    LimitInfo {
        name,
        help,
        default,
        max,
    }
}

pub(crate) static LIMIT_INFO: [LimitInfo; LIMIT_MAX] = [
    info(
        "passes",
        "total number of passes",
        LIMIT_MAX_VAL,
        LIMIT_MAX_VAL,
    ),
    info(
        "stalled-passes",
        "number of passes without forward progress",
        1000,
        LIMIT_MAX_VAL,
    ),
    info(
        "macro-levels",
        "levels of macro expansion",
        10_000,
        LIMIT_MAX_VAL,
    ),
    info(
        "macro-tokens",
        "tokens processed during single-line macro expansion",
        10_000_000,
        LIMIT_MAX_VAL,
    ),
    info(
        "mmacros",
        "multi-line macros before final return",
        100_000,
        LIMIT_MAX_VAL,
    ),
    info("rep", "%rep count", 1_000_000, LIMIT_MAX_VAL),
    info("eval", "expression evaluation descent", 8192, LIMIT_MAX_VAL),
    info(
        "lines",
        "total source lines processed",
        2_000_000_000,
        LIMIT_MAX_VAL,
    ),
    info(
        "params",
        "multi-line macro parameter count",
        16_383,
        (i32::MAX >> 1) as i64,
    ),
];

pub(crate) fn default_limits() -> Limits {
    let mut limits = [0; LIMIT_MAX];
    for (limit, info) in limits.iter_mut().zip(&LIMIT_INFO) {
        *limit = info.default;
    }
    limits
}

pub(crate) fn limit_str(value: i64) -> String {
    if value < LIMIT_MAX_VAL {
        value.to_string()
    } else {
        "unlimited".to_owned()
    }
}

impl Core<'_> {
    pub(crate) fn limit(&self, limit: usize) -> i64 {
        self.limits.get(limit).copied().unwrap_or(0)
    }

    /// Returns whether the name and the value were good.
    pub(crate) fn set_limit(&mut self, name: &[u8], value: &[u8]) -> Result<bool, Halt> {
        let started = self.pass != Pass::Init;
        let class = |pragma| {
            ERR_WARNING
                | if started {
                    pragma
                } else {
                    WARN_OTHER | ERR_USAGE
                }
        };
        let found = LIMIT_INFO
            .iter()
            .position(|info| name.eq_ignore_ascii_case(info.name.as_bytes()));
        let Some((index, info)) = found.and_then(|index| Some((index, LIMIT_INFO.get(index)?)))
        else {
            self.error(
                class(WARN_PRAGMA_UNKNOWN),
                bfmt!("unknown limit: `", name, "'"),
            )?;
            return Ok(false);
        };
        let from_cmdline = self.cmdline_limits.get(index).copied().unwrap_or(0);
        let initial = if from_cmdline != 0 {
            from_cmdline
        } else {
            info.default
        };
        let new = match value.to_ascii_lowercase().as_slice() {
            b"*" | b"reset" | b"init" => initial,
            b"default" => info.default,
            b"unlimited" | b"maximum" | b"max" => info.max,
            _ => match self.readnum(value)? {
                Some(0) => initial,
                Some(number) if number > info.max => {
                    if info.max < LIMIT_MAX_VAL {
                        self.error(
                            class(WARN_PRAGMA_BAD),
                            bfmt!(
                                "excessive limit value `",
                                name,
                                " ",
                                value,
                                "' capped to ",
                                info.max
                            ),
                        )?;
                    }
                    info.max
                }
                Some(number) if number > 0 => number,
                _ => {
                    self.error(
                        class(WARN_PRAGMA_BAD),
                        bfmt!("invalid limit value: `", name, " ", value, "'"),
                    )?;
                    return Ok(false);
                }
            },
        };
        if let Some(limit) = self.limits.get_mut(index) {
            *limit = new;
        }
        Ok(true)
    }
}
