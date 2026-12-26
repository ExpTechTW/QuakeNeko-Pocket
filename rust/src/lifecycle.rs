//! What a phone does to the app and a desktop does not: the screen goes away
//! and the process may stop.
//!
//! iOS suspends the process seconds after the app leaves the screen, and
//! Android freezes it sooner or later. While it is stopped nothing runs:
//! the servers drop the SeedLink connections, and the NTP and keepalive
//! timers do not advance. The engine needs no help with most of that:
//!
//! - `NetClock::now` is the system clock plus an offset, so it is right again
//!   at once. Only the offset ages, and the next sync may be ten minutes off.
//! - A dead socket fails its next read; the worker reconnects after a second
//!   and asks for the packets after the last one it has (`DATA seq`), so a
//!   short absence leaves no gap.
//! - A socket the peer dropped without a word shows as silence: the worker
//!   sends a keepalive after 30 s and gives up after 120 s.
//!
//! Two things it does not do:
//!
//! - After a long absence `DATA seq` asks for hours of packets, over a
//!   mobile network, and the live trace runs behind until they are in. Such
//!   sources start again from now ([`LONG_STOP_S`]). What they missed stays a
//!   gap in the live trace, but for the monitor's own channels, whose last
//!   window (five minutes) it asks the archive for.
//! - A source whose first discovery failed (`error`, no network at launch)
//!   is never tried again, and one that failed often waits up to a minute.
//!   Both are started again when the app comes back ([`GRACE`]).
//!
//! While the app is out of sight frames stay here. Dart would only queue
//! them, and they patch the one before ([`crate::notice::publish_frame`]), so
//! none may be dropped on the way.
//!
//! The monitor stops too ([`MonitorRun`]), unless Dart says that the system
//! lets the process run: on Android a foreground service with a notification
//! can promise that. Without it Android lets the process run on for seconds or
//! for minutes, and iOS does not; a monitor that alerts for as long as that
//! lasts is one a user would rely on, and it goes quiet without a word.
//!
//! A monitor that goes on needs somebody to look after its sources, which only
//! the return did until then: [`ShellHub::watch`], with the engine's own
//! beat. It also needs a page. Alerts go through Dart, so a monitor whose
//! isolate is gone (the user swiped the app away while the process lives on)
//! would tell nobody: it stops until a new page takes the engine over.

use std::sync::Arc;
use std::sync::atomic::Ordering;
use std::thread;
use std::time::Duration;

use qn_core::Nslc;
use qn_engine::EngineCommand;
use qn_engine::config::nslc_from_text;
use serde_json::Value;

use crate::hub::ShellHub;
use crate::shell::Shell;
use crate::{lock, logging};

/// A stop longer than this restarts the sources from now instead of asking
/// for every packet missed. Longer than any live window the wave pane opens
/// with, so what a short stop left out is worth having; what a longer one
/// did, only a view that looks back at it needs.
const LONG_STOP_S: f64 = 600.0;

/// How long the sources get to reconnect by themselves. The first try comes
/// within 1.35 s of the failed read, and a handshake takes a few seconds.
const GRACE: Duration = Duration::from_secs(10);

/// How often, in seconds, a monitor that runs out of sight has the sources
/// that gave up started again. Two or three of its cycles: a source that is
/// back is missed for that long, and one that stays away costs a connection.
const LOOK_S: f64 = 60.0;

/// Whether the live monitor is to run, and whether it stands still because
/// the app is out of sight. Neither is stored: the setting is `autostart`.
#[derive(Debug, Default)]
pub(crate) struct MonitorRun {
    /// What the setting asked for at the start and the user since.
    pub(crate) wanted: bool,
    pub(crate) paused: bool,
    /// The app is out of sight and the monitor goes on: when to look at the
    /// sources next, by the engine's clock.
    pub(crate) look_at: Option<f64>,
}

/// Which running sources to start again. A `disconnected` source is one the
/// user stopped, or whose every channel is turned off: it is in none of them.
#[derive(Clone, Copy, Debug, PartialEq)]
enum Restart {
    /// After a long stop, every SeedLink source, connected or not: the
    /// connection it has or is about to make asks for everything it missed.
    Seedlink,
    /// Those that gave up or are still waiting to try again; a `connecting`
    /// one is busy.
    Down,
    /// Only those that gave up. The engine tries the others again within a
    /// minute by itself, and nobody is waiting in front of the screen.
    GaveUp,
}

