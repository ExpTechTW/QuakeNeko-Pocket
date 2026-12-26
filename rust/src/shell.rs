// Upstream: apps/desktop/src-tauri/src/shell.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! One engine on the shared clock, its page and the retained notices.

use std::collections::{BTreeMap, BTreeSet};
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex, Weak};

use qn_engine::{Engine, EngineConfig, EngineHandle, SharedState};
use serde_json::Value;

use crate::api::hub::EngineMessage;
use crate::calls::Lane;
use crate::hub::ShellHub;
use crate::lifecycle::{Beat, MonitorRun};
use crate::lock;
use crate::modes::Mode;
use crate::notice::{Retained, retained_notices, send_notice};

/// Where a shell's frames and notices go: the one Dart window that shows
/// this engine. False from the sink means that window is gone.
///
/// The desktop has a channel per webview, because its helicorder, analysis
/// and log windows are webviews of their own. On a phone they are routes over
/// the window that opened them, in the same isolate, so one stream serves
/// them all.
#[derive(Clone)]
pub(crate) struct Page(Arc<dyn Fn(EngineMessage) -> bool + Send + Sync>);

impl Page {
    pub(crate) fn new(sink: impl Fn(EngineMessage) -> bool + Send + Sync + 'static) -> Self {
        Self(Arc::new(sink))
    }

    pub(crate) fn send(&self, message: EngineMessage) -> bool {
        (self.0)(message)
    }
}

/// The latest frame of each viewport, and whether frames are held back.
#[derive(Default)]
pub(crate) struct Frames {
    /// By viewport id, each one whole ([`crate::notice::publish_frame`]).
    pub(crate) latest: BTreeMap<String, Vec<u8>>,
    /// Set while the app is out of sight ([`crate::lifecycle`]).
    pub(crate) held: bool,
    /// Viewports whose latest frame the page has not got. Their next one
    /// goes whole: it may be relative to a frame the page never saw.
    pub(crate) owed: BTreeSet<String>,
}

/// A frame older than this, in seconds, is not sent as the news on a return.
const FRESH_S: f64 = 2.0;

/// The engine's clock when `frame` was made.
fn frame_now(frame: &[u8]) -> Option<f64> {
    let (meta, _) = qn_engine::decode_frame(frame).ok()?;
    Some(meta.now)
}

pub(crate) struct Shell {
    pub(crate) engine: EngineHandle,
    /// The process's one store, settings and NTP clock, shared by every shell
    /// (docs/STATE.md 3.2). The desk reads the same clock as the live wall.
    pub(crate) shared: Arc<SharedState>,
    /// Taken before [`Self::page`] when both are needed.
    pub(crate) frames: Mutex<Frames>,
    /// The page, once it subscribed. Every notice is stored and sent under
    /// this lock ([`crate::notice::publish_notice`]).
    pub(crate) page: Mutex<Option<Page>>,
    /// The latest notice of any kind but an alert. A page that subscribes
    /// gets it after the retained ones.
    pub(crate) last_notice: Mutex<Option<Arc<Value>>>,
    /// The latest notice of each retained kind ([`crate::notice::RETAINED`]).
    pub(crate) retained: Mutex<Retained>,
    /// A notice handed over while no page was subscribed
    /// ([`Self::hand_off`]): sent once, when one subscribes.
    pub(crate) handoff: Mutex<Option<Value>>,
    /// When this engine last reported its statistics, for the live shell's
    /// return from the background ([`crate::lifecycle`]).
    pub(crate) beat: Mutex<Beat>,
    /// Whether the live shell's monitor is to run ([`crate::lifecycle`]).
    pub(crate) monitor: Mutex<MonitorRun>,
    /// Shells that also get this shell's app-wide notices (`catalog`,
    /// `sources`, `status`): the desks' shells, on the live one
    /// (docs/STATE.md 3.2, D21).
    /// Empty on a manual shell.
    pub(crate) mirrors: Mutex<Vec<Weak<Shell>>>,
    /// The hub this shell belongs to, once it is listed there: hub-wide
    /// notices (`saved_events`) from its engine go to every shell of it.
    pub(crate) hub: Mutex<Weak<ShellHub>>,
    pub(crate) stop: AtomicBool,
    /// This window's commands that run in the order they were sent.
    pub(crate) lane: Lane,
    /// Runs once inside the next [`Self::subscribe`], after the replay is
    /// read and before it is sent, under the page's lock: a test publishes
    /// from another thread there.
    #[cfg(test)]
    pub(crate) subscribe_hook: Mutex<Option<Box<dyn FnOnce() + Send>>>,
}

/// Whether the engine runs its startup steps (docs/STATE.md P9–P11) and so
/// connects the saved sources, at once from the store's values: only the
/// live engine does. The desk is offline.
fn startup_steps(mode: Mode) -> bool {
    mode == Mode::Normal
}

