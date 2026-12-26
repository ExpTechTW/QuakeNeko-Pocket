// Upstream: apps/desktop/src-tauri/src/commands/engine.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! Commands that forward to an engine. Views and events go to the caller's
//! engine (see [`ShellHub`](crate::hub::ShellHub)). Sources and the NTP
//! server are settings, in [`super::config`]; the monitor's command is in
//! [`super::monitor`].

use std::time::Duration;

use qn_engine::{DataSourceConfig, test_source_connection};

use super::{Call, Reply, json};

pub(super) fn engine_info(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.engine_info())
}

pub(super) fn event_command(call: &Call) -> Result<Reply, String> {
    json(call.hub.event_command(&call.window, call.arg("cmd")?)?)
}

pub(super) fn set_viewport(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.set_viewport(call.arg("spec")?)?)
}

pub(super) fn set_helicorder(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.set_helicorder(call.arg("spec")?)?)
}

pub(super) fn remove_viewport(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.remove_viewport(call.arg("id")?)?)
}

pub(super) fn search_available_streams(call: &Call) -> Result<Reply, String> {
    let limit = call.opt("limit")?.unwrap_or(60);
    json(
        call.shell()?
            .search_available_streams(call.arg("query")?, limit)?,
    )
}

pub(super) fn list_available_stations(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.list_available_stations()?)
}

pub(super) fn subscribe_channels(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.subscribe_channels(call.arg("nslcs")?)?)
}

pub(super) fn unsubscribe_channels(call: &Call) -> Result<Reply, String> {
    json(call.shell()?.unsubscribe_channels(call.arg("nslcs")?)?)
}

pub(super) fn test_source(call: &Call) -> Result<Reply, String> {
    let source: DataSourceConfig = call.arg("source")?;
    json(test_source_connection(&source, Duration::from_secs(12)))
}
