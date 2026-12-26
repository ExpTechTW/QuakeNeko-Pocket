// Upstream: apps/desktop/src-tauri/src/commands/mod.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7
// Upstream: apps/desktop/src-tauri/src/lib.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7 (generate_handler!)

//! The desktop's Tauri commands, by area, behind one generic call.
//!
//! [`COMMANDS`] is the counterpart of the desktop's `generate_handler!`: the
//! same names, arguments and results. A command it has and a phone cannot
//! run is in [`OMITTED`] with the reason, so asking for it says why.

pub(crate) mod backup;
pub(crate) mod config;
pub(crate) mod engine;
pub(crate) mod files;
pub(crate) mod history;
pub(crate) mod logs;
pub(crate) mod monitor;
pub(crate) mod responses;
pub(crate) mod windows;

use std::sync::Arc;

use serde::de::DeserializeOwned;
use serde::{Deserialize, Serialize};
use serde_json::{Map, Value};

use crate::hub::ShellHub;
use crate::shell::Shell;

/// What a command answers.
#[derive(Debug, PartialEq, Eq)]
pub(crate) enum Reply {
    /// JSON text, `null` for a command without a result.
    Json(String),
    /// A PNG. The desktop sends it as base64, for want of a binary reply.
    Bytes(Vec<u8>),
}

/// `value` as a command's JSON result.
fn json<T: Serialize>(value: T) -> Result<Reply, String> {
    serde_json::to_string(&value)
        .map(Reply::Json)
        .map_err(|err| err.to_string())
}

/// One call of a command from a window.
pub(crate) struct Call {
    pub(crate) hub: Arc<ShellHub>,
    /// The caller's label.
    pub(crate) window: String,
    pub(crate) command: &'static Command,
    args: Map<String, Value>,
}

impl Call {
    /// `args_json` is a JSON object, or empty for no arguments.
    pub(crate) fn new(
        hub: Arc<ShellHub>,
        window: String,
        command: &'static Command,
        args_json: &str,
    ) -> Result<Self, String> {
        let args = if args_json.is_empty() {
            Map::new()
        } else {
            serde_json::from_str(args_json)
                .map_err(|err| format!("invalid args for command `{}`: {err}", command.name))?
        };
        Ok(Self {
            hub,
            window,
            command,
            args,
        })
    }

    pub(crate) fn run(&self) -> Result<Reply, String> {
        (self.command.run)(self)
    }

    /// The caller's shell.
    fn shell(&self) -> Result<Arc<Shell>, String> {
        self.hub.shell_for(&self.window)
    }

    /// Argument `name`, given in snake_case. Tauri renames the parameters of
    /// a command to camelCase for its page, so both spellings are read: a
    /// call copied from the desktop's `client.ts` works as it is.
    fn value(&self, name: &str) -> Option<&Value> {
        self.args
            .get(name)
            .or_else(|| self.args.get(&camel_case(name)))
    }

    /// A required argument.
    fn arg<T: DeserializeOwned>(&self, name: &str) -> Result<T, String> {
        let value = self
            .value(name)
            .ok_or_else(|| self.invalid(name, "missing"))?;
        T::deserialize(value).map_err(|err| self.invalid(name, &err.to_string()))
    }

    /// An optional argument: absent and `null` are the same.
    fn opt<T: DeserializeOwned>(&self, name: &str) -> Result<Option<T>, String> {
        match self.value(name) {
            None => Ok(None),
            Some(value) => {
                Option::<T>::deserialize(value).map_err(|err| self.invalid(name, &err.to_string()))
            }
        }
    }

    fn invalid(&self, name: &str, why: &str) -> String {
        format!(
            "invalid args `{name}` for command `{}`: {why}",
            self.command.name
        )
    }
}

