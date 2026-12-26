// Upstream: apps/desktop/src-tauri/src/lib.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! Opens the one hub of the process, in the order the desktop's setup does.

use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex, mpsc};
use std::thread;
use std::time::Duration;

use qn_engine::{ClockSpec, SharedState};

use crate::hub::ShellHub;
use crate::modes::Mode;
use crate::notice::spawn_forwarder;
use crate::shell::Shell;
use crate::{lock, logging, resources, version};

/// Where the app's files go. Dart names the directories: only the platform
/// plugins know them.
#[derive(Clone, Debug)]
pub(crate) struct HubDirs {
    /// The settings store, `quakeneko.db`: kept, and backed up with the app.
    pub(crate) data: PathBuf,
    /// Station, catalogue and travel-time caches, and the engine's resource
    /// files. The system may empty it; everything in it can be made again.
    pub(crate) cache: PathBuf,
    /// Saved and automatic events.
    pub(crate) events: PathBuf,
    /// The rotating log files.
    pub(crate) logs: PathBuf,
}

/// The process's hub. It belongs to the process and not to the Dart isolate:
/// a hot restart replaces the isolate while the engine runs on, the way a
/// reload replaces a webview's page on the desktop.
static PLACE: Place = Place::new();

/// Where a hub is, and which page it belongs to.
///
/// Android can start the app's next activity before it ends the last one, so
/// the goodbye of the old page may come after the new one took the engine
/// over. Every lifecycle call names its page, and one that was replaced is
/// not heard any more: it would stop the engine under the new page.
struct Place {
    /// Only ever held to read or swap it, so a command can always look the
    /// hub up.
    hub: Mutex<Option<Arc<ShellHub>>>,
    /// The number of the page that opened the hub last. Held while the hub
    /// opens or closes, which takes a while.
    page: Mutex<u32>,
}

impl Place {
    const fn new() -> Self {
        Self {
            hub: Mutex::new(None),
            page: Mutex::new(0),
        }
    }

    fn hub(&self) -> Result<Arc<ShellHub>, String> {
        lock(&self.hub)
            .clone()
            .ok_or_else(|| "the engine is not running".to_owned())
    }

    fn open(&self, dirs: &HubDirs) -> Result<u32, String> {
        let mut page = lock(&self.page);
        *page += 1;
        if let Ok(hub) = self.hub() {
            log::info!("the engine is already running; a new page takes it over");
            hub.close_all_desks();
            hub.resume();
        } else {
            let hub = start(dirs)?;
            *lock(&self.hub) = Some(hub);
        }
        Ok(*page)
    }

    /// Does `work` for `page`, unless another one has the hub now.
    fn with(&self, page: u32, work: impl FnOnce(&Arc<ShellHub>)) {
        let owner = lock(&self.page);
        if *owner != page {
            log::info!("page {page} has gone; the engine belongs to page {owner}");
        } else if let Ok(hub) = self.hub() {
            work(&hub);
        }
    }

    fn close(&self, page: u32) {
        self.with(page, |_| {
            // Two statements, or the lock is held until the engines stopped.
            let hub = lock(&self.hub).take();
            if let Some(hub) = hub {
                stop(hub);
            }
        });
        logging::flush();
    }
}

/// The hub, once it is open.
pub(crate) fn hub() -> Result<Arc<ShellHub>, String> {
    PLACE.hub()
}

/// Opens the hub, or hands a new page the one that is running, without the
/// desks its predecessor may have had open. Returns the page's number, which
/// the calls below take.
pub(crate) fn open(dirs: &HubDirs) -> Result<u32, String> {
    PLACE.open(dirs)
}

/// Stops every engine and the clock. The next [`open`] starts anew.
pub(crate) fn close(page: u32) {
    PLACE.close(page);
}

/// [`ShellHub::suspend`] for `page`.
pub(crate) fn suspend(page: u32, keep_monitor: bool) {
    PLACE.with(page, |hub| hub.suspend(keep_monitor));
}

