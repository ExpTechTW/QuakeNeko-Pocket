// Upstream: apps/desktop/src-tauri/src/hub.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! The live shell and the review desks' shells, routed by window label.
//!
//! A desk is what the desktop calls a manual window. A phone shows one window
//! at a time but keeps several desks, up to [`MAX_DESKS`]. The desktop's
//! helicorder and analysis windows are routes here, and use the label of the
//! window they were opened from.

use std::path::PathBuf;
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex, Weak};

use qn_engine::backup::{BackupCommand, BackupReply, BackupTokens};
use qn_engine::{EngineCommand, HistorySourceRequest, SharedState};

use crate::intents::{EventCommand, MonitorCommand};
use crate::lock;
use crate::modes::Mode;
use crate::notice::{
    add_mirror, publish_config, publish_responses, remove_mirror, spawn_forwarder,
    spawn_shared_forwarder,
};
use crate::review::{DeskChoice, EventRef, choose_desk, workspace_dirty};
use crate::shell::Shell;
use crate::startup::within_close_limit;

/// The live window's label, the desktop's.
pub(crate) const MAIN_WINDOW: &str = "main";

/// The most review desks open at once. The desktop has no limit; a phone ends
/// the app that takes too much memory, and every desk is an engine with the
/// samples, frames and results of its events.
///
/// Measured with `what_a_desk_costs`, a release build on a Mac: an empty desk
/// takes under 1 MB. One with three minutes of 24 stations (72 channels at
/// 100 Hz), every row drawn as a spectrogram, picked and located, takes about
/// 60 MB. The first automatic picks of the process add some 250 MB once, for
/// the picker's model and the travel-time tables. Four such desks come to
/// 0.5 GB, next to the page's own maps and frames, and a longer event costs
/// more in proportion. That is as much as this app should ask of a phone for
/// desks of which one at most is on screen.
pub(crate) const MAX_DESKS: usize = 4;

/// What opening one more is refused with. A key and not a sentence: the page
/// asks the user which desk to close.
pub(crate) const DESK_LIMIT: &str = "desk_limit";

/// A review desk while it is open.
struct Desk {
    /// `manual-<n>`, as the desktop labels its manual windows. The number
    /// grows with each desk opened, so a command that was on its way to a
    /// closed desk never lands in the next one.
    label: String,
    shell: Arc<Shell>,
}

/// The live streaming shell, which keeps running for the whole process, and
/// the review desks, each an offline engine of its own while it is open.
pub(crate) struct ShellHub {
    /// This hub, for the shells it lists ([`Shell::hub`]).
    me: Weak<ShellHub>,
    pub(crate) live: Arc<Shell>,
    /// The store, settings and clock every shell shares: the live shell's.
    pub(crate) shared: Arc<SharedState>,
    /// The settings file a backup preview read, kept for `apply` under its
    /// token (docs/STATE.md 3.5): one at a time, for ten minutes.
    pub(crate) backups: BackupTokens,
    /// In the order they were opened.
    desks: Mutex<Vec<Desk>>,
    /// Held while a desk opens, so two requests at once stay within
    /// [`MAX_DESKS`].
    opening: Mutex<()>,
    /// Cache directory (FDSN / global catalog caches).
    data_dir: Option<PathBuf>,
    events_dir: Option<PathBuf>,
    next_desk: AtomicU64,
}

impl ShellHub {
    /// The hub around `live`, whose shared state the desks get too.
    /// Starts the `qn-shared` thread, which publishes the settings view and
    /// the responses summary into every shell, now and after each change,
    /// and sends `RefreshResponses` to every engine when the response epochs
    /// change (docs/STATE.md R5, D18).
    pub(crate) fn new(
        live: Arc<Shell>,
        data_dir: Option<PathBuf>,
        events_dir: Option<PathBuf>,
    ) -> Arc<Self> {
        let shared = Arc::clone(&live.shared);
        let hub = Arc::new_cyclic(|me: &Weak<Self>| {
            *lock(&live.hub) = me.clone();
            Self {
                me: me.clone(),
                live,
                shared,
                backups: BackupTokens::new(),
                desks: Mutex::new(Vec::new()),
                opening: Mutex::new(()),
                data_dir,
                events_dir,
                next_desk: AtomicU64::new(1),
            }
        });
        let weak = Arc::downgrade(&hub);
        spawn_shared_forwarder(&hub.shared, move || weak.upgrade().map(|hub| hub.shells()));
        hub
    }

    /// The live shell, and every open desk's.
    pub(crate) fn shells(&self) -> Vec<Arc<Shell>> {
        let mut shells = vec![Arc::clone(&self.live)];
        shells.extend(lock(&self.desks).iter().map(|desk| Arc::clone(&desk.shell)));
        shells
    }

    /// The global station catalogue has loaded: every engine fills its
    /// stations from it, the desks' included (docs/STATE.md D19).
    pub(crate) fn global_catalog_ready(&self) {
        for shell in self.shells() {
            let _ = shell.send(EngineCommand::ApplyGlobalCatalog);
        }
    }

    pub(crate) fn shell_for(&self, label: &str) -> Result<Arc<Shell>, String> {
        if label == MAIN_WINDOW {
            return Ok(Arc::clone(&self.live));
        }
        lock(&self.desks)
            .iter()
            .find(|desk| desk.label == label)
            .map(|desk| Arc::clone(&desk.shell))
            .ok_or_else(|| format!("unknown window {label}"))
    }

    /// The live shell: the streaming engine, the auto monitor and the NTP clock.
    pub(crate) fn live(&self) -> Arc<Shell> {
        Arc::clone(&self.live)
    }

    /// The live shell, for a command from window `caller` that changes
    /// app-wide state: the auto monitor. It reaches the live engine whichever
    /// window sends it (STATE.md D1-D3); the desks' engines are offline.
    /// `caller` must still be a known window. Sources and the NTP server are
    /// settings, which `config_command` sends to the live engine.
    fn live_for(&self, caller: &str) -> Result<Arc<Shell>, String> {
        let _ = self.shell_for(caller)?;
        Ok(self.live())
    }

    /// The monitor's settings are validated and stored before the live
    /// engine gets them (see [`crate::commands::monitor::run`]).
    pub(crate) fn monitor_command(&self, caller: &str, cmd: MonitorCommand) -> Result<(), String> {
        let live = self.live_for(caller)?;
        crate::commands::monitor::run(&live, cmd)
    }

    /// An event command, in window `caller`'s engine (see
    /// [`Self::event_shell_for`]).
    pub(crate) fn event_command(&self, caller: &str, cmd: EventCommand) -> Result<(), String> {
        self.event_shell_for(caller, &cmd)?.event_command(cmd)
    }

    /// The shell an event command from window `caller` goes to: the
    /// window's own, except a catalogue refresh, which goes to the live
    /// engine, the owner of the catalogue every window shows (docs/STATE.md
    /// D21).
    pub(crate) fn event_shell_for(
        &self,
        caller: &str,
        cmd: &EventCommand,
    ) -> Result<Arc<Shell>, String> {
        if matches!(cmd, EventCommand::RefreshCatalog) {
            self.live_for(caller)
        } else {
            self.shell_for(caller)
        }
    }

    /// `backup_command` from window `caller`, over the shared store: an
    /// import from any window reaches every window through the store's
    /// change (see [`crate::commands::backup::run`]). `caller` must be a
    /// known window.
    ///
    /// An import that wrote `workspace` also sends every window the view:
    /// a commit of only `workspace` sends no `config` notice
    /// ([`crate::notice::sends_config`]), and the main window learns from
    /// the view's `section_revisions.workspace` that its layout was
    /// replaced, so it loads it again instead of saving the old one over it
    /// (docs/STATE.md P20).
    pub(crate) fn backup(&self, caller: &str, cmd: BackupCommand) -> Result<BackupReply, String> {
        let _ = self.shell_for(caller)?;
        let reply = crate::commands::backup::run(&self.shared, &self.backups, cmd)?;
        if let BackupReply::Applied { sections, .. } = &reply
            && sections.iter().any(|s| s.section == "workspace")
        {
            publish_config(&self.shells());
        }
        Ok(reply)
    }

    /// Opens a new, empty desk and returns its label. Refused with
    /// [`DESK_LIMIT`] while [`MAX_DESKS`] are open.
    pub(crate) fn open_desk(&self) -> Result<String, String> {
        let _one = lock(&self.opening);
        if lock(&self.desks).len() >= MAX_DESKS {
            return Err(DESK_LIMIT.into());
        }
        let seq = self.next_desk.fetch_add(1, Ordering::SeqCst);
        let label = format!("manual-{seq}");
        let shell = Arc::new(Shell::start(
            Mode::Manual,
            Arc::clone(&self.shared),
            self.data_dir.clone(),
            self.events_dir.clone(),
        ));
        *lock(&shell.hub) = self.me.clone();
        spawn_forwarder(&shell);
        // Listed first, so a change from now on reaches it through the
        // `qn-shared` thread; then the current view and responses summary,
        // for its page. The live catalogue likewise: mirrored from now on,
        // the latest one now.
        lock(&self.desks).push(Desk {
            label: label.clone(),
            shell: Arc::clone(&shell),
        });
        publish_config(std::slice::from_ref(&shell));
        publish_responses(std::slice::from_ref(&shell));
        add_mirror(&self.live, &shell);
        if lock(&self.live.frames).held {
            shell.hold_frames();
        }
        Ok(label)
    }

    /// Every open desk, with whether its workspace has unsaved changes
    /// ([`workspace_dirty`], from its latest `event` notice), for
    /// [`choose_desk`].
    fn desk_states(&self) -> Vec<(String, bool)> {
        // Listed first, so no shell lock is taken under the hub's.
        let desks: Vec<(String, Arc<Shell>)> = lock(&self.desks)
            .iter()
            .map(|desk| (desk.label.clone(), Arc::clone(&desk.shell)))
            .collect();
        desks
            .into_iter()
            .map(|(label, shell)| {
                let dirty = workspace_dirty(shell.retained_notice("event").as_deref());
                (label, dirty)
            })
            .collect()
    }

