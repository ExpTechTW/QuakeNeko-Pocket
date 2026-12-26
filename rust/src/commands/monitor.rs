// Upstream: apps/desktop/src-tauri/src/commands/monitor.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! `monitor_command{cmd}`: the auto monitor, on the live engine from any
//! window (docs/STATE.md 3.5, P11).

use super::{Call, Reply, json};
use crate::intents::MonitorCommand;
use crate::shell::Shell;

/// `monitor_command` on `live`.
///
/// `monitor_configure` is validated and stored in the settings' `monitor`
/// section first (R6), so the store only ever holds settings the engine
/// accepts and every window sees them in its `config` notice. Only then is
/// the stored form (station codes trimmed, upper-cased, deduplicated) sent
/// to the engine. A refused one changes nothing and reaches no engine
/// (docs/STATE.md D16). The other commands go straight to the engine;
/// `monitor_replay` is refused.
pub(crate) fn run(live: &Shell, cmd: MonitorCommand) -> Result<(), String> {
    let cmd = match cmd {
        MonitorCommand::Configure(settings) => {
            let view = live
                .shared
                .config
                .set_monitor(settings)
                .map_err(|err| err.to_string())?;
            MonitorCommand::Configure(view.monitor)
        }
        other => other,
    };
    live.monitor_command(cmd)
}

pub(super) fn monitor_command(call: &Call) -> Result<Reply, String> {
    json(call.hub.monitor_command(&call.window, call.arg("cmd")?)?)
}