/// Notes when the engine reported its statistics, which it does every
/// second, so a longer pause is time the process stood still. The engine's
/// clock dates them: a monotonic one stops with the device.
#[derive(Debug, Default)]
pub(crate) struct Beat {
    last: Option<f64>,
    longest: f64,
}

impl Beat {
    pub(crate) fn saw(&mut self, now: f64) {
        if let Some(last) = self.last {
            self.longest = self.longest.max(now - last);
        }
        self.last = Some(now);
    }

    /// Forgets the pauses so far.
    fn reset(&mut self) {
        self.longest = 0.0;
    }

    /// The longest pause since [`Self::reset`], in seconds, the one that ends
    /// at `now` included.
    fn longest_until(&self, now: f64) -> f64 {
        self.last
            .map_or(self.longest, |last| self.longest.max(now - last))
    }
}

/// The ids of the running sources to start again, from the live shell's
/// `sources` notice.
fn sources_to_restart(notice: Option<&Value>, which: Restart) -> Vec<String> {
    let Some(sources) = notice.and_then(|notice| notice["sources"].as_array()) else {
        return Vec::new();
    };
    sources
        .iter()
        .filter(|source| {
            let phase = source["phase"].as_str().unwrap_or_default();
            match which {
                Restart::Seedlink => source["protocol"] == "seedlink" && phase != "disconnected",
                Restart::Down => matches!(phase, "error" | "reconnecting"),
                Restart::GaveUp => phase == "error",
            }
        })
        .filter_map(|source| source["id"].as_str().map(str::to_owned))
        .collect()
}

impl Shell {
    /// Starts or stops the monitor for the user, or notes the wish for the
    /// return while the app is out of sight.
    pub(crate) fn run_monitor(&self, wanted: bool) -> Result<(), String> {
        let mut run = lock(&self.monitor);
        if !run.paused {
            self.send(monitor_order(wanted))?;
        }
        run.wanted = wanted;
        Ok(())
    }

    /// Stops a running monitor (`paused`), or starts it again. One the user
    /// stopped stays stopped.
    fn pause_monitor(&self, run: &mut MonitorRun, paused: bool) {
        if run.paused == paused {
            return;
        }
        run.paused = paused;
        if run.wanted
            && let Err(err) = self.send(monitor_order(!paused))
        {
            log::warn!("cannot pause or resume the monitor: {err}");
        }
    }
}

fn monitor_order(run: bool) -> EngineCommand {
    if run {
        EngineCommand::MonitorStart
    } else {
        EngineCommand::MonitorStop
    }
}

impl ShellHub {
    /// The app went out of sight. `keep_monitor`: something keeps the process
    /// running, so the monitor goes on if it runs. Called again when that
    /// changes before the return.
    pub(crate) fn suspend(&self, keep_monitor: bool) {
        let first = !lock(&self.live.frames).held;
        for shell in self.shells() {
            shell.hold_frames();
        }
        {
            let mut run = lock(&self.live.monitor);
            log::info!(
                "out of sight; the monitor {}",
                match (run.wanted, keep_monitor) {
                    (false, _) => "is off",
                    (true, true) => "goes on",
                    (true, false) => "stops",
                }
            );
            self.live.pause_monitor(&mut run, !keep_monitor);
            run.look_at = keep_monitor.then(|| self.shared.clock().now() + LOOK_S);
        }
        if first {
            lock(&self.live.beat).reset();
        }
        // The system may end the process without another word.
        logging::flush();
    }

    /// Looks after a monitor that runs while the app is out of sight. The
    /// live engine's report calls it, every second, on the thread that hands
    /// its notices on.
    pub(crate) fn watch(&self, now: f64) {
        let long_stop = {
            // Held throughout: a return in between must find it all done, or
            // undo it.
            let mut run = lock(&self.live.monitor);
            let Some(look_at) = run.look_at.filter(|_| run.wanted && !run.paused) else {
                return;
            };
            if lock(&self.live.page).is_none() {
                log::warn!("the page is gone; the monitor stops until there is one");
                self.live.pause_monitor(&mut run, true);
                return;
            }
            // The device may stop the process all the same. What a source
            // would ask for afterwards is as much as after a long absence.
            let mut beat = lock(&self.live.beat);
            let long_stop = beat.longest_until(now) >= LONG_STOP_S;
            if long_stop {
                beat.reset();
            } else if now < look_at {
                return;
            }
            run.look_at = Some(now + LOOK_S);
            long_stop
        };
        self.restart_sources(if long_stop {
            Restart::Seedlink
        } else {
            Restart::GaveUp
        });
    }

