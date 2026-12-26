// Upstream: apps/desktop/src-tauri/src/commands/logs.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! The process log: frontend reports, the log folder and the recent entries.

use super::{Call, Reply, json};
use crate::logging;

/// Reports a frontend failure in the process log.
pub(super) fn frontend_log(call: &Call) -> Result<Reply, String> {
    let level: String = call.arg("level")?;
    let message: String = call.arg("message")?;
    logging::record_frontend(&level, &message);
    json(())
}

pub(super) fn log_dir(_: &Call) -> Result<Reply, String> {
    json(logging::active_dir())
}

/// The recent entries. With `after`, which the desktop does not have, only
/// those newer than that `seq` ([`logging::entries_after`]).
pub(super) fn log_entries(call: &Call) -> Result<Reply, String> {
    json(logging::entries_after(call.opt("after")?.unwrap_or(0)))
}

pub(super) fn log_clear(_: &Call) -> Result<Reply, String> {
    logging::clear_recent();
    json(())
}