/// [`ShellHub::resume`] for `page`.
pub(crate) fn resume(page: u32) {
    PLACE.with(page, ShellHub::resume);
}

/// A new hub with its live engine running.
fn start(dirs: &HubDirs) -> Result<Arc<ShellHub>, String> {
    if let Err(err) = logging::init(&dirs.logs) {
        // Not a reason to stay without an engine.
        eprintln!("logging: failed to open {}: {err}", dirs.logs.display());
    }
    log::info!(
        "engine {} starting (os={}/{})",
        version::label(qn_engine::version()),
        std::env::consts::OS,
        std::env::consts::ARCH
    );
    for dir in [&dirs.data, &dirs.cache, &dirs.events] {
        std::fs::create_dir_all(dir).map_err(|err| format!("{}: {err}", dir.display()))?;
    }
    // Before any engine: each looks its files up once, when it starts.
    resources::install(&dirs.cache);
    let shared = open_shared_state(&dirs.data, ClockSpec::ntp(None))?;
    // Before any engine starts, so every one looks up the same epochs,
    // saved and temporary.
    shared.install_responses();
    let live = Arc::new(Shell::start(
        Mode::Normal,
        shared,
        Some(dirs.cache.clone()),
        Some(dirs.events.clone()),
    ));
    spawn_forwarder(&live);
    let hub = ShellHub::new(live, Some(dirs.cache.clone()), Some(dirs.events.clone()));
    // Every engine fills its stations once the catalogue is in, the desks'
    // too (docs/STATE.md D19). There is no seed file, as in the packaged
    // desktop app: the first run downloads it.
    let weak = Arc::downgrade(&hub);
    qn_net::spawn_global_catalog_loader(dirs.cache.clone(), None, move |_| {
        if let Some(hub) = weak.upgrade() {
            hub.global_catalog_ready();
        }
    });
    Ok(hub)
}

/// How long [`within_close_limit`] waits. A travel-time table being built
/// cannot be interrupted and takes up to minutes, and the engine waits for it.
const CLOSE_LIMIT: Duration = Duration::from_secs(2);

/// Runs `stop`, which stops engines, and waits for it for [`CLOSE_LIMIT`] at
/// most. What takes longer ends on its own thread, so nobody waits for an
/// engine's last table or download; the engine takes no more commands by then.
pub(crate) fn within_close_limit(stop: impl FnOnce() + Send + 'static) {
    let (done, closed) = mpsc::channel();
    let spawned = thread::Builder::new()
        .name("qn-close".into())
        .spawn(move || {
            stop();
            let _ = done.send(());
        });
    match spawned {
        Ok(_) if closed.recv_timeout(CLOSE_LIMIT).is_err() => {
            log::info!("the engine is still finishing its last work");
        }
        Ok(_) => {}
        // Dropping `stop` has dropped the shells it held, which stops them.
        Err(err) => log::warn!("cannot start a thread to close the engine: {err}"),
    }
}

/// Stops the engines of `hub` and its clock.
///
/// Android can end the activity and start another in the same process, and the
/// new page must not wait for the old engine's last work
/// ([`within_close_limit`]); the network and the timers are gone by then.
fn stop(hub: Arc<ShellHub>) {
    log::info!("engine shutting down");
    within_close_limit(move || hub.shutdown_all());
}

/// The process's one [`SharedState`]. A store that cannot be opened leaves
/// the app running on an in-memory one, with a warning.
fn open_shared_state(dir: &Path, clock: ClockSpec) -> Result<Arc<SharedState>, String> {
    match SharedState::open_store(dir) {
        Ok(store) => {
            let report = store.report();
            if let Some(renamed) = &report.corrupt_renamed {
                log::warn!(
                    "settings: the store was damaged and moved to {}",
                    renamed.display()
                );
            }
            if store.is_read_only() {
                log::warn!("settings: the store comes from a newer engine and is read-only");
            }
            SharedState::new(store, clock)
        }
        Err(err) => {
            log::warn!(
                "settings: cannot open the store in {} ({err}); keeping settings in memory",
                dir.display()
            );
            SharedState::in_memory(clock)
        }
    }
    .map_err(|err| format!("settings store: {err}"))
}