impl Shell {
    /// Start one engine on the shared clock. Every shell of the process gets
    /// the same `shared` (docs/STATE.md D14: manual windows used to run on
    /// the system clock).
    pub(crate) fn start(
        mode: Mode,
        shared: Arc<SharedState>,
        data_dir: Option<PathBuf>,
        events_dir: Option<PathBuf>,
    ) -> Self {
        let clock = shared.clock();
        #[cfg_attr(not(test), expect(unused_mut, reason = "only the tests change it"))]
        let mut config = EngineConfig {
            data_dir,
            events_dir,
            offline: mode == Mode::Manual,
            // On for the desktop, where every station the engine knows gets
            // its table. Each keeps 8 MB of memory until the process ends, and
            // the one being built takes 0.3 GB more, for 6 s of a fast core of
            // an M4 Max or 22 s of a slow one: a phone would run hot, and the
            // system ends an app that holds the hundreds of a live wall. A
            // location uses the 1-D model for every station without a table.
            // `build_tables3d` builds for the picked stations only, when the
            // user asks or has the desk ask (`AutoTablesController`).
            auto_build_tables3d: false,
            shared: Some(Arc::clone(&shared)),
            startup_steps: startup_steps(mode),
            ..EngineConfig::default()
        };
        #[cfg(test)]
        if mode == Mode::Smoke {
            // Offline: a closed port stands in for the USGS catalogue and
            // for Discord.
            config.catalog_url = Some("http://127.0.0.1:1".into());
            config.discord_api_base = Some("http://127.0.0.1:1".into());
        }
        // The engine's own startup reads the same setting.
        let monitor = MonitorRun {
            wanted: config.startup_steps
                && shared
                    .config
                    .view()
                    .is_ok_and(|view| view.monitor.autostart),
            ..MonitorRun::default()
        };
        let shell = Self::new(Engine::spawn(config, clock), shared);
        *lock(&shell.monitor) = monitor;
        shell
    }

    /// A shell around `engine`, with no page, frame or notice yet.
    pub(crate) fn new(engine: EngineHandle, shared: Arc<SharedState>) -> Self {
        Self {
            engine,
            shared,
            frames: Mutex::new(Frames::default()),
            page: Mutex::new(None),
            last_notice: Mutex::new(None),
            retained: Mutex::new(Retained::default()),
            handoff: Mutex::new(None),
            beat: Mutex::new(Beat::default()),
            monitor: Mutex::new(MonitorRun::default()),
            mirrors: Mutex::new(Vec::new()),
            hub: Mutex::new(Weak::new()),
            stop: AtomicBool::new(false),
            lane: Lane::new(),
            #[cfg(test)]
            subscribe_hook: Mutex::new(None),
        }
    }

    /// The latest notice of `kind`, if it is a retained kind and one came.
    pub(crate) fn retained_notice(&self, kind: &str) -> Option<Arc<Value>> {
        lock(&self.retained).get(kind).cloned()
    }

    /// Makes `page` the shell's page, in place of the one it had, and
    /// replays to it: every retained notice, the last one, a hand-off that
    /// waited, then the latest frame of each viewport.
    ///
    /// A restarted Dart isolate subscribes again while the engine runs on,
    /// as a reloaded webview does on the desktop.
    pub(crate) fn subscribe(&self, page: Page) {
        // Registered and replayed under both locks: no notice and no frame
        // is stored or sent between, so the page gets the replay first,
        // whole, then everything later in order.
        let mut frames = lock(&self.frames);
        let mut slot = lock(&self.page);
        let replay = retained_notices(self);
        #[cfg(test)]
        if let Some(hook) = lock(&self.subscribe_hook).take() {
            hook();
        }
        for notice in replay {
            send_notice(&page, &notice);
        }
        let last = lock(&self.last_notice).clone();
        if let Some(last) = last {
            send_notice(&page, &last);
        }
        let handoff = lock(&self.handoff).take();
        if let Some(notice) = handoff {
            send_notice(&page, &notice);
        }
        if frames.held {
            let viewports = frames.latest.keys().cloned().collect();
            frames.owed = viewports;
        } else {
            for bytes in frames.latest.values() {
                page.send(EngineMessage::Frame(bytes.clone()));
            }
            frames.owed.clear();
        }
        *slot = Some(page);
    }

    /// Sends `notice` to the page only: not retained, not the last notice,
    /// so no later subscription gets it (a review hand-off,
    /// `review::EventRef::notice`). A page not subscribed yet, such as one
    /// still opening, gets it once when it subscribes.
    pub(crate) fn hand_off(&self, notice: Value) {
        // Under the page's lock, so a subscription either finds it kept or
        // was there to take it directly, after its replay.
        let page = lock(&self.page);
        let sent = page.as_ref().is_some_and(|page| send_notice(page, &notice));
        if !sent {
            *lock(&self.handoff) = Some(notice);
        }
    }

    /// Stops frames from reaching the page. The latest of each viewport is
    /// still kept, whole.
    pub(crate) fn hold_frames(&self) {
        lock(&self.frames).held = true;
    }

    /// Sends the frames that were held back, the latest of each viewport,
    /// whole, and every later one as it comes. `now` is the engine's clock.
    ///
    /// A frame from before the process stood still stays here: a page that
    /// gets it now would draw minutes-old samples as the live edge. The
    /// engine makes a new one with its next tick, and that one goes whole.
    pub(crate) fn release_frames(&self, now: f64) {
        let mut frames = lock(&self.frames);
        frames.held = false;
        let page = lock(&self.page);
        let Some(page) = page.as_ref() else {
            return;
        };
        let Frames { latest, owed, .. } = &mut *frames;
        owed.retain(|viewport| {
            let Some(frame) = latest.get(viewport) else {
                return false;
            };
            if frame_now(frame).is_none_or(|made| now - made > FRESH_S) {
                return true;
            }
            page.send(EngineMessage::Frame(frame.clone()));
            false
        });
    }

    /// Stop this shell's engine. The shared clock keeps running for the
    /// other shells: [`crate::hub::ShellHub::shutdown_all`] stops it.
    pub(crate) fn shutdown(&self) {
        self.stop.store(true, Ordering::SeqCst);
        self.engine.shutdown();
    }
}

impl Drop for Shell {
    fn drop(&mut self) {
        self.shutdown();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_the_live_engine_connects_the_saved_sources() {
        assert!(startup_steps(Mode::Normal));
        assert!(!startup_steps(Mode::Manual));
        assert!(!startup_steps(Mode::Smoke));
    }
}
