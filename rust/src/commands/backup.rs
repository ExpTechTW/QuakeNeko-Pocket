// Upstream: apps/desktop/src-tauri/src/commands/backup.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! `backup_command{cmd}` (docs/STATE.md 3.5, P19): export the settings to a
//! `.json.gz` archive, preview one, and import the chosen sections. The work
//! is [`qn_engine::backup`]'s. The preview token cache is the hub's
//! ([`ShellHub::backups`](crate::hub::ShellHub::backups)).
//!
//! `path: null` opens a native dialog on the desktop. Here the app picks or
//! makes the path first, so a null one is refused.
//!
//! `apply` only writes the store. Its change reaches every window as the
//! `config` and `responses` notices (the `qn-shared` thread), so this
//! command notifies nobody.

use qn_engine::SharedState;
use qn_engine::backup::{self, BackupCommand, BackupReply, BackupTokens};

use super::{Call, Reply, json};

/// Run `cmd` on `shared`'s store with the preview tokens `tokens`.
pub(crate) fn run(
    shared: &SharedState,
    tokens: &BackupTokens,
    cmd: BackupCommand,
) -> Result<BackupReply, String> {
    if matches!(
        cmd,
        BackupCommand::Export { path: None, .. } | BackupCommand::Preview { path: None }
    ) {
        return Err("backup_command needs a path: a phone has no file dialog".into());
    }
    backup::run(shared, tokens, cmd).map_err(|err| err.to_string())
}

pub(super) fn backup_command(call: &Call) -> Result<Reply, String> {
    json(call.hub.backup(&call.window, call.arg("cmd")?)?)
}

#[cfg(test)]
mod tests {
    use std::io::Read;
    use std::path::{Path, PathBuf};
    use std::sync::mpsc::Receiver;
    use std::time::Duration;

    use qn_engine::config::backup_codecs;
    use serde_json::{Value, json};

    use crate::commands::tests::{call, smoke_hub};
    use crate::notice::tests::page_channel;
    use crate::test_support::temp_dir;

    /// The engine's settings archive with every section.
    fn fixture() -> PathBuf {
        Path::new(env!("QNP_ENGINE_CHECKOUT"))
            .join("crates/qn-engine/tests/fixtures/settings/settings-v1-all.json.gz")
    }

    /// The settings and the responses summary at `revision`, from a page's
    /// notices of one import.
    fn notices_at(rx: &Receiver<Value>, revision: u64) -> (Value, Value) {
        let (mut config, mut responses) = (None, None);
        while config.is_none() || responses.is_none() {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .unwrap_or_else(|_| panic!("no config and responses notices at {revision}"));
            if notice["type"] == "config" && notice["config"]["revision"] == json!(revision) {
                config = Some(notice["config"].clone());
            } else if notice["type"] == "responses" && notice["revision"] == json!(revision) {
                responses = Some(notice["summary"].clone());
            }
        }
        (config.expect("config"), responses.expect("responses"))
    }

    /// The settings of a desktop come to the phone: an import from the desk
    /// reaches both windows, and what is exported afterwards is the same.
    #[test]
    fn an_archive_from_the_desktop_is_applied_everywhere() {
        let hub = smoke_hub();
        let desk = hub.open_desk().expect("a desk");
        let (main_page, main_rx) = page_channel();
        let (desk_page, desk_rx) = page_channel();
        hub.live.subscribe(main_page);
        hub.shell_for(&desk).expect("desk").subscribe(desk_page);
        let backup = |cmd: Value| call(&hub, &desk, "backup_command", &json!({ "cmd": cmd }));

        let preview = backup(json!({"type": "preview", "path": fixture()})).expect("preview");
        assert_eq!(preview["problems"], json!([]));
        let names: Vec<&str> = backup_codecs().iter().map(|codec| codec.name()).collect();
        assert_eq!(
            preview["sections"].as_array().map(Vec::len),
            Some(names.len())
        );
        let plan: Value = names
            .iter()
            .map(|name| ((*name).to_owned(), json!("overwrite")))
            .collect::<serde_json::Map<_, _>>()
            .into();
        let applied = backup(json!({"type": "apply", "token": preview["token"], "plan": plan}))
            .expect("apply");
        assert_eq!(
            applied["sections"].as_array().map(Vec::len),
            Some(names.len())
        );
        assert_eq!(hub.backups.pending(), None, "apply drops the token");

        let at = hub.shared.config.view().expect("view").revision;
        for rx in [&main_rx, &desk_rx] {
            let (config, summary) = notices_at(rx, at);
            assert_eq!(config["general"]["theme"], json!("light"));
            assert_eq!(config["map"]["base"], json!("terrain"));
            assert_eq!(summary["epoch_count"], json!(2));
        }

        let dir = temp_dir("backup");
        let out = dir.join("all.json.gz");
        let exported = backup(json!({"type": "export", "sections": names, "path": out}));
        assert_eq!(exported.expect("export")["sections"], json!(names));
        let read = |path: &Path| -> Value {
            let raw = std::fs::read(path).expect("archive");
            let mut text = String::new();
            flate2::read::GzDecoder::new(raw.as_slice())
                .read_to_string(&mut text)
                .expect("gunzip");
            serde_json::from_str(&text).expect("JSON")
        };
        let (written, original) = (read(&out), read(&fixture()));
        for name in ["general", "map", "sources", "time"] {
            assert_eq!(
                written["sections"][name]["data"], original["sections"][name]["data"],
                "{name}"
            );
        }
        let _ = std::fs::remove_dir_all(&dir);
        hub.shutdown_all();
    }

    #[test]
    fn a_missing_path_is_refused_and_an_unknown_window_too() {
        let hub = smoke_hub();
        for cmd in [
            json!({"type": "preview", "path": null}),
            json!({"type": "export", "sections": ["map"], "path": null}),
        ] {
            let err = call(&hub, "main", "backup_command", &json!({ "cmd": cmd }))
                .expect_err("no file dialog");
            assert!(err.contains("needs a path"), "{err}");
        }
        let err = call(
            &hub,
            "manual-9",
            "backup_command",
            &json!({"cmd": {"type": "inventory"}}),
        );
        assert_eq!(err, Err("unknown window manual-9".into()));
        hub.shutdown_all();
    }
}
