//! Errors and warnings.

/// The class of a warning starts at this bit of the severity.
pub(crate) const WARN_SHR: u32 = 16;

/// The warning is on.
pub(crate) const WARN_ST_ENABLED: u8 = 1;
/// The warning counts as an error.
pub(crate) const WARN_ST_ERROR: u8 = 2;

pub(crate) const WARN_INIT_OFF: u8 = 0;
pub(crate) const WARN_INIT_ON: u8 = WARN_ST_ENABLED;
pub(crate) const WARN_INIT_ERR: u8 = WARN_ST_ENABLED | WARN_ST_ERROR;