fn camel_case(name: &str) -> String {
    let mut out = String::with_capacity(name.len());
    let mut upper = false;
    for c in name.chars() {
        if c == '_' {
            upper = true;
        } else if upper {
            out.extend(c.to_uppercase());
            upper = false;
        } else {
            out.push(c);
        }
    }
    out
}

/// How a command runs ([`crate::calls`]).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum Turn {
    /// In the order the window sent it, after the one before: a plain `fn`
    /// on the desktop, where Tauri runs it on the main thread. Two viewport
    /// changes must not overtake each other.
    InOrder,
    /// On a thread of its own, holding up no other: an `async fn` on the
    /// desktop. It waits for a server, a file or the engine's read-only
    /// threads, for up to a minute.
    Aside,
}

pub(crate) struct Command {
    pub(crate) name: &'static str,
    pub(crate) turn: Turn,
    run: fn(&Call) -> Result<Reply, String>,
}

const fn in_order(name: &'static str, run: fn(&Call) -> Result<Reply, String>) -> Command {
    Command {
        name,
        turn: Turn::InOrder,
        run,
    }
}

const fn aside(name: &'static str, run: fn(&Call) -> Result<Reply, String>) -> Command {
    Command {
        name,
        turn: Turn::Aside,
        run,
    }
}

pub(crate) static COMMANDS: &[Command] = &[
    aside("backup_command", backup::backup_command),
    aside("config_command", config::config_command),
    in_order("engine_info", engine::engine_info),
    in_order("frontend_log", logs::frontend_log),
    in_order("set_viewport", engine::set_viewport),
    in_order("set_helicorder", engine::set_helicorder),
    in_order("event_command", engine::event_command),
    in_order("remove_viewport", engine::remove_viewport),
    in_order("search_available_streams", engine::search_available_streams),
    aside("list_available_stations", engine::list_available_stations),
    in_order("subscribe_channels", engine::subscribe_channels),
    in_order("unsubscribe_channels", engine::unsubscribe_channels),
    aside("test_source", engine::test_source),
    in_order("monitor_command", monitor::monitor_command),
    aside("render_report_png", files::render_report_png),
    aside("render_intensity_png", files::render_intensity_png),
    in_order("log_dir", logs::log_dir),
    in_order("log_entries", logs::log_entries),
    in_order("log_clear", logs::log_clear),
    aside("analyze_channel", responses::analyze_channel),
    aside("intensity_map", responses::intensity_map),
    aside("inspect_channel", responses::inspect_channel),
    in_order("get_responses_summary", responses::get_responses_summary),
    aside("import_response_files", responses::import_response_files),
    aside("query_responses", responses::query_responses),
    aside("delete_response_epoch", responses::delete_response_epoch),
    aside("clear_responses", responses::clear_responses),
    aside("classify_dropped_paths", responses::classify_dropped_paths),
    aside(
        "import_temporary_response_files",
        responses::import_temporary_response_files,
    ),
    aside(
        "query_temporary_responses",
        responses::query_temporary_responses,
    ),
    aside(
        "delete_temporary_response_epoch",
        responses::delete_temporary_response_epoch,
    ),
    aside(
        "clear_temporary_responses",
        responses::clear_temporary_responses,
    ),
    aside(
        "save_temporary_response_epoch",
        responses::save_temporary_response_epoch,
    ),
    aside(
        "save_temporary_responses",
        responses::save_temporary_responses,
    ),
    aside("open_manual_window", windows::open_manual_window),
    aside("probe_history_region", history::probe_history_region),
    aside("search_global_stations", history::search_global_stations),
    in_order("fetch_history", history::fetch_history),
    in_order("import_mseed_paths", files::import_mseed_paths),
];