    /// `open_manual_window{event}`: the desk [`choose_desk`] names, opened
    /// when that is a new one, and handed the reference. Its label. Refused as
    /// [`Self::open_desk`] is.
    pub(crate) fn review(&self, event: Option<&EventRef>) -> Result<String, String> {
        let label = match choose_desk(event.is_some(), &self.desk_states()) {
            DeskChoice::Reuse(label) => label,
            DeskChoice::Open => self.open_desk()?,
        };
        if let Some(event) = event {
            self.shell_for(&label)?.hand_off(event.notice());
        }
        Ok(label)
    }

    /// Closes the desk `label` and stops its engine. Does nothing when it is
    /// not open any more.
    pub(crate) fn close_desk(&self, label: &str) {
        let closed = {
            let mut desks = lock(&self.desks);
            desks
                .iter()
                .position(|desk| desk.label == label)
                .map(|index| desks.remove(index))
        };
        self.stop(closed.into_iter().collect());
    }

    /// Closes every desk: a restarted page does not know of them.
    pub(crate) fn close_all_desks(&self) {
        let closed = std::mem::take(&mut *lock(&self.desks));
        self.stop(closed);
    }

    /// Stops the engines of desks that are not listed any more. One in the
    /// middle of a download or a travel-time table stops after it, and the
    /// caller, which may be about to open the next desk, does not wait for
    /// that ([`within_close_limit`]).
    fn stop(&self, closed: Vec<Desk>) {
        if closed.is_empty() {
            return;
        }
        for desk in &closed {
            remove_mirror(&self.live, &desk.shell);
        }
        within_close_limit(move || {
            // All at once: none waits for the last work of another.
            std::thread::scope(|scope| {
                for desk in &closed {
                    scope.spawn(|| desk.shell.shutdown());
                }
            });
        });
    }

    /// `import_mseed_paths` from window `label` (see
    /// [`Shell::import_mseed_paths`]).
    pub(crate) fn import_mseed_paths(
        &self,
        label: &str,
        paths: Vec<String>,
        append: bool,
    ) -> Result<usize, String> {
        self.shell_for(label)?.import_mseed_paths(paths, append)
    }

    /// A history fetch in window `label`'s engine, of archives named by
    /// source id (see [`Shell::fetch_history`]).
    pub(crate) fn fetch_history(
        &self,
        label: &str,
        t0: f64,
        t1: f64,
        requests: Vec<HistorySourceRequest>,
    ) -> Result<(), String> {
        self.shell_for(label)?.fetch_history(t0, t1, requests)
    }

