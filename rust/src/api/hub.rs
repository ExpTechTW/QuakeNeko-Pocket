//! The engine hub: everything Dart can do with the engine.
//!
//! The surface is small on purpose. Commands and notices are the desktop
//! app's, as JSON, so a new one needs no new binding; see
//! `src/commands/mod.rs` for the list and `src/notice.rs` for the notices.

use anyhow::{Result, anyhow};

use crate::commands::Reply;
use crate::frb_generated::StreamSink;
use crate::notice::RETAINED;
use crate::shell::Page;
use crate::startup::{self, HubDirs};
use crate::{calls, hub};

/// One item of a window's stream.
#[derive(Debug)]
pub enum EngineMessage {
    /// A QNFR frame. It may leave out what the frame before it of the same
    /// viewport already had.
    Frame(Vec<u8>),
    /// The JSON text of a notice, an object with a `type`.
    Notice(String),
}

/// What a command answers.
#[derive(Debug)]
pub enum EngineReply {
    Json(String),
    Bytes(Vec<u8>),
    /// The command was refused or failed. Not an `Err`: those arrive in Dart
    /// with a Rust backtrace in the text, and this one is shown to the user.
    Failed(String),
}

/// The live window's label.
#[flutter_rust_bridge::frb(sync)]
pub fn live_window() -> String {
    hub::MAIN_WINDOW.to_owned()
}

/// The notice types a window that subscribes late gets the latest of, in the
/// order it gets them.
#[flutter_rust_bridge::frb(sync)]
pub fn retained_notice_kinds() -> Vec<String> {
    RETAINED.iter().map(|kind| (*kind).to_owned()).collect()
}

/// Starts the live engine: it opens the settings store, connects the saved
/// sources and starts the monitor by itself. When the engine already runs in
/// this process, after a hot restart, it is taken over as it is.
///
/// `data_dir` keeps the settings store, `cache_dir` what can be downloaded or
/// computed again, `events_dir` the saved events and `log_dir` the log files.
///
/// Returns the number of the page that calls. [`hub_close`], [`hub_suspend`]
/// and [`hub_resume`] take it, and do nothing for a page whose engine another
/// one took over.
pub fn hub_open(
    data_dir: String,
    cache_dir: String,
    events_dir: String,
    log_dir: String,
) -> Result<u32> {
    startup::open(&HubDirs {
        data: data_dir.into(),
        cache: cache_dir.into(),
        events: events_dir.into(),
        logs: log_dir.into(),
    })
    .map_err(|err| anyhow!(err))
}

/// Stops the engines. Does nothing when none runs.
pub fn hub_close(page: u32) {
    startup::close(page);
}

/// The app went out of sight: no window gets frames until [`hub_resume`], and
/// the monitor stops until then, unless `keep_monitor`: only for as long as
/// the system lets the process run. Call it again when that changes.
pub fn hub_suspend(page: u32, keep_monitor: bool) {
    startup::suspend(page, keep_monitor);
}

/// The app is back: every window gets the latest frame of each viewport,
/// the clock syncs, and sources that did not survive are started again.
pub fn hub_resume(page: u32) {
    startup::resume(page);
}

/// Closes the review desk `window` and stops its engine. The command
/// `open_manual_window` opens one.
pub fn desk_close(window: String) {
    if let Ok(hub) = startup::hub() {
        hub.close_desk(&window);
    }
}

/// Frames and notices of `window`'s engine, starting with every retained
/// notice and the latest frame of each viewport. One stream at a time: a
/// second call takes over from the first.
pub fn window_messages(window: String, sink: StreamSink<EngineMessage>) -> Result<()> {
    let shell = startup::hub()
        .and_then(|hub| hub.shell_for(&window))
        .map_err(|err| anyhow!(err))?;
    // `SseEncode` for [`EngineMessage`] is written into `frb_generated` by
    // codegen. `cargo expand` sets `frb_expand` and runs before that impl
    // exists, so this call is not type-checked on that pass.
    #[cfg(not(frb_expand))]
    shell.subscribe(Page::new(move |message| sink.add(message).is_ok()));
    #[cfg(frb_expand)]
    {
        let _ = (sink, shell, Page::new(|_| false));
    }
    Ok(())
}

/// Starts a command from `window` and returns the ticket [`command_finish`]
/// takes. `sync`, and quick: it only puts the call in line, so calls run in
/// the order Dart makes them.
///
/// `args_json` is a JSON object with the desktop command's arguments, or
/// empty.
#[flutter_rust_bridge::frb(sync)]
pub fn command_begin(window: String, command: String, args_json: String) -> u32 {
    calls::begin(window, &command, args_json)
}

/// Waits for the answer to a command.
pub async fn command_finish(ticket: u32) -> EngineReply {
    match calls::finish(ticket).await {
        Ok(Reply::Json(text)) => EngineReply::Json(text),
        Ok(Reply::Bytes(bytes)) => EngineReply::Bytes(bytes),
        Err(err) => EngineReply::Failed(err),
    }
}