    /// The app is back. Does not wait for a source.
    pub(crate) fn resume(self: &Arc<Self>) {
        self.resume_after(GRACE);
    }

    fn resume_after(self: &Arc<Self>, grace: Duration) {
        let now = self.shared.clock().now();
        for shell in self.shells() {
            shell.release_frames(now);
        }
        let stopped = lock(&self.live.beat).longest_until(now);
        self.sync_clock();
        let long_stop = stopped >= LONG_STOP_S;
        log::info!("back on screen; the engine stood still for {stopped:.0} s at most");
        if long_stop {
            self.restart_sources(Restart::Seedlink);
        }
        // After the sources, so its first cycle knows that they changed.
        {
            let mut run = lock(&self.live.monitor);
            run.look_at = None;
            self.live.pause_monitor(&mut run, false);
        }
        let hub = Arc::downgrade(self);
        let spawned = thread::Builder::new()
            .name("qn-resume".into())
            .spawn(move || {
                thread::sleep(grace);
                // Gone, or out of sight again: the next return looks anew.
                if let Some(hub) = hub.upgrade()
                    && !hub.live.stop.load(Ordering::Relaxed)
                    && !lock(&hub.live.frames).held
                {
                    hub.restart_sources(Restart::Down);
                }
            });
        if let Err(err) = spawned {
            log::warn!("cannot watch the sources after a return: {err}");
        }
    }

    /// Syncs the clock now. Naming the configured server again is the one way
    /// the clock has to start a sync early; it keeps its offset until that
    /// sync succeeds.
    fn sync_clock(&self) {
        let server = match self.shared.config.view() {
            Ok(view) => view.time.ntp_server,
            Err(err) => {
                log::warn!("settings: cannot read the NTP server ({err})");
                return;
            }
        };
        let server = server.unwrap_or_else(|| qn_net::EXPTECH_NTP.to_owned());
        self.shared.set_ntp_server(&server);
    }