    pub(crate) fn shutdown_all(&self) {
        self.close_all_desks();
        self.live.shutdown();
        self.shared.stop_clock();
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::sync::atomic::AtomicUsize;
    use std::thread;
    use std::time::{Duration, Instant};

    use qn_core::Nslc;
    use qn_engine::config::ViewPart;
    use qn_engine::{
        ClockSpec, ConfigCommand, ConfigStore, ConfigView, DataSourceConfig, LinkPhase,
        MonitorSettings, Store,
    };
    use serde_json::{Value, json};
    use std::sync::mpsc;

    use crate::commands::config::run;
    use crate::notice::tests::{NtpProbe, page_channel, shell_on, shell_with, smoke_shared};
    use crate::notice::{config_notice, ntp_json, publish_notice};

    /// A new desk of the hub.
    fn desk(hub: &ShellHub) -> (String, Arc<Shell>) {
        let label = hub.open_desk().expect("a desk");
        let shell = hub.shell_for(&label).expect("the open desk");
        (label, shell)
    }

    /// The number of events in `shell`'s workspace.
    fn events_of(shell: &Shell) -> usize {
        shell
            .retained_notice("event")
            .and_then(|n| n["event"]["events"].as_array().map(Vec::len))
            .unwrap_or(0)
    }

    /// `shell`'s workspace as if it held an event with unsaved changes, or
    /// one without.
    fn workspace(shell: &Shell, dirty: bool) {
        lock(&shell.retained).keep(
            "event",
            Arc::new(json!({"type": "event", "event": {
                "dirty": false,
                "events": [{"id": "e1", "dirty": dirty}],
            }})),
        );
    }

    #[test]
    fn the_live_window_and_the_desks_are_isolated() {
        let hub = smoke_hub();
        assert!(Arc::ptr_eq(&hub.shell_for("main").unwrap(), &hub.live));
        assert!(hub.shell_for("manual-1").is_err());

        let (first, one) = desk(&hub);
        let (second, two) = desk(&hub);
        assert_eq!((first.as_str(), second.as_str()), ("manual-1", "manual-2"));
        assert!(!Arc::ptr_eq(&one, &hub.live));
        assert!(!Arc::ptr_eq(&one, &two));
        assert_eq!(hub.shells().len(), 3);

        // An event in a desk's workspace stays there.
        spawn_forwarder(&hub.live);
        hub.event_command(&first, EventCommand::NewEvent)
            .expect("new event");
        wait_for("the desk's workspace", || events_of(&one) == 1);
        assert_eq!(events_of(&two), 0);
        assert_eq!(events_of(&hub.live), 0);

        // Closing a desk stops its engine and leaves the others alone, and
        // its label is not used again: a late command finds nothing.
        hub.close_desk(&first);
        assert!(hub.shell_for(&first).is_err());
        assert!(
            one.engine.inspect().is_err(),
            "a closed desk's engine runs on"
        );
        two.engine.inspect().expect("the other desk's engine runs");
        hub.live.engine.inspect().expect("the live engine runs");
        let (third, _) = desk(&hub);
        assert_eq!(third, "manual-3");
        hub.close_desk(&first);
        assert_eq!(hub.shells().len(), 3, "a late close of the first");

        hub.close_all_desks();
        assert!(two.engine.inspect().is_err());
        assert_eq!(hub.shells().len(), 1);
        hub.live.engine.inspect().expect("the live engine runs");
        hub.shutdown_all();
    }

    /// Requests at once stay within the limit too, and a desk that closes
    /// leaves its place.
    #[test]
    fn at_the_limit_a_desk_has_to_close_first() {
        let hub = smoke_hub();
        let opened: Vec<Result<String, String>> = thread::scope(|scope| {
            let threads: Vec<_> = (0..MAX_DESKS + 2)
                .map(|_| scope.spawn(|| hub.open_desk()))
                .collect();
            threads
                .into_iter()
                .map(|t| t.join().expect("no panic"))
                .collect()
        });
        let (labels, refused): (Vec<_>, Vec<_>) = opened.into_iter().partition(Result::is_ok);
        assert_eq!(labels.len(), MAX_DESKS);
        assert!(refused.iter().all(|r| *r == Err(DESK_LIMIT.into())));
        assert_eq!(hub.review(None), Err(DESK_LIMIT.into()));

        // A desk without changes still takes an event.
        let reference =
            EventRef::parse(&json!({"kind": "catalog", "id": "us1"})).expect("reference");
        let newest = format!("manual-{MAX_DESKS}");
        assert_eq!(hub.review(Some(&reference)), Ok(newest));
        for shell in &hub.shells()[1..] {
            workspace(shell, true);
        }
        assert_eq!(hub.review(Some(&reference)), Err(DESK_LIMIT.into()));

        hub.close_desk("manual-1");
        let next = format!("manual-{}", MAX_DESKS + 1);
        assert_eq!(hub.review(Some(&reference)), Ok(next));
        hub.shutdown_all();
    }

    /// A desk in the middle of a download: its engine cannot stop before the
    /// server has answered, and the next desk must not wait for that.
    #[test]
    fn a_busy_desk_does_not_hold_up_the_next_one() {
        let hub = smoke_hub();
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind a slow archive");
        let endpoint = format!("http://{}", listener.local_addr().expect("address"));
        let (asked_tx, asked) = mpsc::channel();
        let (answer, wait) = mpsc::channel::<()>();
        thread::spawn(move || {
            let held: Vec<_> = listener
                .incoming()
                .take(1)
                .inspect(|_| {
                    let _ = asked_tx.send(());
                })
                .collect();
            // Until the test is over with it, which drops `answer`.
            let _ = wait.recv();
            drop(held);
        });
        store_sources(
            &hub.live,
            vec![json!({
                "id": "slow",
                "name": "Slow archive",
                "protocol": "fdsn",
                "auto_connect": false,
                "endpoint": endpoint,
            })],
        );
        let (label, shell) = desk(&hub);
        hub.fetch_history(
            &label,
            1_700_000_000.0,
            1_700_000_600.0,
            vec![HistorySourceRequest {
                source_id: "slow".into(),
                channels: vec![Nslc::parse("TW.NACB..HHZ").expect("code")],
            }],
        )
        .expect("fetch_history");
        asked
            .recv_timeout(Duration::from_secs(10))
            .expect("the archive is asked");

        let closing = Instant::now();
        hub.close_desk(&label);
        assert!(closing.elapsed() < Duration::from_secs(5));
        assert!(hub.shell_for(&label).is_err());
        desk(&hub);

        // It has stopped once its download has ended.
        drop(answer);
        let weak = Arc::downgrade(&shell);
        drop(shell);
        wait_for("the closed desk to end", || weak.strong_count() == 0);
        hub.shutdown_all();
    }

    /// `open_manual_window{event}`: the reference reaches one desk's page
    /// only, once, and waits for a page that has not subscribed yet. Unsaved
    /// changes, which a desk's latest `event` notice tells of, send it to
    /// another desk.
    #[test]
    fn a_hand_off_reaches_one_desk_and_never_goes_over_unsaved_changes() {
        let hub = smoke_hub();
        let reference = EventRef::parse(&json!({
            "kind": "auto", "id": "qn-a", "time": 100.0, "stations": ["TW.NACB"],
        }))
        .expect("reference");
        let (main_page, main_rx) = page_channel();
        hub.live.subscribe(main_page);
        let reviews = |rx: &mpsc::Receiver<Value>| -> Vec<Value> {
            rx.try_iter().filter(|n| n["type"] == "review").collect()
        };

        // No desk yet: one opens, and its page gets the reference once.
        let label = hub.review(Some(&reference)).expect("opens a desk");
        assert_eq!(label, "manual-1");
        let one = hub.shell_for(&label).expect("the desk");
        let (page, rx) = page_channel();
        one.subscribe(page);
        assert_eq!(reviews(&rx), [reference.notice()]);
        assert!(
            lock(&one.last_notice)
                .as_ref()
                .is_none_or(|last| last["type"] != "review")
        );
        let (page, rx_one) = page_channel();
        one.subscribe(page);
        assert!(reviews(&rx_one).is_empty());

        // An open desk without changes takes the next one directly.
        assert_eq!(hub.review(Some(&reference)).as_deref(), Ok("manual-1"));
        assert_eq!(reviews(&rx_one), [reference.notice()]);
        assert!(lock(&one.handoff).is_none());

        // With unsaved changes it goes to a new desk.
        workspace(&one, true);
        assert_eq!(hub.review(Some(&reference)).as_deref(), Ok("manual-2"));
        let two = hub.shell_for("manual-2").expect("the second desk");
        let (page, rx_two) = page_channel();
        two.subscribe(page);
        assert_eq!(reviews(&rx_two), [reference.notice()]);

        // The newest one without changes, whether it is the last or not.
        let (three, _) = desk(&hub);
        assert_eq!(hub.review(Some(&reference)), Ok(three.clone()));
        workspace(&hub.shell_for(&three).expect("the third desk"), true);
        assert_eq!(hub.review(Some(&reference)).as_deref(), Ok("manual-2"));
        assert_eq!(reviews(&rx_two), [reference.notice()]);

        // Without an event there is nothing to hand over: a new desk.
        assert_eq!(hub.review(None).as_deref(), Ok("manual-4"));
        assert!(reviews(&rx_one).is_empty(), "over unsaved changes");
        assert!(reviews(&main_rx).is_empty(), "never to the live window");
        hub.shutdown_all();
    }

    /// This process's memory in MB as macOS and iOS count it, compressed
    /// pages included: what the system ends an app for.
    fn footprint_mb() -> f64 {
        let out = std::process::Command::new("footprint")
            .args(["-f", "bytes", "-p", &std::process::id().to_string()])
            .output()
            .expect("footprint, a tool of macOS");
        let text = String::from_utf8_lossy(&out.stdout);
        let bytes = text
            .split_once("Footprint: ")
            .and_then(|(_, rest)| rest.split_whitespace().next())
            .and_then(|n| n.parse::<f64>().ok())
            .unwrap_or_else(|| panic!("no footprint in {text:?}"));
        bytes / 1e6
    }

    /// Three minutes at 100 Hz of `stations` three-component stations, what a
    /// review of a local earthquake loads, as one file. They are Taiwan's own
    /// codes, so the engine knows where they are, and it is noise with a
    /// burst that moves out, so that picks are found.
    fn local_earthquake(dir: &std::path::Path, stations: &[&str]) -> Vec<String> {
        const RATE: usize = 100;
        const SECONDS: usize = 180;
        let mut noise = 0x9e37_79b9_u32;
        let mut paths = Vec::new();
        for (index, station) in stations.iter().enumerate() {
            let (p, s) = (40 + index, 50 + 2 * index);
            for channel in ["HHZ", "HHN", "HHE"] {
                let mut text = format!(
                    "TIMESERIES TW_{station}__{channel}_D, {} samples, {RATE} sps, \
                     2026-12-13T08:00:00.000000, SLIST, FLOAT, COUNTS\n",
                    RATE * SECONDS
                );
                for sample in 0..RATE * SECONDS {
                    noise ^= noise << 13;
                    noise ^= noise >> 17;
                    noise ^= noise << 5;
                    let second = sample / RATE;
                    let gain = match second {
                        t if t >= s && t < s + 30 => 4_000.0,
                        t if t >= p && t < p + 30 => 800.0,
                        _ => 20.0,
                    };
                    let value = gain * (f64::from(noise) / f64::from(u32::MAX) - 0.5);
                    text.push_str(&format!("{value:.1}\n"));
                }
                let path = dir.join(format!("{station}.{channel}.ascii"));
                std::fs::write(&path, text).expect("write the file");
                paths.push(path.display().to_string());
            }
        }
        paths
    }

    /// What [`MAX_DESKS`] is chosen from: the memory of a desk as it opens,
    /// with a local earthquake loaded and drawn, and after a pick and a
    /// location. Run it by hand, on a Mac:
    ///
    /// ```text
    /// cargo test --release --lib -- --ignored --nocapture what_a_desk_costs
    /// ```
    #[test]
    #[ignore = "measures memory; run it by hand"]
    fn what_a_desk_costs() {
        const STATIONS: [&str; 24] = [
            "NACB", "SSLB", "YHNB", "YULB", "TPUB", "TWGB", "ALS", "ANP", "CHK", "CHN1", "CHN5",
            "CHY", "ECL", "EHY", "ELD", "ENT", "ESL", "HEN", "HWA", "ILA", "KAU", "NSK", "TAP",
            "TCU",
        ];
        let dir = crate::test_support::temp_dir("desk-memory");
        let shared = smoke_shared();
        let live = Arc::new(Shell::start(
            Mode::Smoke,
            shared,
            Some(dir.join("cache")),
            Some(dir.join("events")),
        ));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, Some(dir.join("cache")), Some(dir.join("events")));
        let files = local_earthquake(&dir, &STATIONS);
        thread::sleep(Duration::from_secs(2));
        let mut before = footprint_mb();
        println!("the wall alone: {before:.0} MB");
        let mut step = |what: &str| {
            thread::sleep(Duration::from_secs(1));
            let now = footprint_mb();
            println!("{what}: {:+.0} MB, {now:.0} MB in all", now - before);
            before = now;
        };

        let desks: Vec<_> = (0..MAX_DESKS).map(|_| desk(&hub)).collect();
        step(&format!("{MAX_DESKS} empty desks"));
        let event = |shell: &Shell, what: &str, done: &dyn Fn(&Value) -> bool| {
            let started = Instant::now();
            while !shell
                .retained_notice("event")
                .is_some_and(|n| done(&n["event"]))
            {
                assert!(started.elapsed() < Duration::from_secs(300), "no {what}");
                thread::sleep(Duration::from_millis(50));
            }
            println!("  {what}: {:.1} s", started.elapsed().as_secs_f64());
        };
        for (label, shell) in &desks {
            hub.import_mseed_paths(label, files.clone(), false)
                .expect("import");
            wait_for("the files", || {
                shell.retained_notice("mseed_loaded").is_some()
            });
            step(&format!("{label} with the event"));

            let loaded = shell.retained_notice("mseed_loaded").expect("files");
            let mseed = &loaded["mseed"];
            let channels = mseed["channels"].clone();
            let rows: Vec<Value> = channels
                .as_array()
                .expect("channels")
                .iter()
                .filter(|c| c["cha"] == "HHZ")
                .map(|c| json!({"nslc": c, "kind": "spectrogram"}))
                .collect();
            assert_eq!(rows.len(), STATIONS.len());
            let spec = json!({
                "id": "main", "rows": rows, "px_width": 2400,
                "window": {"kind": "fixed", "t0": mseed["t0"], "t1": mseed["t1"]},
                "display": {
                    "utc_offset_secs": 28_800, "axis_px_width": 1200,
                    "filter": {"kind": "none"},
                },
            });
            shell
                .set_viewport(serde_json::from_value(spec).expect("viewport"))
                .expect("set_viewport");
            wait_for("a frame", || !lock(&shell.frames).latest.is_empty());
            step(&format!("{label} drawn, every row a spectrogram"));

            let pick: EventCommand = serde_json::from_value(json!({
                "type": "auto_pick", "channels": channels,
                "t0": mseed["t0"], "t1": mseed["t1"],
            }))
            .expect("auto_pick");
            shell.event_command(pick).expect("auto_pick");
            event(shell, "picks", &|e| {
                e["pending"].is_null() && e["picks"].as_array().is_some_and(|p| !p.is_empty())
            });
            // The location and the magnitudes follow by themselves.
            thread::sleep(Duration::from_secs(4));
            let done = shell.retained_notice("event").expect("event");
            println!(
                "  {} picks, origin {}",
                done["event"]["picks"].as_array().map_or(0, Vec::len),
                done["event"]["origin"]["lat"]
            );
            step(&format!("{label} picked and located"));
        }
        for (label, _) in &desks {
            let closing = Instant::now();
            hub.close_desk(label);
            println!(
                "  closed in {:.0} ms",
                closing.elapsed().as_secs_f64() * 1e3
            );
        }
        drop(desks);
        step("every desk closed");
        hub.shutdown_all();
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Answers every HTTP request with 204 (FDSN's "no data") and counts the
    /// station-service queries, so the test never leaves the machine.
    fn fdsn_stub() -> (String, Arc<AtomicUsize>) {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind FDSN stub");
        let url = format!("http://{}", listener.local_addr().expect("stub address"));
        let queries = Arc::new(AtomicUsize::new(0));
        let counted = Arc::clone(&queries);
        thread::spawn(move || {
            for stream in listener.incoming() {
                let Ok(mut stream) = stream else { break };
                let mut buf = [0u8; 4096];
                let n = stream.read(&mut buf).unwrap_or(0);
                if String::from_utf8_lossy(&buf[..n]).contains("/fdsnws/station/") {
                    counted.fetch_add(1, Ordering::SeqCst);
                }
                let _ = stream.write_all(
                    b"HTTP/1.1 204 No Content\r\nContent-Length: 0\r\nConnection: close\r\n\r\n",
                );
            }
        });
        (url, queries)
    }

    /// A local port with nothing listening: the SeedLink link fails at once.
    fn closed_port() -> u16 {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        listener.local_addr().expect("address").port()
    }

    fn wait_for(what: &str, mut done: impl FnMut() -> bool) {
        let started = Instant::now();
        while !done() {
            assert!(
                started.elapsed() < Duration::from_secs(10),
                "timed out waiting for {what}"
            );
            thread::sleep(Duration::from_millis(20));
        }
    }

    fn monitor_field(shell: &Shell, field: &str) -> Value {
        shell
            .retained_notice("monitor")
            .as_ref()
            .map_or(Value::Null, |notice| notice["monitor"][field].clone())
    }

    /// The monitor's commands from a manual window reach the live engine
    /// (D2). The source and NTP commands are settings now, and their own
    /// tests send them from a manual window too
    /// (`source_commands_from_any_window_reach_the_live_engine`,
    /// `set_time_from_a_file_window_changes_the_shared_clock`).
    #[test]
    fn file_windows_send_monitor_commands_to_the_live_shell() {
        let live = Arc::new(shell_with(None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (from, manual) = desk(&hub);
        assert_eq!(from, "manual-1");

        counted_source(&hub);
        let now = hub.live().engine.inspect().expect("live inspect");
        assert_eq!(now.source, "P1 local");

        // Monitor settings: excluding TW.P1T empties the live monitor.
        wait_for("the live monitor to count TW.P1T", || {
            monitor_field(&hub.live, "stations_total") == json!(1)
        });
        let settings = MonitorSettings {
            exclude: vec!["TW.P1T".into()],
            ..MonitorSettings::default()
        };
        hub.monitor_command(&from, MonitorCommand::Configure(settings))
            .expect("monitor_configure");
        wait_for("the live monitor to drop TW.P1T", || {
            monitor_field(&hub.live, "stations_total") == json!(0)
        });
        hub.monitor_command(&from, MonitorCommand::Start)
            .expect("monitor_start");
        wait_for("the live monitor to start", || {
            !matches!(
                monitor_field(&hub.live, "state").as_str(),
                Some("stopped") | None
            )
        });
        hub.monitor_command(&from, MonitorCommand::Stop)
            .expect("monitor_stop");
        wait_for("the live monitor to stop", || {
            monitor_field(&hub.live, "state") == json!("stopped")
        });
        let replay = MonitorCommand::Replay {
            t0: 100.0,
            t1: 760.0,
            speed: 20.0,
        };
        assert!(hub.monitor_command(&from, replay).is_err());

        // None of it reached the manual engine.
        let untouched = manual.engine.inspect().expect("manual inspect");
        assert_eq!(untouched.source, "");
        assert!(untouched.subscribed.is_empty());
        assert!(
            manual.retained_notice("monitor").is_none(),
            "a monitor command reached the manual engine"
        );

        hub.shutdown_all();
    }

    /// A live source the monitor counts: one station, three components, on
    /// a closed local port with no FDSN, so nothing leaves the machine.
    fn counted_source(hub: &ShellHub) {
        let mut streams: Vec<Nslc> = ["TW.P1T..HHZ", "TW.P1T..HHN", "TW.P1T..HHE"]
            .iter()
            .map(|code| Nslc::parse(code).expect("channel code"))
            .collect();
        streams.sort();
        let source: DataSourceConfig = serde_json::from_value(json!({
            "id": "p1",
            "name": "P1 local",
            "protocol": "seedlink",
            "endpoint": format!("127.0.0.1:{}", closed_port()),
            "fdsn": "",
            "streams": streams,
        }))
        .expect("source config");
        hub.live
            .send(EngineCommand::ConnectSources(vec![source]))
            .expect("connect the source");
    }

    #[test]
    fn monitor_configure_from_any_window_persists_only_valid_settings() {
        let live = Arc::new(shell_with(None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (from, manual) = desk(&hub);
        let (main_page, main_rx) = page_channel();
        let (file_page, file_rx) = page_channel();
        hub.live.subscribe(main_page);
        manual.subscribe(file_page);
        counted_source(&hub);
        wait_for("the live monitor to count TW.P1T", || {
            monitor_field(&hub.live, "stations_total") == json!(1)
        });

        // From the file window: validated, stored in its normal form, sent
        // to every window, and applied by the live monitor (D2).
        let settings = MonitorSettings {
            notify_magnitude: 4.5,
            autostart: false,
            exclude: vec![" tw.p1t ".into(), "TW.P1T".into()],
            ..MonitorSettings::default()
        };
        hub.monitor_command(&from, MonitorCommand::Configure(settings))
            .expect("monitor_configure");
        let stored = MonitorSettings {
            notify_magnitude: 4.5,
            autostart: false,
            exclude: vec!["TW.P1T".into()],
            ..MonitorSettings::default()
        };
        let view = hub.shared.config.view().expect("view");
        assert_eq!(view.monitor, stored);
        for rx in [&main_rx, &file_rx] {
            let (config, _) = config_until(rx, view.revision);
            assert_eq!(config["monitor"]["exclude"], json!(["TW.P1T"]));
            assert_eq!(config["monitor"]["notify_magnitude"], json!(4.5));
        }
        wait_for("the live monitor to leave TW.P1T out", || {
            monitor_field(&hub.live, "stations_total") == json!(0)
        });

        // Out of range or a bad station code: refused with the reason;
        // nothing is stored and no engine gets it (D16).
        let refused = [
            MonitorSettings {
                step_s: 0.0,
                ..MonitorSettings::default()
            },
            MonitorSettings {
                window_s: 4_000.0,
                ..MonitorSettings::default()
            },
            MonitorSettings {
                notify_magnitude: 10.5,
                ..MonitorSettings::default()
            },
            MonitorSettings {
                exclude: vec!["not a code".into()],
                ..MonitorSettings::default()
            },
        ];
        for (caller, bad) in [from.as_str(), "main", from.as_str(), "main"]
            .into_iter()
            .zip(refused)
        {
            let err = hub
                .monitor_command(caller, MonitorCommand::Configure(bad.clone()))
                .expect_err("invalid settings");
            assert!(err.contains("invalid settings"), "{bad:?}: {err}");
        }
        let after = hub.shared.config.view().expect("view");
        assert_eq!(after.revision, view.revision);
        assert_eq!(after.monitor, stored);
        thread::sleep(Duration::from_millis(300));
        assert_eq!(
            monitor_field(&hub.live, "stations_total"),
            json!(0),
            "a refused configure reached the live monitor"
        );

        // From main too; an unknown window is refused.
        hub.monitor_command(
            "main",
            MonitorCommand::Configure(MonitorSettings::default()),
        )
        .expect("from main");
        assert_eq!(
            hub.shared.config.view().expect("view").monitor,
            MonitorSettings::default()
        );
        wait_for("the live monitor to count TW.P1T again", || {
            monitor_field(&hub.live, "stations_total") == json!(1)
        });
        hub.monitor_command(&from, MonitorCommand::Configure(stored.clone()))
            .expect("from the desk again");
        assert_eq!(hub.shared.config.view().expect("view").monitor, stored);
        let before = hub.shared.config.view().expect("view").revision;
        assert!(
            hub.monitor_command("manual-99", MonitorCommand::Configure(stored))
                .is_err()
        );
        assert_eq!(hub.shared.config.view().expect("view").revision, before);

        assert!(
            manual.retained_notice("monitor").is_none(),
            "a monitor command reached the manual engine"
        );
        hub.shutdown_all();
    }

    #[test]
    fn set_time_from_a_file_window_changes_the_shared_clock() {
        let first = NtpProbe::spawn();
        let second = NtpProbe::spawn();
        let store = Store::in_memory().expect("store");
        ConfigStore::new(store.clone())
            .apply(set("time", json!({"ntp_server": first.addr})))
            .expect("set time");
        let shared = SharedState::new(
            store,
            ClockSpec::Ntp {
                host: None,
                fallbacks: Vec::new(),
            },
        )
        .expect("shared state");
        let live = Arc::new(shell_on(shared));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (from, manual) = desk(&hub);
        let (page, rx) = page_channel();
        manual.subscribe(page);
        assert_eq!(ntp_json(&hub.live)["server"], json!(first.addr));

        // `set{time}` from the file window: stored trimmed, sent to every
        // window, and the one clock switches (D3).
        let view = run(
            &hub.live,
            &from,
            set(
                "time",
                json!({"ntp_server": format!("  {}  ", second.addr)}),
            ),
        )
        .expect("set time");
        assert_eq!(view.time.ntp_server.as_deref(), Some(second.addr.as_str()));
        let (config, _) = config_until(&rx, view.revision);
        assert_eq!(config["time"]["ntp_server"], json!(second.addr));
        wait_for("the shared clock to switch", || {
            ntp_json(&manual)["server"] == json!(second.addr)
        });
        assert_eq!(ntp_json(&hub.live)["server"], json!(second.addr));

        // An invalid host is refused: the setting and the clock stay.
        let err = run(
            &hub.live,
            &from,
            set("time", json!({"ntp_server": "time host"})),
        )
        .expect_err("a host with a space");
        assert!(err.contains("invalid settings"), "{err}");
        let held = hub.shared.config.view().expect("view").time.ntp_server;
        assert_eq!(held.as_deref(), Some(second.addr.as_str()));

        // Another section leaves the clock alone.
        let view =
            run(&hub.live, &from, set("map", json!({"show_labels": false}))).expect("set map");
        config_until(&rx, view.revision);
        assert_eq!(ntp_json(&manual)["server"], json!(second.addr));

        // `set{time}` from the main window points the clock at the host
        // too (D15).
        run(
            &hub.live,
            "main",
            set("time", json!({"ntp_server": first.addr})),
        )
        .expect("set time from main");
        wait_for("the clock to follow the new host", || {
            ntp_json(&hub.live)["server"] == json!(first.addr)
        });
        assert_eq!(ntp_json(&manual)["server"], json!(first.addr));
        hub.shutdown_all();
    }

    /// Stores `sources` in this order from the main window, each replacing
    /// the configured source of its id in place or added last.
    fn store_sources(live: &Shell, sources: Vec<Value>) -> ConfigView {
        let mut view = None;
        for source in sources {
            view = Some(
                run(live, "main", ConfigCommand::SourceUpsert { source }).expect("source_upsert"),
            );
        }
        view.expect("at least one source")
    }

    fn set(section: &str, patch: Value) -> ConfigCommand {
        ConfigCommand::Set {
            section: section.into(),
            patch: patch.as_object().cloned().expect("patch object"),
            base_revision: None,
        }
    }

    /// `set{workspace}` from the stored workspace revision, as the main
    /// window sends it.
    fn set_workspace(hub: &ShellHub, patch: Value) -> ConfigCommand {
        let view = hub.shared.config.view().expect("view");
        ConfigCommand::Set {
            section: "workspace".into(),
            patch: patch.as_object().cloned().expect("patch object"),
            base_revision: Some(
                view.section_revisions
                    .get("workspace")
                    .copied()
                    .unwrap_or(0),
            ),
        }
    }

    fn smoke_hub() -> Arc<ShellHub> {
        let live = Arc::new(Shell::start(Mode::Smoke, smoke_shared(), None, None));
        ShellHub::new(live, None, None)
    }

    /// The revisions of the `config` notices a page gets, until the one with
    /// `revision`, which is returned.
    fn config_until(rx: &mpsc::Receiver<Value>, revision: u64) -> (Value, Vec<u64>) {
        let mut seen = Vec::new();
        loop {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .unwrap_or_else(|_| panic!("no config notice with revision {revision}"));
            if notice["type"] != json!("config") {
                continue;
            }
            let got = notice["config"]["revision"].as_u64().expect("revision");
            seen.push(got);
            if got == revision {
                return (notice["config"].clone(), seen);
            }
            assert!(got < revision, "revision {got} came before {revision}");
        }
    }

    fn retained_revision(shell: &Shell) -> Option<u64> {
        shell
            .retained_notice("config")
            .as_ref()
            .and_then(|notice| notice["config"]["revision"].as_u64())
    }

    #[test]
    fn config_notice_reaches_live_and_file_windows() {
        let hub = smoke_hub();
        let (label, file) = desk(&hub);
        assert!(Arc::ptr_eq(&hub.live.shared, &file.shared));
        let (main_page, main_rx) = page_channel();
        let (file_page, file_rx) = page_channel();
        hub.live.subscribe(main_page);
        file.subscribe(file_page);

        // A change from the manual window reaches both windows, and so does
        // one from main.
        let view =
            run(&hub.live, &label, set("map", json!({"show_labels": false}))).expect("set map");
        assert!(!view.map.show_labels);
        for rx in [&main_rx, &file_rx] {
            let (config, _) = config_until(rx, view.revision);
            assert_eq!(config["map"]["show_labels"], json!(false));
            assert!(config.get("workspace").is_none(), "{config}");
        }
        let view = run(
            &hub.live,
            "main",
            set("display", json!({"pick_display": "current"})),
        )
        .expect("set display");
        for rx in [&main_rx, &file_rx] {
            let (config, _) = config_until(rx, view.revision);
            assert_eq!(config["display"]["pick_display"], json!("current"));
        }

        // A workspace-only commit and emptying the caches send no notice;
        // the next settings change does.
        let workspace = run(
            &hub.live,
            "main",
            set_workspace(&hub, json!({"live_span_s": 120})),
        )
        .expect("set workspace");
        let cleared = run(&hub.live, "main", ConfigCommand::ClearCaches).expect("clear caches");
        assert_eq!(cleared.revision, workspace.revision + 1);
        let view = run(
            &hub.live,
            "main",
            ConfigCommand::ChannelPrefsSet {
                nslc: "tw.nacb..bhz".into(),
                spectro_db: None,
                spectro_window_s: Some(Some(4.0)),
            },
        )
        .expect("channel prefs");
        for rx in [&main_rx, &file_rx] {
            let (config, seen) = config_until(rx, view.revision);
            assert_eq!(
                config["channel_prefs"]["TW.NACB.--.BHZ"]["spectro_window_s"],
                json!(4.0)
            );
            assert!(!seen.contains(&workspace.revision), "{seen:?}");
            assert!(!seen.contains(&cleared.revision), "{seen:?}");
        }
        assert_eq!(retained_revision(&hub.live), Some(view.revision));
        assert_eq!(retained_revision(&file), Some(view.revision));
        hub.shutdown_all();
    }

    #[test]
    fn late_subscriber_gets_the_config() {
        let hub = smoke_hub();
        let first = hub.shared.config.view().expect("first view");
        // The first view is retained before any page subscribes.
        assert_eq!(retained_revision(&hub.live), Some(first.revision));

        let view = run(&hub.live, "main", set("map", json!({"base": "terrain"}))).expect("set map");
        wait_for("the live shell to retain the new view", || {
            retained_revision(&hub.live) == Some(view.revision)
        });
        let (page, rx) = page_channel();
        hub.live.subscribe(page);
        let notice = rx.recv_timeout(Duration::from_secs(2)).expect("replay");
        assert_eq!(notice["type"], json!("config"));
        assert_eq!(notice["config"]["revision"], json!(view.revision));
        assert_eq!(notice["config"]["map"]["base"], json!("terrain"));

        // A manual window opened later holds the view before its page
        // subscribes.
        let (_label, file) = desk(&hub);
        assert_eq!(retained_revision(&file), Some(view.revision));
        let (page, rx) = page_channel();
        file.subscribe(page);
        let notice = rx.recv_timeout(Duration::from_secs(2)).expect("replay");
        assert_eq!(notice["type"], json!("config"));
        assert_eq!(notice["config"]["map"]["base"], json!("terrain"));

        // An older view, published late, never replaces the retained one.
        publish_notice(&file, config_notice(&first));
        assert_eq!(retained_revision(&file), Some(view.revision));
        hub.shutdown_all();
    }

    /// `config_command` edits the Discord webhooks like any section, and
    /// `discord_test` answers with text for the user, the URL masked. The
    /// smoke engine posts to a closed port: nothing reaches Discord.
    #[test]
    fn discord_settings_and_test_messages_go_through_config_command() {
        const TOKEN: &str = "DeskT0ken-secret_value";
        let hub = smoke_hub();
        let url = format!("https://discord.com/api/webhooks/31/{TOKEN}");
        let view = run(
            &hub.live,
            "main",
            set(
                "discord",
                json!({ "webhooks": [{ "label": "主頻道", "url": url }], "update_mode": "edit" }),
            ),
        )
        .expect("set discord");
        assert_eq!(view.discord.webhooks[0].url, url);
        assert_eq!(view.discord.update_mode, qn_engine::UpdateMode::Edit);
        let test = |index: Option<usize>, url: Option<String>| {
            run(&hub.live, "main", ConfigCommand::DiscordTest { index, url })
        };
        let mut errors = Vec::new();
        for (index, url, wants) in [
            (None, None, "index or url"),
            (Some(4), None, "no webhook 4"),
            (
                None,
                Some(format!("https://example.com/api/webhooks/1/{TOKEN}")),
                "Discord webhook URL",
            ),
            (Some(0), None, "…/webhooks/31/****"),
        ] {
            let err = test(index, url).expect_err("refused");
            assert!(err.contains(wants), "{err}");
            errors.push(err);
        }
        assert!(errors.iter().all(|e| !e.contains(TOKEN)), "{errors:?}");
    }

    #[test]
    fn manual_shell_reports_the_shared_ntp_server() {
        let first = NtpProbe::spawn();
        let second = NtpProbe::spawn();
        // The one clock starts on the stored `time.ntp_server`.
        let store = Store::in_memory().expect("store");
        ConfigStore::new(store.clone())
            .apply(set("time", json!({"ntp_server": first.addr})))
            .expect("set time");
        let shared = SharedState::new(
            store,
            ClockSpec::Ntp {
                host: None,
                fallbacks: Vec::new(),
            },
        )
        .expect("shared state");
        let live = Arc::new(shell_on(shared));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (from, manual) = desk(&hub);

        // D14: the manual engine reads the shared NTP clock, not the system one.
        assert_eq!(ntp_json(&manual)["server"], json!(first.addr));
        wait_for("the shared clock to sync", || {
            ntp_json(&manual)["synced"] == json!(true)
        });
        assert_eq!(ntp_json(&manual), ntp_json(&hub.live));

        // D3, display: a server set from the manual window shows in both.
        run(
            &hub.live,
            &from,
            set("time", json!({"ntp_server": second.addr})),
        )
        .expect("set time");
        wait_for("the shared clock to switch", || {
            ntp_json(&manual)["server"] == json!(second.addr)
        });
        assert_eq!(ntp_json(&hub.live)["server"], json!(second.addr));

        // Closing the manual window leaves the clock running; quitting stops it.
        hub.close_desk(&from);
        assert!(hub.shared.set_ntp_server(&first.addr));
        hub.shutdown_all();
        assert!(!hub.shared.set_ntp_server(&second.addr));
    }

    #[test]
    fn set_workspace_only_from_main() {
        let hub = smoke_hub();
        let (label, _file) = desk(&hub);
        let patch = json!({"live_span_s": 120});
        let before = hub.shared.config.view().expect("view").revision;
        let err = run(&hub.live, &label, set_workspace(&hub, patch.clone()))
            .expect_err("only main writes the workspace");
        assert!(err.contains("main window"), "{err}");
        assert_eq!(hub.shared.config.view().expect("view").revision, before);

        let view = run(&hub.live, "main", set_workspace(&hub, patch)).expect("main writes");
        assert_eq!(view.revision, before + 1);
        let got = run(
            &hub.live,
            "main",
            ConfigCommand::Get {
                include: vec![ViewPart::Workspace],
            },
        )
        .expect("get");
        assert_eq!(got.workspace.expect("workspace")["live_span_s"], json!(120));

        // Other sections may be set from any window.
        let view = run(
            &hub.live,
            &label,
            set("stations", json!({"picker_mode": "list"})),
        )
        .expect("set stations");
        assert_eq!(
            serde_json::to_value(&view.stations).expect("json")["picker_mode"],
            json!("list")
        );
        hub.shutdown_all();
    }

    /// P13 (C2, D12): the history selection is app-wide. A manual window
    /// sets it and every window gets it; removing a source drops its keys
    /// everywhere, and a fetch that still names the source is refused
    /// before it reaches an engine.
    #[test]
    fn removed_source_prunes_selection() {
        let hub = smoke_hub();
        let (label, file) = desk(&hub);
        let (main_page, main_rx) = page_channel();
        let (file_page, file_rx) = page_channel();
        hub.live.subscribe(main_page);
        file.subscribe(file_page);

        // Nothing listens on the source's port: nothing leaves the machine.
        let local = json!({
            "id": "local",
            "name": "Local",
            "protocol": "fdsn",
            "auto_connect": false,
            "endpoint": format!("http://127.0.0.1:{}", closed_port()),
        });
        let view = run(
            &hub.live,
            "main",
            ConfigCommand::SourceUpsert { source: local },
        )
        .expect("upsert");
        assert!(view.history_sources.iter().any(|h| h.id == "local"));

        let chosen = json!(["local|TW.NACB", "earthscope-tw-fdsn|TW.SSLB"]);
        let view = run(
            &hub.live,
            &label,
            set("stations", json!({ "history_selection": chosen })),
        )
        .expect("set stations");
        for rx in [&main_rx, &file_rx] {
            let (config, _) = config_until(rx, view.revision);
            assert_eq!(config["stations"]["history_selection"], chosen);
        }

        let view = run(
            &hub.live,
            "main",
            ConfigCommand::SourceRemove { id: "local".into() },
        )
        .expect("remove");
        assert_eq!(
            view.stations.history_selection,
            ["earthscope-tw-fdsn|TW.SSLB"]
        );
        assert!(view.history_sources.iter().all(|h| h.id != "local"));
        for rx in [&main_rx, &file_rx] {
            let (config, _) = config_until(rx, view.revision);
            assert_eq!(
                config["stations"]["history_selection"],
                json!(["earthscope-tw-fdsn|TW.SSLB"])
            );
        }

        let nacb = Nslc::parse("TW.NACB.*.*").expect("code");
        let err = hub
            .fetch_history(
                &label,
                1_700_000_000.0,
                1_700_000_600.0,
                vec![HistorySourceRequest {
                    source_id: "local".into(),
                    channels: vec![nacb],
                }],
            )
            .expect_err("the source is gone");
        assert!(err.ends_with("local"), "{err}");
        assert!(
            file.retained_notice("history").is_none(),
            "nothing was fetched"
        );
        hub.shutdown_all();
    }

    /// The source status rows of the live shell's last `sources` notice.
    fn source_phases(shell: &Shell) -> Vec<(String, String)> {
        shell
            .retained_notice("sources")
            .as_ref()
            .and_then(|notice| notice["sources"].as_array().cloned())
            .unwrap_or_default()
            .iter()
            .map(|s| {
                let text = |key: &str| s[key].as_str().unwrap_or_default().to_owned();
                (text("id"), text("phase"))
            })
            .collect()
    }

    #[test]
    fn source_commands_from_any_window_reach_the_live_engine() {
        let live = Arc::new(shell_with(None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (from, manual) = desk(&hub);

        // The built-ins are switched off and point at a closed local port:
        // nothing here leaves the machine.
        let (fdsn, station_queries) = fdsn_stub();
        let local = |id: &str, name: &str, enabled: bool, stream: &str| {
            json!({
                "id": id,
                "name": name,
                "protocol": "seedlink",
                "enabled": enabled,
                "auto_connect": enabled,
                "endpoint": format!("127.0.0.1:{}", closed_port()),
                "fdsn": if enabled { fdsn.clone() } else { String::new() },
                "streams": [stream],
            })
        };
        let mut sources = vec![
            local(
                qn_engine::sources::EARTHSCOPE_SOURCE_ID,
                "off",
                false,
                "TW.A..HHZ",
            ),
            local(
                qn_engine::sources::EXPTECH_SOURCE_ID,
                "off",
                false,
                "TW.A..HHZ",
            ),
        ];
        sources.push(local("p1", "P1 local", true, "TW.P1T..HHZ"));
        let view = store_sources(&hub.live, sources);
        for s in &view.sources {
            assert!(
                !s.enabled || s.endpoint.starts_with("127.0.0.1:"),
                "{} reaches {}",
                s.id,
                s.endpoint
            );
        }
        let p1 = vec![Nslc::parse("TW.P1T..HHZ").expect("code")];
        let inspect = || hub.live.engine.inspect().expect("live inspect");

        // Apply, from the manual window, connects the live engine and
        // records the sources as applied.
        let view = run(&hub.live, &from, ConfigCommand::SourcesApply).expect("apply");
        assert!(!view.needs_apply);
        assert_eq!(inspect().source, "P1 local");
        assert_eq!(inspect().subscribed, p1);

        // An edit is saved and waits for Apply; nothing reconnects.
        let view = run(
            &hub.live,
            &from,
            ConfigCommand::SourceUpsert {
                source: local("p2", "P2 local", true, "TW.P2T..HHZ"),
            },
        )
        .expect("upsert");
        assert!(view.needs_apply);
        assert_eq!(inspect().source, "P1 local");

        // Per-source disconnect keeps the settings and a status row.
        let view = run(
            &hub.live,
            &from,
            ConfigCommand::SourceDisconnect { id: "p1".into() },
        )
        .expect("disconnect p1");
        assert!(view.sources.iter().any(|s| s.id == "p1" && s.enabled));
        assert_eq!(inspect().source, "");
        wait_for("p1's disconnected row", || {
            source_phases(&hub.live) == [("p1".to_owned(), "disconnected".to_owned())]
        });

        // Per-source connect: p1 as applied, p2 as saved.
        run(
            &hub.live,
            &from,
            ConfigCommand::SourceConnect { id: "p1".into() },
        )
        .expect("connect p1");
        run(
            &hub.live,
            "main",
            ConfigCommand::SourceConnect { id: "p2".into() },
        )
        .expect("connect p2");
        assert_eq!(inspect().source, "P1 local +1");
        let err = run(
            &hub.live,
            "main",
            ConfigCommand::SourceConnect {
                id: qn_engine::sources::EARTHSCOPE_SOURCE_ID.into(),
            },
        )
        .expect_err("a disabled source");
        assert!(err.contains("disabled"), "{err}");
        let err = run(
            &hub.live,
            "main",
            ConfigCommand::SourceConnect { id: "nope".into() },
        )
        .expect_err("an unknown source");
        assert!(err.contains("no source"), "{err}");

        // Refreshing p1's FDSN metadata queries the stub again.
        wait_for("p1's station query", || {
            station_queries.load(Ordering::SeqCst) >= 1
        });
        let before = station_queries.load(Ordering::SeqCst);
        run(
            &hub.live,
            &from,
            ConfigCommand::SourceRefreshFdsn { id: "p1".into() },
        )
        .expect("refresh");
        wait_for("the refreshed station query", || {
            station_queries.load(Ordering::SeqCst) > before
        });

        // Disconnect all, then connect all again.
        run(&hub.live, &from, ConfigCommand::SourcesDisconnectAll).expect("disconnect all");
        assert_eq!(inspect().phase, LinkPhase::Disconnected);
        assert_eq!(inspect().source, "");
        run(&hub.live, &from, ConfigCommand::SourcesConnectAll).expect("connect all");
        assert_eq!(inspect().source, "P1 local +1");

        // None of it reached the manual engine.
        let untouched = manual.engine.inspect().expect("manual inspect");
        assert_eq!(untouched.source, "");
        assert!(untouched.subscribed.is_empty());
        hub.shutdown_all();
    }

    /// Answers every HTTP request with 204 and keeps each request line, so
    /// the test sees what was asked and nothing leaves the machine.
    fn fdsn_recorder() -> (String, Arc<Mutex<Vec<String>>>) {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind FDSN recorder");
        let url = format!(
            "http://{}",
            listener.local_addr().expect("recorder address")
        );
        let seen = Arc::new(Mutex::new(Vec::new()));
        let log = Arc::clone(&seen);
        thread::spawn(move || {
            for stream in listener.incoming() {
                let Ok(mut stream) = stream else { break };
                let mut buf = [0u8; 4096];
                let n = stream.read(&mut buf).unwrap_or(0);
                let head = String::from_utf8_lossy(&buf[..n]);
                if let Some(line) = head.lines().next() {
                    lock(&log).push(line.to_owned());
                }
                let _ = stream.write_all(
                    b"HTTP/1.1 204 No Content\r\nContent-Length: 0\r\nConnection: close\r\n\r\n",
                );
            }
        });
        (url, seen)
    }

    /// D17: analysing data in a manual window asked that window's engine
    /// for its FDSN endpoints, and a manual engine runs no sources, so a
    /// missing response was never fetched. The endpoints now come from the
    /// configured sources, in priority order, for any window.
    #[test]
    fn analyze_from_manual_window_uses_configured_fdsn() {
        let hub = smoke_hub();
        let (fdsn, seen) = fdsn_recorder();
        // The built-ins are off; the one enabled source is the recorder.
        let off = |id: &str| {
            json!({
                "id": id,
                "name": "off",
                "protocol": "seedlink",
                "enabled": false,
                "auto_connect": false,
                "endpoint": format!("127.0.0.1:{}", closed_port()),
                "fdsn": "",
            })
        };
        let sources = vec![
            off(qn_engine::sources::EARTHSCOPE_SOURCE_ID),
            off(qn_engine::sources::EXPTECH_SOURCE_ID),
            json!({
                "id": "archive",
                "name": "Local archive",
                "protocol": "fdsn",
                "auto_connect": false,
                "endpoint": fdsn,
            }),
        ];
        let view = store_sources(&hub.live, sources);
        assert_eq!(
            qn_engine::sources::fdsn_endpoints_in_priority(&view.sources),
            std::slice::from_ref(&fdsn),
            "only the recorder may be asked"
        );

        // A manual window shows a file of a station nobody has a response for.
        let (label, file) = desk(&hub);
        let dir = std::env::temp_dir().join(format!(
            "qn-analyze-manual-{}-{}",
            std::process::id(),
            qn_core::time::now().to_bits()
        ));
        std::fs::create_dir_all(&dir).expect("temp dir");
        let path = dir.join("qzz9.ascii");
        let samples: Vec<String> = (0..400)
            .map(|i| format!("{:.1}", (f64::from(i) * 0.3).sin() * 100.0))
            .collect();
        std::fs::write(
            &path,
            format!(
                "TIMESERIES XQ_QZZ9_00_HHZ_D, 400 samples, 20 sps, 2026-12-13T08:00:00.000000, SLIST, FLOAT, COUNTS\n{}\n",
                samples.join("\n")
            ),
        )
        .expect("write the file");
        file.load_mseed(vec![path], false).expect("import the file");
        wait_for("the file to load", || {
            file.retained_notice("mseed_loaded").is_some()
        });

        let report = hub
            .shell_for(&label)
            .expect("manual shell")
            .analyze_channel(
                "XQ.QZZ9.00.HHZ".into(),
                None,
                None,
                qn_engine::CalibrationMode::Auto,
            )
            .expect("analysis");
        assert!(!report.calibrated, "no response anywhere");
        let asked: Vec<String> = lock(&seen).clone();
        assert!(
            asked.iter().any(|line| line.contains("/fdsnws/station/")
                && line.contains("level=response")
                && line.contains("QZZ9")),
            "the configured FDSN was asked for the response: {asked:?}"
        );
        hub.shutdown_all();
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// D21: a manual engine does not fetch the catalogue, so its window
    /// showed "loading" until a refresh fetched a second copy. The live
    /// shell's `catalog` notices now reach every manual window, at once when
    /// it opens and after each change, and a refresh from a manual window
    /// reaches the live engine, which owns the catalogue.
    #[test]
    fn live_catalog_reaches_file_windows() {
        let hub = smoke_hub();
        spawn_forwarder(&hub.live);
        let state = |shell: &Shell| {
            shell
                .retained_notice("catalog")
                .as_ref()
                .map(|notice| notice["catalog"]["state"].clone())
        };
        // The smoke catalogue points at a closed local port: it fails.
        wait_for("the live catalogue", || {
            state(&hub.live) == Some(json!("failed"))
        });

        let (label, file) = desk(&hub);
        assert_eq!(
            file.retained_notice("catalog"),
            hub.live.retained_notice("catalog"),
            "a new manual window starts with the live catalogue"
        );

        let (page, rx) = page_channel();
        file.subscribe(page);
        hub.live
            .event_command(EventCommand::RefreshCatalog)
            .expect("refresh");
        // The subscribe replay first (the retained "failed"), then the refresh.
        let refreshed = [json!("loading"), json!("failed")];
        let mut states = Vec::new();
        let deadline = Instant::now() + Duration::from_secs(10);
        while Instant::now() < deadline && !states.ends_with(&refreshed) {
            if let Ok(notice) = rx.recv_timeout(Duration::from_millis(50))
                && notice["type"] == "catalog"
            {
                states.push(notice["catalog"]["state"].clone());
            }
        }
        assert!(
            states.ends_with(&refreshed),
            "the manual page follows the live catalogue: {states:?}"
        );

        // A refresh from the manual window goes to the live engine; other
        // event commands stay in the window's own engine.
        let refresh = hub
            .event_shell_for(&label, &EventCommand::RefreshCatalog)
            .expect("route");
        assert!(Arc::ptr_eq(&refresh, &hub.live));
        let own = hub
            .event_shell_for(&label, &EventCommand::NewEvent)
            .expect("route");
        assert!(Arc::ptr_eq(&own, &file));

        hub.close_desk(&label);
        assert!(
            lock(&hub.live.mirrors).is_empty(),
            "a closed window is let go"
        );
        hub.shutdown_all();
    }

    /// Every engine lists the same events folder, so a listing from any of
    /// them goes to every shell: a save in a manual window updates the main
    /// window's list (docs/STATE.md 3.2), retained for a page that opens it
    /// later.
    #[test]
    fn a_save_in_a_manual_window_updates_every_saved_events_list() {
        let dir = std::env::temp_dir().join(format!(
            "qn-hub-saved-{}-{}",
            std::process::id(),
            qn_core::time::now().to_bits()
        ));
        std::fs::create_dir_all(&dir).expect("temp dir");
        let live = Arc::new(Shell::start(
            Mode::Smoke,
            smoke_shared(),
            None,
            Some(dir.clone()),
        ));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, Some(dir.clone()));
        let (_, file) = desk(&hub);
        let (_, beside) = desk(&hub);
        let (main_page, main_rx) = page_channel();
        hub.live.subscribe(main_page);
        let listed = |shell: &Shell| {
            shell
                .retained_notice("saved_events")
                .as_ref()
                .and_then(|n| n["items"].as_array().map(Vec::len))
        };
        let all_list = |n: usize| {
            [&hub.live, &file, &beside]
                .iter()
                .all(|shell| listed(shell) == Some(n))
        };
        wait_for("the startup listings", || all_list(0));

        file.event_command(EventCommand::SaveEvent)
            .expect("save in the manual window");
        let deadline = Instant::now() + Duration::from_secs(10);
        let mut got = None;
        while got.is_none() && Instant::now() < deadline {
            if let Ok(notice) = main_rx.recv_timeout(Duration::from_millis(50))
                && notice["type"] == "saved_events"
                && notice["items"]
                    .as_array()
                    .is_some_and(|items| items.len() == 1)
            {
                got = Some(notice);
            }
        }
        let notice = got.expect("the main page gets the new listing");
        assert_eq!(notice["dir"], json!(dir.display().to_string()));
        // Each shell retains the listing on its own thread: the main page's
        // copy can arrive first.
        wait_for("every shell to retain the new listing", || all_list(1));
        hub.shutdown_all();
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// The live engine's `sources` and `status` reach every manual window,
    /// one open before they change and one opened after, at once: its
    /// Settings → 資料來源 shows the live connection (docs/STATE.md 3.2).
    #[test]
    fn live_source_status_reaches_file_windows() {
        let live = Arc::new(shell_with(None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let (early_label, early) = desk(&hub);
        let (page, rx) = page_channel();
        early.subscribe(page);

        counted_source(&hub);
        let has_p1 = |shell: &Shell| source_phases(shell).iter().any(|(id, _)| id == "p1");
        wait_for("the live sources", || has_p1(&hub.live));
        // Two empty status slots compare equal: wait for the live status
        // first, so the mirror check below cannot pass before it exists.
        wait_for("the live status", || {
            hub.live
                .retained_notice("status")
                .as_ref()
                .is_some_and(|status| status["source"] == json!("P1 local"))
        });
        let same = |kind: &str| early.retained_notice(kind) == hub.live.retained_notice(kind);
        wait_for("the early window to mirror sources and status", || {
            same("sources") && same("status")
        });
        assert!(has_p1(&early));
        let status = early.retained_notice("status").expect("status");
        assert_eq!(status["source"], json!("P1 local"), "{status}");
        // Its page got them too.
        let mut kinds = Vec::new();
        while let Ok(notice) = rx.recv_timeout(Duration::from_millis(200)) {
            kinds.push(notice["type"].as_str().unwrap_or_default().to_owned());
        }
        assert!(kinds.iter().any(|k| k == "sources"), "{kinds:?}");
        assert!(kinds.iter().any(|k| k == "status"), "{kinds:?}");

        // A desk opened later starts with them.
        hub.close_desk(&early_label);
        let (_late_label, late) = desk(&hub);
        assert!(has_p1(&late), "a new desk starts with the sources");
        assert!(late.retained_notice("status").is_some());

        // A change reaches both.
        hub.live
            .send(EngineCommand::Disconnect)
            .expect("disconnect");
        wait_for("every window to drop the source", || {
            [&hub.live, &late].iter().all(|s| !has_p1(s))
        });
        hub.shutdown_all();
    }

    /// A file of `samples` zeros for `code` (`NET_STA_LOC_CHA`) at 20 Hz, as
    /// ObsPy ASCII, in a new temporary directory, which is returned too.
    fn ascii_file(tag: &str, code: &str) -> (std::path::PathBuf, std::path::PathBuf) {
        let dir = std::env::temp_dir().join(format!(
            "qn-hub-{tag}-{}-{}",
            std::process::id(),
            qn_core::time::now().to_bits()
        ));
        std::fs::create_dir_all(&dir).expect("temp dir");
        let path = dir.join(format!("{tag}.ascii"));
        let samples = vec!["0.0"; 200].join("\n");
        std::fs::write(
            &path,
            format!(
                "TIMESERIES {code}_D, 200 samples, 20 sps, 2026-12-13T08:00:00.000000, SLIST, FLOAT, COUNTS\n{samples}\n"
            ),
        )
        .expect("write the file");
        (dir, path)
    }

    /// The `lat` of station `id` in `shell`'s last stations notice.
    fn notice_lat(shell: &Shell, id: &str) -> Option<Value> {
        let notice = shell.retained_notice("stations")?;
        notice["stations"]
            .as_array()?
            .iter()
            .find(|st| st["id"]["sta"] == id)
            .map(|st| st["lat"].clone())
    }

    /// D19: the global catalogue's readiness reached the live engine only.
    /// It now goes to every shell, and a manual window's stations fill in.
    /// The only test of this binary that installs a global catalogue.
    #[test]
    fn global_catalog_ready_reaches_every_shell() {
        let hub = smoke_hub();
        let (_label, file) = desk(&hub);
        let (dir, path) = ascii_file("qzg1", "XQ_QZG1_00_HHZ");
        file.load_mseed(vec![path], false).expect("import the file");
        wait_for("the loaded station", || {
            notice_lat(&file, "QZG1") == Some(Value::Null)
        });

        qn_net::set_global_catalog(Arc::new(qn_net::GlobalStationCatalog::parse_tsv(
            "XQ\tQZG1\t23.75\t120.25\t40\tGlobal Ridge\t1\t\n",
        )));
        hub.global_catalog_ready();
        wait_for("the global coordinates", || {
            notice_lat(&file, "QZG1") == Some(json!(23.75))
        });
        hub.shutdown_all();
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// The `responses` notices a page gets, until the one at `revision`,
    /// whose summary is returned; then the `stations` notice the engine
    /// sends when `RefreshResponses` reached it.
    fn responses_until(rx: &mpsc::Receiver<Value>, revision: u64) -> Value {
        let summary = loop {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .unwrap_or_else(|_| panic!("no responses notice at revision {revision}"));
            if notice["type"] != json!("responses") {
                continue;
            }
            let got = notice["revision"].as_u64().expect("revision");
            if got == revision {
                break notice["summary"].clone();
            }
            assert!(got < revision, "revision {got} came before {revision}");
        };
        loop {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .expect("the engine refreshed its stations");
            if notice["type"] == json!("stations") {
                return summary;
            }
        }
    }

    fn retained_responses(shell: &Shell) -> Option<(u64, u64)> {
        shell.retained_notice("responses").as_ref().map(|notice| {
            (
                notice["revision"].as_u64().expect("revision"),
                notice["summary"]["epoch_count"].as_u64().expect("count"),
            )
        })
    }

    /// D18: an import, a download, a delete or a clear, from any window or
    /// engine, reaches every window as a `responses` notice (retained, for
    /// a page that subscribes later and a window opened later) and every
    /// engine as `RefreshResponses`. Before P15 only the analysis window
    /// that imported saw the new summary, and a download reached no one.
    #[test]
    fn responses_notice_reaches_every_window() {
        // The live engine's events reach its page too, as in the app.
        let live = Arc::new(Shell::start(Mode::Smoke, smoke_shared(), None, None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let responses = hub.shared.responses.clone();
        assert_eq!(retained_responses(&hub.live), Some((0, 0)));
        let (label, file) = desk(&hub);
        assert_eq!(retained_responses(&file), Some((0, 0)));
        let (main_page, main_rx) = page_channel();
        let (file_page, file_rx) = page_channel();
        hub.live.subscribe(main_page);
        file.subscribe(file_page);

        let dir = std::env::temp_dir().join(format!(
            "qn-hub-responses-{}-{:?}",
            std::process::id(),
            thread::current().id()
        ));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("temp dir");
        let xml = |sta: &str| {
            format!(
                r#"<FDSNStationXML xmlns="http://www.fdsn.org/xml/station/1">
  <Network code="XQ"><Station code="{sta}">
    <Channel code="HHZ" locationCode="00" startDate="2020-01-01T00:00:00Z">
      <Response><InstrumentSensitivity><Value>4.2E8</Value><Frequency>1.0</Frequency>
        <InputUnits><Name>M/S</Name></InputUnits></InstrumentSensitivity></Response>
    </Channel>
  </Station></Network>
</FDSNStationXML>"#
            )
        };

        // An import, as the commands make it.
        let file_path = dir.join("qnaa.xml");
        std::fs::write(&file_path, xml("QNAA")).expect("write");
        responses.import_paths(&[file_path]).expect("import");
        let revision = responses.revision().expect("revision");
        for rx in [&main_rx, &file_rx] {
            let summary = responses_until(rx, revision);
            assert_eq!(summary["epoch_count"], json!(1));
            assert_eq!(summary["last_import"]["added"], json!(1));
        }

        // A download, as an engine caches one.
        let downloaded =
            qn_engine::parse_stationxml_responses(&xml("QNBB"), "FDSN (test)").expect("parse");
        responses
            .insert_epochs(downloaded, qn_engine::ResponseOrigin::Fdsn)
            .expect("cache");
        let revision = responses.revision().expect("revision");
        for rx in [&main_rx, &file_rx] {
            assert_eq!(responses_until(rx, revision)["epoch_count"], json!(2));
        }

        // A delete, then a clear.
        let rows = responses.query("QNAA", 10).expect("query");
        responses
            .delete_epoch("XQ", "QNAA", "00", "HHZ", rows[0].start_ms)
            .expect("delete");
        let revision = responses.revision().expect("revision");
        for rx in [&main_rx, &file_rx] {
            assert_eq!(responses_until(rx, revision)["epoch_count"], json!(1));
        }
        responses.clear().expect("clear");
        let revision = responses.revision().expect("revision");
        for rx in [&main_rx, &file_rx] {
            let summary = responses_until(rx, revision);
            assert_eq!(summary["epoch_count"], json!(0));
            assert_eq!(summary["last_import"], Value::Null);
        }

        // Retained in every shell and in a window opened later; an older
        // summary published late never replaces it.
        assert_eq!(retained_responses(&hub.live), Some((revision, 0)));
        assert_eq!(retained_responses(&file), Some((revision, 0)));
        hub.close_desk(&label);
        let (_, later) = desk(&hub);
        assert_eq!(retained_responses(&later), Some((revision, 0)));
        let stale =
            crate::notice::responses_notice(&qn_engine::ResponseInventorySummary::default(), 1);
        publish_notice(&later, stale);
        assert_eq!(retained_responses(&later), Some((revision, 0)));

        let _ = std::fs::remove_dir_all(&dir);
        hub.shutdown_all();
    }

    /// The `responses` notices a page gets until the one at `revision`:
    /// their revisions (never going back) and the last summary; then the
    /// `stations` notice of the engine's refresh, as [`responses_until`].
    fn revisions_until(rx: &mpsc::Receiver<Value>, revision: u64) -> (Vec<u64>, Value) {
        let mut seen = Vec::new();
        let summary = loop {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .unwrap_or_else(|_| panic!("no responses notice at revision {revision}"));
            if notice["type"] != json!("responses") {
                continue;
            }
            let got = notice["revision"].as_u64().expect("revision");
            if let Some(last) = seen.last() {
                assert!(got >= *last, "revision {got} after {last}");
            }
            seen.push(got);
            if got == revision {
                break notice["summary"].clone();
            }
            assert!(got < revision, "revision {got} came before {revision}");
        };
        loop {
            let notice = rx
                .recv_timeout(Duration::from_secs(5))
                .expect("the engine refreshed its stations");
            if notice["type"] == json!("stations") {
                return (seen, summary);
            }
        }
    }

    /// A temporary import, delete, clear or save, from any window, reaches
    /// every window as a `responses` notice and every engine as
    /// `RefreshResponses`, exactly like a saved-store change; the notice's
    /// revision (the sum of both stores') never goes back across writes to
    /// the two stores, so no window drops a newer summary as stale. The
    /// saved store is never written by a temporary change.
    #[test]
    fn temporary_responses_reach_every_window_with_growing_revisions() {
        let live = Arc::new(Shell::start(Mode::Smoke, smoke_shared(), None, None));
        spawn_forwarder(&live);
        let hub = ShellHub::new(live, None, None);
        let shared = Arc::clone(&hub.shared);
        let (label, file) = desk(&hub);
        let (main_page, main_rx) = page_channel();
        let (file_page, file_rx) = page_channel();
        hub.live.subscribe(main_page);
        file.subscribe(file_page);

        let dir = std::env::temp_dir().join(format!(
            "qn-hub-temp-responses-{}-{:?}",
            std::process::id(),
            thread::current().id()
        ));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("temp dir");
        let write = |sta: &str| {
            let path = dir.join(format!("{sta}.xml"));
            std::fs::write(
                &path,
                format!(
                    r#"<FDSNStationXML xmlns="http://www.fdsn.org/xml/station/1">
  <Network code="XQ"><Station code="{sta}">
    <Channel code="HHZ" locationCode="00" startDate="2020-01-01T00:00:00Z">
      <Response><InstrumentSensitivity><Value>4.2E8</Value><Frequency>1.0</Frequency>
        <InputUnits><Name>M/S</Name></InputUnits></InstrumentSensitivity></Response>
    </Channel>
  </Station></Network>
</FDSNStationXML>"#
                ),
            )
            .expect("write");
            path
        };
        let revision = || shared.responses_summary_with_revision().1;
        let mut seen: Vec<u64> = Vec::new();
        let mut expect = |want: u64, check: &dyn Fn(&Value)| {
            for (n, rx) in [&main_rx, &file_rx].into_iter().enumerate() {
                let (revisions, summary) = revisions_until(rx, want);
                check(&summary);
                if n == 0 {
                    seen.extend(revisions);
                }
            }
        };

        // A temporary import, as the dialog's "Use for now" makes it.
        shared
            .temporary_responses
            .import_paths(&[write("QNTA")])
            .expect("temporary import");
        let saved_revision = shared.responses.revision().expect("revision");
        expect(revision(), &|summary| {
            assert_eq!(summary["epoch_count"], json!(0));
            assert_eq!(summary["temporary_epoch_count"], json!(1));
            assert_eq!(summary["temporary_last_import"]["added"], json!(1));
            assert_eq!(summary["last_import"], Value::Null);
        });
        assert_eq!(
            shared.responses.revision().expect("revision"),
            saved_revision,
            "the saved store was not written"
        );

        // A saved import in between: the sum keeps growing.
        shared
            .responses
            .import_paths(&[write("QNSV")])
            .expect("saved import");
        expect(revision(), &|summary| {
            assert_eq!(summary["epoch_count"], json!(1));
            assert_eq!(summary["temporary_epoch_count"], json!(1));
        });

        // Save the temporary epoch: one write to each store.
        let row = &shared.temporary_responses.query("QNTA", 10).expect("query")[0];
        assert!(row.temporary);
        shared
            .temporary_responses
            .promote_epoch_into(&shared.responses, "XQ", "QNTA", "00", "HHZ", row.start_ms)
            .expect("save");
        expect(revision(), &|summary| {
            assert_eq!(summary["epoch_count"], json!(2));
            assert_eq!(summary["temporary_epoch_count"], json!(0));
        });

        // Another temporary import, a delete, then an import and a clear.
        shared
            .temporary_responses
            .import_paths(&[write("QNTB")])
            .expect("temporary import");
        expect(revision(), &|summary| {
            assert_eq!(summary["temporary_epoch_count"], json!(1));
        });
        let row = &shared.temporary_responses.query("QNTB", 10).expect("query")[0];
        shared
            .temporary_responses
            .delete_epoch("XQ", "QNTB", "00", "HHZ", row.start_ms)
            .expect("delete");
        expect(revision(), &|summary| {
            assert_eq!(summary["temporary_epoch_count"], json!(0));
        });
        shared
            .temporary_responses
            .import_paths(&[write("QNTC")])
            .expect("temporary import");
        shared.temporary_responses.clear().expect("clear");
        let last = revision();
        expect(last, &|summary| {
            assert_eq!(summary["epoch_count"], json!(2));
            assert_eq!(summary["temporary_epoch_count"], json!(0));
            assert_eq!(summary["temporary_last_import"], Value::Null);
        });
        assert!(seen.windows(2).all(|pair| pair[0] <= pair[1]), "{seen:?}");

        // Retained everywhere at the sum; a summary read from the saved
        // store alone is older and never replaces it.
        assert_eq!(retained_responses(&hub.live), Some((last, 2)));
        assert_eq!(retained_responses(&file), Some((last, 2)));
        hub.close_desk(&label);
        let (_, later) = desk(&hub);
        assert_eq!(retained_responses(&later), Some((last, 2)));
        let (alone, alone_revision) = shared.responses.summary_with_revision();
        assert!(alone_revision < last);
        publish_notice(
            &later,
            crate::notice::responses_notice(&alone, alone_revision),
        );
        assert_eq!(retained_responses(&later), Some((last, 2)));

        let _ = std::fs::remove_dir_all(&dir);
        hub.shutdown_all();
    }
}