/// The desktop's other commands, and why a phone has none.
pub(crate) const OMITTED: &[(&str, &str)] = &[
    ("quit", "the system ends the app"),
    ("subscribe_frames", "the window's stream carries the frames"),
    (
        "subscribe_events",
        "the window's stream carries the notices",
    ),
    ("frame_drawn", "it counts frames for the desktop's checks"),
    ("play_alert_sound", "the app plays its own sounds"),
    ("open_auto_events_dir", "there is no file manager to open"),
    ("open_saved_events_dir", "there is no file manager to open"),
    ("open_log_dir", "there is no file manager to open"),
    ("save_report_png", "share the image of render_report_png"),
    (
        "save_intensity_png",
        "share the image of render_intensity_png",
    ),
    ("save_png_bytes", "share the image itself"),
    ("open_log_window", "the log is a route"),
    ("open_helicorder_window", "the helicorder is a route"),
    ("open_analysis_window", "the analysis is a route"),
    (
        "pick_and_import_response_files",
        "pick the files, then import_response_files",
    ),
    (
        "pick_and_import_response_folders",
        "pick the files, then import_response_files",
    ),
    (
        "pick_mseed_files",
        "pick the files, then import_mseed_paths",
    ),
    ("window_focus", "there are no windows"),
    ("window_request_attention", "there are no windows"),
    ("get_hardware_acceleration", "it is a webview's setting"),
    ("restart_app", "the system starts the app"),
    ("update_pending", "the store updates the app"),
    ("update_check", "the store updates the app"),
    ("update_restart", "the store updates the app"),
];