#[cfg(test)]
mod tests {
    use super::*;

    use std::time::Instant;

    use qn_engine::ConfigCommand;
    use serde_json::json;

    use crate::notice::tests::{frames_of, message_channel, shell_with};
    use crate::test_support::temp_dir;

    #[test]
    fn the_store_opens_in_the_data_directory_or_in_memory() {
        let root = temp_dir("store");
        let data = root.join("app data");
        let shared = open_shared_state(&data, ClockSpec::System).expect("store");
        let db = data.join(qn_engine::STORE_FILENAME);
        assert_eq!(shared.store.path(), Some(db.as_path()));
        assert!(db.is_file());
        shared
            .config
            .apply(ConfigCommand::Set {
                section: "map".into(),
                patch: json!({ "show_labels": false })
                    .as_object()
                    .cloned()
                    .expect("patch object"),
                base_revision: None,
            })
            .expect("write a setting");
        drop(shared);
        let again = open_shared_state(&data, ClockSpec::System).expect("reopened store");
        assert!(!again.config.view().expect("view").map.show_labels);
        drop(again);

        // A directory that cannot be created: the app still starts, on an
        // in-memory store.
        let blocked = root.join("a file");
        std::fs::write(&blocked, b"not a directory").expect("write a file");
        let fallback = open_shared_state(&blocked, ClockSpec::System).expect("memory");
        assert_eq!(fallback.store.path(), None);
        let _ = std::fs::remove_dir_all(&root);
    }