    /// Disconnects the sources [`sources_to_restart`] names, then connects
    /// them again with the settings they were applied with. All go before the
    /// first comes back: sources on one server share a connection, which only
    /// ends with the last of them. Neither command changes the store.
    ///
    /// A source that was switched off or removed in the settings runs on until
    /// the user applies the change. It could not be connected again, so it is
    /// left alone.
    ///
    /// Channels pinned beyond a source's own list are asked for again: only
    /// the engine's start routes them by itself. All are pinned already, so
    /// this writes nothing either.
    fn restart_sources(&self, which: Restart) {
        let notice = self.live.retained_notice("sources");
        let mut ids = sources_to_restart(notice.as_deref(), which);
        if ids.is_empty() {
            return;
        }
        match self.shared.config.view() {
            Ok(view) => {
                ids.retain(|id| view.sources.iter().any(|s| s.enabled && s.id == *id));
            }
            Err(err) => {
                log::warn!("settings: cannot read the sources ({err})");
                return;
            }
        }
        log::info!("starting these sources again: {ids:?}");
        let stop = ids
            .iter()
            .map(|id| EngineCommand::DisconnectSource { id: id.clone() });
        let start = ids
            .iter()
            .map(|id| EngineCommand::ConnectSource { id: id.clone() });
        let pins: Vec<Nslc> = match self.shared.config.subscriptions() {
            Ok(section) => section
                .pinned
                .iter()
                .filter_map(|text| nslc_from_text(text))
                .collect(),
            Err(err) => {
                log::warn!("settings: cannot read the pinned channels ({err})");
                Vec::new()
            }
        };
        let pins = (!pins.is_empty()).then_some(EngineCommand::Subscribe(pins));
        for command in stop.chain(start).chain(pins) {
            if let Err(err) = self.live.send(command) {
                log::warn!("cannot start the sources again: {err}");
                return;
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    use std::io::{BufRead, BufReader, Write};
    use std::net::TcpListener;
    use std::sync::mpsc;
    use std::time::Instant;

    use serde_json::json;

    use crate::api::hub::EngineMessage;
    use crate::notice::tests::{
        empty_frame_at, frames_of, message_channel, shell_with, spectro_frame_at,
    };
    use crate::intents::MonitorCommand;
    use crate::notice::{publish_frame, spawn_forwarder};

    #[test]
    fn a_beat_measures_the_longest_pause() {
        let mut beat = Beat::default();
        assert_eq!(beat.longest_until(50.0), 0.0, "no report yet");
        beat.saw(10.0);
        beat.saw(11.0);
        // Not reported yet: the return comes before the next report does.
        assert_eq!(beat.longest_until(100.0), 89.0);
        // Reported first.
        beat.saw(100.0);
        beat.saw(101.0);
        assert_eq!(beat.longest_until(101.5), 89.0);
        beat.reset();
        assert_eq!(beat.longest_until(102.0), 1.0);
    }

    #[test]
    fn only_sources_that_need_it_start_again() {
        let source = |id: &str, protocol: &str, phase: &str| json!({"id": id, "protocol": protocol, "phase": phase});
        let notice = json!({"type": "sources", "sources": [
            source("on", "seedlink", "connected"),
            source("busy", "seedlink", "connecting"),
            source("waiting", "seedlink", "reconnecting"),
            source("failed", "seedlink", "error"),
            source("off", "seedlink", "disconnected"),
            source("polled", "winston", "connected"),
            source("polled-failed", "winston", "error"),
        ]});
        assert_eq!(
            sources_to_restart(Some(&notice), Restart::Down),
            ["waiting", "failed", "polled-failed"]
        );
        assert_eq!(
            sources_to_restart(Some(&notice), Restart::Seedlink),
            ["on", "busy", "waiting", "failed"]
        );
        assert_eq!(
            sources_to_restart(Some(&notice), Restart::GaveUp),
            ["failed", "polled-failed"]
        );
        assert!(sources_to_restart(None, Restart::Seedlink).is_empty());
    }

    /// A SeedLink server that accepts every command and sends no packet. It
    /// reports the number of each session that got as far as `END`.
    fn silent_server() -> (String, mpsc::Receiver<usize>) {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind SeedLink stub");
        let endpoint = listener.local_addr().expect("address").to_string();
        let (tx, rx) = mpsc::channel();
        thread::spawn(move || {
            for (n, stream) in listener.incoming().flatten().enumerate() {
                let tx = tx.clone();
                thread::spawn(move || {
                    let mut out = stream.try_clone().expect("clone");
                    for line in BufReader::new(stream).lines() {
                        let Ok(line) = line else { return };
                        let sent = match line.trim() {
                            "HELLO" => out.write_all(b"SeedLink v3.1 (stub)\r\nStub\r\n"),
                            "END" => {
                                let _ = tx.send(n);
                                Ok(())
                            }
                            "BYE" => return,
                            _ => out.write_all(b"OK\r\n"),
                        };
                        if sent.is_err() {
                            return;
                        }
                    }
                });
            }
        });
        (endpoint, rx)
    }

    fn phase(shell: &Shell) -> String {
        shell
            .retained_notice("sources")
            .map_or_else(String::new, |n| {
                n["sources"][0]["phase"].as_str().unwrap_or_default().into()
            })
    }

    fn wait_for_phase(shell: &Shell, wanted: &str) {
        let started = Instant::now();
        while phase(shell) != wanted {
            assert!(
                started.elapsed() < Duration::from_secs(10),
                "the source is {:?}, not {wanted}",
                phase(shell)
            );
            thread::sleep(Duration::from_millis(20));
        }
    }

    /// Runs one stored source on `endpoint`, and stores the built-in ones as
    /// switched off, so nothing leaves the machine.
    fn connect(hub: &ShellHub, endpoint: &str) {
        let config = |cmd: Value| {
            let cmd = serde_json::from_value(cmd).expect("config command");
            crate::commands::config::run(&hub.live, "main", cmd).expect("config command")
        };
        let source = |id: &str, enabled: bool| {
            json!({"type": "source_upsert", "source": {
                "id": id, "name": id, "protocol": "seedlink",
                "enabled": enabled, "auto_connect": enabled,
                "endpoint": endpoint, "fdsn": "", "streams": ["TW.P1T..HHZ"],
            }})
        };
        config(source(qn_engine::sources::EARTHSCOPE_SOURCE_ID, false));
        config(source(qn_engine::sources::EXPTECH_SOURCE_ID, false));
        config(source("local", true));
        config(json!({"type": "sources_apply"}));
    }

    fn live_hub() -> Arc<ShellHub> {
        let live = Arc::new(shell_with(None));
        spawn_forwarder(&live);
        ShellHub::new(live, None, None)
    }

    /// A connection that survived a short absence stays; after a long one it
    /// is made anew.
    #[test]
    fn a_long_stop_connects_the_sources_again() {
        let hub = live_hub();
        let (endpoint, sessions) = silent_server();
        connect(&hub, &endpoint);
        let limit = Duration::from_secs(10);
        assert_eq!(sessions.recv_timeout(limit), Ok(0));
        wait_for_phase(&hub.live, "connected");
        // A channel the source does not list, added by hand.
        hub.live
            .subscribe_channels(vec!["TW.P1T..HHN".into()])
            .expect("subscribe");
        assert_eq!(sessions.recv_timeout(limit), Ok(1));
        wait_for_phase(&hub.live, "connected");
        let subscribed = || hub.live.engine.inspect().expect("inspect").subscribed;
        let before = subscribed();
        assert_eq!(before.len(), 2);

        hub.suspend(false);
        hub.resume_after(Duration::ZERO);
        assert!(
            sessions.recv_timeout(Duration::from_secs(1)).is_err(),
            "a short absence must not reconnect"
        );

        hub.suspend(false);
        let now = hub.shared.clock().now();
        *lock(&hub.live.beat) = Beat {
            last: Some(now),
            longest: LONG_STOP_S + 1.0,
        };
        let revision = || hub.shared.config.view().expect("view").revision;
        let stored = revision();
        hub.resume_after(Duration::from_secs(60));
        assert!(sessions.recv_timeout(limit).is_ok_and(|n| n > 1));
        wait_for_phase(&hub.live, "connected");
        let started = Instant::now();
        while subscribed() != before {
            assert!(started.elapsed() < limit, "the added channel is lost");
            thread::sleep(Duration::from_millis(20));
        }
        assert_eq!(revision(), stored, "a return writes no setting");
        hub.shutdown_all();
    }

    /// A source that failed for good (no network when the app started) gets
    /// another try when the app comes back.
    #[test]
    fn a_failed_source_is_tried_again_after_a_return() {
        let hub = live_hub();
        // A port nothing listens on any more.
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let address = listener.local_addr().expect("address");
        drop(listener);
        connect(&hub, &address.to_string());
        wait_for_phase(&hub.live, "error");
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        hub.suspend(false);
        hub.resume_after(Duration::ZERO);
        let started = Instant::now();
        let restarted = loop {
            assert!(
                started.elapsed() < Duration::from_secs(10),
                "the source was not started again"
            );
            let Ok(EngineMessage::Notice(text)) = rx.recv_timeout(Duration::from_secs(5)) else {
                continue;
            };
            let notice: Value = serde_json::from_str(&text).expect("JSON");
            if notice["type"] == "sources" && notice["sources"][0]["phase"] == "disconnected" {
                break true;
            }
        };
        assert!(restarted);
        hub.shutdown_all();
    }

    fn monitor_state(hub: &ShellHub) -> String {
        hub.live
            .retained_notice("monitor")
            .map_or_else(String::new, |n| {
                n["monitor"]["state"].as_str().unwrap_or_default().into()
            })
    }

    fn wait_for_monitor(hub: &ShellHub, stopped: bool) {
        let started = Instant::now();
        loop {
            let state = monitor_state(hub);
            if !state.is_empty() && (state == "stopped") == stopped {
                return;
            }
            assert!(
                started.elapsed() < Duration::from_secs(10),
                "the monitor is {state:?}"
            );
            thread::sleep(Duration::from_millis(20));
        }
    }

    fn order(hub: &ShellHub, cmd: MonitorCommand) {
        hub.monitor_command("main", cmd).expect("monitor command");
    }

    /// Nothing keeps the process running, so the monitor watches only while
    /// the app is open, and what the user asked of it outlasts an absence.
    #[test]
    fn the_monitor_stops_while_the_app_is_out_of_sight() {
        let hub = live_hub();
        order(&hub, MonitorCommand::Start);
        wait_for_monitor(&hub, false);

        hub.suspend(false);
        wait_for_monitor(&hub, true);
        hub.resume_after(Duration::from_secs(60));
        wait_for_monitor(&hub, false);

        // Stopped by the user: a return leaves it so.
        order(&hub, MonitorCommand::Stop);
        wait_for_monitor(&hub, true);
        hub.suspend(false);
        hub.resume_after(Duration::from_secs(60));
        hub.live.engine.inspect().expect("inspect");
        assert!(!lock(&hub.live.monitor).wanted);
        assert_eq!(monitor_state(&hub), "stopped");

        // Asked for out of sight: it waits for the return.
        hub.suspend(false);
        order(&hub, MonitorCommand::Start);
        hub.live.engine.inspect().expect("inspect");
        assert_eq!(monitor_state(&hub), "stopped");
        hub.resume_after(Duration::from_secs(60));
        wait_for_monitor(&hub, false);
        hub.shutdown_all();
    }

    /// Kept, it never stops on the way out and back, the user's stop counts at
    /// once, and what kept it may end before the return.
    #[test]
    fn a_kept_monitor_goes_on_out_of_sight() {
        let hub = live_hub();
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        order(&hub, MonitorCommand::Start);
        wait_for_monitor(&hub, false);
        let stops = || {
            rx.try_iter()
                .filter_map(|message| match message {
                    EngineMessage::Notice(text) => serde_json::from_str::<Value>(&text).ok(),
                    EngineMessage::Frame(_) => None,
                })
                .filter(|n| n["type"] == "monitor" && n["monitor"]["state"] == "stopped")
                .count()
        };
        stops();

        hub.suspend(true);
        // The frames wait as they do without it.
        assert!(lock(&hub.live.frames).held);
        hub.live.engine.inspect().expect("inspect");
        thread::sleep(Duration::from_millis(1500));
        assert_eq!(stops(), 0);
        assert_ne!(monitor_state(&hub), "stopped");
        hub.resume_after(Duration::from_secs(60));
        hub.live.engine.inspect().expect("inspect");
        assert_eq!(stops(), 0);

        // The user's stop out of sight, and it stays stopped on the return.
        hub.suspend(true);
        order(&hub, MonitorCommand::Stop);
        wait_for_monitor(&hub, true);
        hub.resume_after(Duration::from_secs(60));
        hub.live.engine.inspect().expect("inspect");
        assert_eq!(monitor_state(&hub), "stopped");

        // What kept the process ends out of sight; the return brings it back.
        order(&hub, MonitorCommand::Start);
        wait_for_monitor(&hub, false);
        hub.suspend(true);
        hub.suspend(false);
        wait_for_monitor(&hub, true);
        hub.resume_after(Duration::from_secs(60));
        wait_for_monitor(&hub, false);

        // Kept a moment too late: the service was still starting.
        hub.suspend(false);
        wait_for_monitor(&hub, true);
        hub.suspend(true);
        wait_for_monitor(&hub, false);
        hub.shutdown_all();
    }

    /// The process outlives the page when the user swipes the app away. An
    /// alert would reach nobody, so the monitor does not run on unseen; the
    /// next page starts it again.
    #[test]
    fn a_kept_monitor_ends_with_its_page() {
        let hub = live_hub();
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        order(&hub, MonitorCommand::Start);
        wait_for_monitor(&hub, false);
        hub.suspend(true);
        drop(rx);
        wait_for_monitor(&hub, true);
        assert!(lock(&hub.live.monitor).wanted);
        hub.resume_after(Duration::from_secs(60));
        wait_for_monitor(&hub, false);
        hub.shutdown_all();
    }

    /// The engine never tries a source again whose first discovery failed. A
    /// monitor that runs out of sight would stay deaf until the return.
    #[test]
    fn a_kept_monitor_has_a_failed_source_started_again() {
        let hub = live_hub();
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let address = listener.local_addr().expect("address").to_string();
        drop(listener);
        connect(&hub, &address);
        wait_for_phase(&hub.live, "error");
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        let restarts = || {
            rx.try_iter()
                .filter_map(|message| match message {
                    EngineMessage::Notice(text) => serde_json::from_str::<Value>(&text).ok(),
                    EngineMessage::Frame(_) => None,
                })
                .filter(|n| n["type"] == "sources" && n["sources"][0]["phase"] == "disconnected")
                .count()
        };
        let settle = || {
            hub.live.engine.inspect().expect("inspect");
            thread::sleep(Duration::from_millis(300));
            restarts()
        };
        let now = hub.shared.clock().now();

        // No monitor, no need.
        hub.suspend(true);
        hub.watch(now + 2.0 * LOOK_S);
        assert_eq!(settle(), 0);

        order(&hub, MonitorCommand::Start);
        hub.suspend(true);
        hub.watch(now + 1.0);
        assert_eq!(settle(), 0, "not at once");
        hub.watch(now + LOOK_S + 5.0);
        assert_eq!(settle(), 1);
        wait_for_phase(&hub.live, "error");
        hub.watch(now + LOOK_S + 6.0);
        assert_eq!(settle(), 0, "and then not every second");
        hub.watch(now + 2.0 * LOOK_S + 6.0);
        assert_eq!(settle(), 1);

        // On screen the return takes care of it.
        hub.resume_after(Duration::from_secs(60));
        hub.watch(now + 9.0 * LOOK_S);
        assert_eq!(settle(), 0);
        hub.shutdown_all();
    }

    /// The device may stand still under a kept monitor too.
    #[test]
    fn a_long_stop_under_a_kept_monitor_connects_the_sources_again() {
        let hub = live_hub();
        let (endpoint, sessions) = silent_server();
        connect(&hub, &endpoint);
        let limit = Duration::from_secs(10);
        assert_eq!(sessions.recv_timeout(limit), Ok(0));
        wait_for_phase(&hub.live, "connected");
        let (page, _rx) = message_channel();
        hub.live.subscribe(page);
        order(&hub, MonitorCommand::Start);
        hub.suspend(true);
        lock(&hub.live.beat).longest = LONG_STOP_S + 1.0;
        assert_eq!(sessions.recv_timeout(limit), Ok(1));
        wait_for_phase(&hub.live, "connected");
        // Once for each stop.
        assert!(sessions.recv_timeout(Duration::from_millis(2500)).is_err());
        hub.shutdown_all();
    }

    /// Out of sight no frame leaves the shell; back, the page gets the
    /// latest of each viewport, then the frames that follow.
    #[test]
    fn frames_wait_while_the_app_is_out_of_sight() {
        let hub = live_hub();
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        let frame = |viewport: &str| empty_frame_at(viewport, hub.shared.clock().now());
        publish_frame(&hub.live, frame("main"));
        assert_eq!(frames_of(&rx).len(), 1);

        hub.suspend(false);
        publish_frame(&hub.live, frame("main"));
        let (heli, main) = (frame("helicorder"), frame("main"));
        publish_frame(&hub.live, heli.clone());
        publish_frame(&hub.live, main.clone());
        assert!(frames_of(&rx).is_empty());
        // A desk that opens now is held back too.
        let label = hub.open_desk().expect("a desk");
        let desk = hub.shell_for(&label).expect("desk");
        assert!(lock(&desk.frames).held);
        // So is a page that subscribes now.
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        assert!(frames_of(&rx).is_empty());

        hub.resume_after(Duration::from_secs(60));
        assert_eq!(frames_of(&rx), [heli, main]);
        assert!(!lock(&desk.frames).held);
        // Coming back twice sends nothing twice.
        hub.resume_after(Duration::from_secs(60));
        assert!(frames_of(&rx).is_empty());
        publish_frame(&hub.live, frame("main"));
        assert_eq!(frames_of(&rx).len(), 1);
        hub.shutdown_all();
    }

    /// A frame from before the process stood still would pass for the live
    /// edge. The next one the engine makes goes instead, whole although the
    /// engine sent only what changed.
    #[test]
    fn a_frame_from_before_the_stop_is_not_shown_as_new() {
        let hub = live_hub();
        let (page, rx) = message_channel();
        hub.live.subscribe(page);
        let now = hub.shared.clock().now();
        hub.suspend(false);
        let old = spectro_frame_at(now - 300.0, None, &[1.0, 2.0, 3.0, 4.0, 5.0, 6.0]);
        publish_frame(&hub.live, old);
        hub.resume_after(Duration::from_secs(60));
        assert!(frames_of(&rx).is_empty());

        let patch = spectro_frame_at(now, Some((7, 1)), &[8.0, 9.0]);
        publish_frame(&hub.live, patch.clone());
        let whole = spectro_frame_at(now, None, &[1.0, 2.0, 3.0, 4.0, 8.0, 9.0]);
        assert_eq!(frames_of(&rx), [whole]);
        publish_frame(&hub.live, patch.clone());
        assert_eq!(frames_of(&rx), [patch], "back to what changed");
        hub.shutdown_all();
    }
}