/// The command `name`, or what to tell a caller that asked for another.
pub(crate) fn find(name: &str) -> Result<&'static Command, String> {
    if let Some(command) = COMMANDS.iter().find(|command| command.name == name) {
        return Ok(command);
    }
    match OMITTED.iter().find(|(omitted, _)| *omitted == name) {
        Some((_, why)) => Err(format!("{name} is not available on a phone: {why}")),
        None => Err(format!("unknown command {name}")),
    }
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;

    use std::collections::BTreeSet;
    use std::path::Path;

    use serde_json::json;

    use crate::modes::Mode;
    use crate::notice::tests::smoke_shared;

    /// An offline hub, on a store in memory.
    pub(crate) fn smoke_hub() -> Arc<ShellHub> {
        let live = Arc::new(Shell::start(Mode::Smoke, smoke_shared(), None, None));
        ShellHub::new(live, None, None)
    }

    /// `command` as Dart asks for it.
    pub(crate) fn call(
        hub: &Arc<ShellHub>,
        window: &str,
        command: &str,
        args: &Value,
    ) -> Result<Value, String> {
        let call = Call::new(
            Arc::clone(hub),
            window.into(),
            find(command)?,
            &args.to_string(),
        )?;
        match call.run()? {
            Reply::Json(text) => Ok(serde_json::from_str(&text).expect("JSON reply")),
            Reply::Bytes(bytes) => Ok(json!({ "bytes": bytes.len() })),
        }
    }

    /// The commands of the desktop's `generate_handler!`, in the engine
    /// checkout this crate is built from.
    fn desktop_commands() -> BTreeSet<String> {
        let source =
            Path::new(env!("QNP_ENGINE_CHECKOUT")).join("apps/desktop/src-tauri/src/lib.rs");
        let text = std::fs::read_to_string(&source).expect("the desktop's lib.rs");
        let (_, rest) = text.split_once("generate_handler![").expect("handler");
        let (list, _) = rest.split_once(']').expect("end of the handler");
        list.split(',')
            .map(str::trim)
            .filter(|path| !path.is_empty())
            .map(|path| path.rsplit("::").next().expect("name").to_owned())
            .collect()
    }

    /// An engine upgrade that adds a desktop command, or drops one, has to
    /// be answered here.
    #[test]
    fn every_desktop_command_is_offered_or_left_out_on_purpose() {
        let offered: BTreeSet<String> = COMMANDS.iter().map(|c| c.name.to_owned()).collect();
        let omitted: BTreeSet<String> = OMITTED.iter().map(|(n, _)| (*n).to_owned()).collect();
        assert_eq!(offered.len(), COMMANDS.len(), "a command is listed twice");
        assert_eq!(omitted.len(), OMITTED.len(), "a command is listed twice");
        assert!(offered.is_disjoint(&omitted));
        let ours: BTreeSet<String> = offered.union(&omitted).cloned().collect();
        assert_eq!(ours, desktop_commands());
    }

    #[test]
    fn a_command_the_phone_lacks_says_so() {
        let hub = smoke_hub();
        let refused =
            |command: &str| call(&hub, "main", command, &json!({})).expect_err("no such command");
        assert_eq!(refused("make_coffee"), "unknown command make_coffee");
        assert_eq!(
            refused("pick_mseed_files"),
            "pick_mseed_files is not available on a phone: pick the files, then import_mseed_paths"
        );
        assert_eq!(
            call(&hub, "manual-7", "engine_info", &json!({})),
            Err("unknown window manual-7".into())
        );
        hub.shutdown_all();
    }

    /// Dart sends the Rust parameter names; a call copied from the desktop's
    /// page has Tauri's camelCase ones.
    #[test]
    fn arguments_are_read_in_both_spellings_and_checked() {
        let hub = smoke_hub();
        let query = |args: Value| call(&hub, "main", "render_report_png", &args);
        assert_eq!(camel_case("tz_offset_secs"), "tzOffsetSecs");
        assert_eq!(camel_case("spec"), "spec");
        // No event to draw yet: both got as far as the engine.
        let snake = query(json!({"theme": "dark", "tz_offset_secs": 28_800}));
        let camel = query(json!({"theme": "dark", "tzOffsetSecs": 28_800}));
        let err = snake.expect_err("nothing to draw");
        assert!(!err.contains("invalid args"), "{err}");
        assert_eq!(camel, Err(err));

        assert_eq!(
            query(json!({"tz_offset_secs": 0})),
            Err("invalid args `theme` for command `render_report_png`: missing".into())
        );
        let err = query(json!({"theme": "dark", "tz_offset_secs": "east"})).expect_err("type");
        assert!(
            err.starts_with("invalid args `tz_offset_secs` for command `render_report_png`: "),
            "{err}"
        );
        let not_an_object = Call::new(
            Arc::clone(&hub),
            "main".into(),
            find("engine_info").expect("command"),
            "[1]",
        );
        assert!(not_an_object.is_err());
        hub.shutdown_all();
    }

    #[test]
    fn a_command_answers_with_the_desktops_json() {
        let hub = smoke_hub();
        let info = call(&hub, "main", "engine_info", &json!({})).expect("engine info");
        let label = crate::version::label(qn_engine::version());
        assert!(info.as_str().is_some_and(|s| s.contains(&label)), "{info}");
        // A command without a result answers null, as Tauri does.
        assert_eq!(
            call(&hub, "main", "remove_viewport", &json!({"id": "main"})),
            Ok(Value::Null)
        );
        let view = call(
            &hub,
            "main",
            "config_command",
            &json!({"cmd": {"type": "get"}}),
        );
        assert_eq!(view.expect("settings")["map"]["show_labels"], json!(true));
        hub.shutdown_all();
    }

    /// The desk is opened by the command too, and its answer is the label
    /// the desk's stream and commands are asked for with.
    #[test]
    fn open_manual_window_answers_the_desks_label() {
        let hub = smoke_hub();
        let open = |args: Value| call(&hub, "main", "open_manual_window", &args);
        assert_eq!(open(json!({})), Ok(json!("manual-1")));
        assert_eq!(open(json!({"event": null})), Ok(json!("manual-1")));
        assert_eq!(hub.open_desk(), "manual-1");
        assert!(open(json!({"event": {"kind": "auto"}})).is_err());
        assert_eq!(
            open(json!({
                "event": {"kind": "auto", "id": "a", "time": 1.0, "stations": []},
                "tab": "events",
            })),
            Ok(json!("manual-1"))
        );
        hub.shutdown_all();
    }
}