    /// The whole way with the real feeds: the hub opens on an empty store,
    /// connects the default sources by itself, and frames with samples of
    /// now arrive, also after the app was away. The only test that leaves
    /// the machine, and the only one that opens the process's hub.
    ///
    /// ```text
    /// cargo test --lib -- --ignored --nocapture the_default_sources
    /// ```
    #[test]
    #[ignore = "reads the public seismic feeds; run it by hand"]
    fn the_default_sources_reach_the_page() {
        let root = temp_dir("live");
        let dirs = HubDirs {
            data: root.join("data"),
            cache: root.join("cache"),
            events: root.join("events"),
            logs: root.join("logs"),
        };
        let started = Instant::now();
        let page_no = open(&dirs).expect("the hub opens");
        println!("open: {:.2} s", started.elapsed().as_secs_f64());
        let hub = hub().expect("hub");
        let (page, rx) = message_channel();
        hub.live.subscribe(page);

        let wait = |what: &str, limit: u64, done: &mut dyn FnMut() -> bool| {
            while !done() {
                assert!(
                    started.elapsed() < Duration::from_secs(limit),
                    "no {what} within {limit} s"
                );
                thread::sleep(Duration::from_millis(50));
            }
            println!("{what}: {:.1} s", started.elapsed().as_secs_f64());
        };
        let phases = || -> Vec<String> {
            hub.live
                .retained_notice("sources")
                .and_then(|n| n["sources"].as_array().cloned())
                .unwrap_or_default()
                .iter()
                .map(|s| {
                    let text = |key: &str| s[key].as_str().unwrap_or_default().to_owned();
                    format!("{} {} ({})", text("id"), text("phase"), s["channels"])
                })
                .collect()
        };
        wait("source connected", 90, &mut || {
            phases().iter().any(|p| p.contains(" connected "))
        });
        let mut vertical = Vec::new();
        wait("vertical channel", 90, &mut || {
            let subscribed = hub.live.engine.inspect().expect("inspect").subscribed;
            vertical = subscribed
                .into_iter()
                .filter(|n| n.to_string().ends_with('Z'))
                .take(6)
                .collect();
            !vertical.is_empty()
        });
        let rows: Vec<_> = vertical
            .iter()
            .map(|nslc| json!({"nslc": nslc, "kind": "wave"}))
            .collect();
        let spec = json!({
            "id": "main", "rows": rows, "px_width": 900,
            "window": {"kind": "live", "span_s": 60},
            "display": {
                "utc_offset_secs": 28_800, "axis_px_width": 450,
                "filter": {"kind": "none"},
            },
        });
        let set_viewport = crate::commands::find("set_viewport").expect("command");
        crate::commands::Call::new(
            Arc::clone(&hub),
            "main".into(),
            set_viewport,
            &json!({ "spec": spec }).to_string(),
        )
        .and_then(|call| call.run())
        .expect("set_viewport");

        // A frame whose newest samples are of the last ten seconds.
        let mut frames = 0;
        let mut bytes = 0;
        let mut fresh_frame = || -> bool {
            for frame in frames_of(&rx) {
                frames += 1;
                bytes += frame.len();
                let (meta, samples) = qn_engine::decode_frame(&frame).expect("a QNFR frame");
                assert_eq!(meta.viewport, "main");
                let behind = (meta.now - hub.shared.clock().now()).abs();
                assert!(behind < 5.0, "the frame is {behind} s from the clock");
                let fresh = meta
                    .rows
                    .iter()
                    .filter(|row| row.count > 0 && row.latency_s.is_some_and(|s| s < 10.0))
                    .count();
                if fresh > 0 {
                    println!(
                        "frame: {} rows, {fresh} fresh, {} samples, {} bytes",
                        meta.rows.len(),
                        samples.len(),
                        frame.len()
                    );
                    return true;
                }
            }
            false
        };
        wait("fresh frame", 120, &mut fresh_frame);

        hub.suspend(false);
        thread::sleep(Duration::from_secs(1));
        let _ = frames_of(&rx);
        thread::sleep(Duration::from_secs(3));
        assert!(frames_of(&rx).is_empty(), "frames while out of sight");
        hub.resume();
        wait("fresh frame after a return", 150, &mut fresh_frame);

        let label = hub.open_desk().expect("a desk");
        let desk = hub.shell_for(&label).expect("desk");
        assert!(
            desk.engine
                .inspect()
                .expect("inspect")
                .subscribed
                .is_empty()
        );
        println!("sources: {:?}", phases());
        println!("frames: {frames}, {bytes} bytes");
        drop((desk, hub));
        let closing = Instant::now();
        close(page_no);
        println!("close: {:.1} s", closing.elapsed().as_secs_f64());
        assert!(super::hub().is_err());
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn a_page_that_was_replaced_cannot_stop_the_engine() {
        let place = Place::new();
        let live = Arc::new(shell_with(None));
        *lock(&place.hub) = Some(ShellHub::new(live, None, None));
        // Read only by a start.
        let nowhere = PathBuf::new();
        let dirs = HubDirs {
            data: nowhere.clone(),
            cache: nowhere.clone(),
            events: nowhere.clone(),
            logs: nowhere,
        };
        let held = || lock(&place.hub().expect("hub").live.frames).held;
        let old = place.open(&dirs).expect("a page");
        let new = place.open(&dirs).expect("the next one");

        place.with(old, |hub| hub.suspend(false));
        assert!(!held(), "the page in front lost its frames");
        place.close(old);
        assert!(place.hub().is_ok(), "the page in front lost its engine");

        place.with(new, |hub| hub.suspend(false));
        assert!(held());
        place.with(old, ShellHub::resume);
        assert!(held());
        place.with(new, ShellHub::resume);
        assert!(!held());
        place.close(new);
        assert!(place.hub().is_err());
    }

    #[test]
    fn a_command_before_the_hub_is_open_is_an_error() {
        assert_eq!(hub().map(|_| ()), Err("the engine is not running".into()));
    }
}
