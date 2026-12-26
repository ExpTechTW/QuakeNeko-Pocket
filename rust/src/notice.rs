// Upstream: apps/desktop/src-tauri/src/notice.rs @ 184864688fc68a67149dc696f9f10ed333f5e7d7

//! Engine events to page notices and frames: forwarding, retention and replay.

use std::sync::Arc;
use std::sync::atomic::Ordering;
use std::thread;

use qn_engine::{
    ConfigView, EngineCommand, EngineEvent, LinkPhase, RESPONSES_TABLE, ResponseInventorySummary,
    SharedState, StoreChange,
};
use serde_json::{Value, json};

use crate::api::hub::EngineMessage;
use crate::lock;
use crate::shell::{Page, Shell};

fn phase_name(phase: LinkPhase) -> &'static str {
    match phase {
        LinkPhase::Connecting => "connecting",
        LinkPhase::Connected => "connected",
        LinkPhase::Reconnecting => "reconnecting",
        LinkPhase::Error => "error",
        LinkPhase::Disconnected => "disconnected",
    }
}

/// The shared clock's state, the same in every shell. The system clock the
/// tests run on reports `synced: false`, offset 0 and an empty server.
pub(crate) fn ntp_json(shell: &Shell) -> Value {
    let status = shell.shared.clock_status();
    json!({
        "synced": status.synced,
        "offset_s": status.offset_s,
        "server": status.server,
    })
}

pub(crate) fn notice_json(shell: &Shell, event: &EngineEvent) -> Option<Value> {
    match event {
        EngineEvent::Frame(_) => None,
        EngineEvent::Status {
            source,
            phase,
            detail,
        } => Some(json!({
            "type": "status",
            "source": source,
            "phase": phase_name(*phase),
            "detail": detail,
        })),
        EngineEvent::SourcesStatus(sources) => Some(json!({
            "type": "sources",
            "sources": sources,
        })),
        EngineEvent::StationsUpdated { stations } => Some(json!({
            "type": "stations",
            "stations": stations,
        })),
        EngineEvent::DataChanged { nslcs, version } => Some(json!({
            "type": "data_changed",
            "nslcs": nslcs,
            "version": version,
        })),
        EngineEvent::CoverageChanged => Some(json!({ "type": "coverage_changed" })),
        EngineEvent::EventChanged(view) => Some(json!({
            "type": "event",
            "event": view,
        })),
        EngineEvent::Catalog(view) => Some(json!({
            "type": "catalog",
            "catalog": view,
        })),
        EngineEvent::SavedEvents(view) => Some(json!({
            "type": "saved_events",
            "dir": view.dir,
            "items": view.items,
        })),
        EngineEvent::Stats(stats) => Some(json!({
            "type": "stats",
            "packets_per_s": stats.packets_per_s,
            "median_latency_s": stats.median_latency_s,
            "now": stats.now,
            "ntp": ntp_json(shell),
            "latency": stats.latency.iter().map(|item| json!({
                "nslc": &item.nslc,
                "latency_s": item.latency_s,
            })).collect::<Vec<_>>(),
        })),
        EngineEvent::Problem { message } => {
            log::warn!(target: "qn_engine::problem", "{message}");
            Some(json!({
                "type": "problem",
                "message": message,
            }))
        }
        EngineEvent::Monitor(view) => Some(json!({
            "type": "monitor",
            "monitor": view,
        })),
        EngineEvent::AutoEvents(items) => Some(json!({
            "type": "auto_events",
            "items": items,
        })),
        EngineEvent::MonitorAlert(item) => Some(json!({
            "type": "monitor_alert",
            "event": item,
        })),
        EngineEvent::MonitorScan(scan) => Some(json!({
            "type": "monitor_scan",
            "scan": scan,
        })),
        EngineEvent::MonitorPicks(picks) => Some(json!({
            "type": "monitor_picks",
            "picks": picks,
        })),
        EngineEvent::MonitorCircles(circles) => Some(json!({
            "type": "monitor_circles",
            "circles": circles,
        })),
        EngineEvent::MseedLoaded(mseed) => Some(json!({
            "type": "mseed_loaded",
            "mseed": mseed,
        })),
        EngineEvent::HistoryState(history) => Some(json!({
            "type": "history",
            "history": history,
        })),
        EngineEvent::StationQc { stations, channels } => Some(json!({
            "type": "station_qc",
            "issues": stations,
            "channels": channels,
        })),
        EngineEvent::IntensityProgress { id, done, total } => Some(json!({
            "type": "intensity_progress",
            "id": id,
            "done": done,
            "total": total,
        })),
    }
}

/// The engine's own viewport for fetching the event's scope. Nothing draws it,
/// so its frames stay out of the page and of the frame counts.
pub(crate) const ANALYZE_VIEWPORT: &str = qn_engine::SCOPE_VIEWPORT;

/// `bytes` as a frame that stands alone. A helicorder frame leaves out the
/// lines its page already holds (`kept` rows), and a spectrogram row may send
/// only the columns that changed (a patch) or no grid at all; what is kept
/// for a page that subscribes later gets them back from `previous`, the
/// frame kept before it for the same viewport.
fn whole_frame(previous: Option<&Vec<u8>>, bytes: &[u8]) -> Vec<u8> {
    let previous = previous.map(Vec::as_slice);
    qn_engine::fill_kept_rows(previous, bytes)
        .or_else(|| qn_engine::fill_spectro_patches(previous, bytes))
        .unwrap_or_else(|| bytes.to_vec())
}

/// Keeps `bytes`, made whole, as its viewport's latest frame and sends it to
/// the page, unless frames are held back ([`crate::lifecycle`]).
///
/// The desktop sends a helicorder's frames only to the window of that
/// label. A phone has one page for each engine, so every viewport of the
/// engine goes there and the page tells them apart by the frame's viewport
/// id; one frame is kept for each of them.
pub(crate) fn publish_frame(shell: &Shell, bytes: Vec<u8>) {
    let Some(viewport) = qn_engine::frame_viewport_id(&bytes) else {
        return;
    };
    if viewport == ANALYZE_VIEWPORT {
        return;
    }
    // Kept and sent under one lock, and a replay takes it too: a frame that
    // leaves out what the page holds must come after the whole one it is
    // relative to.
    let mut frames = lock(&shell.frames);
    let whole = whole_frame(frames.latest.get(&viewport), &bytes);
    let bytes = if frames.held {
        frames.owed.insert(viewport.clone());
        None
    } else if frames.owed.remove(&viewport) {
        Some(whole.clone())
    } else {
        Some(bytes)
    };
    frames.latest.insert(viewport, whole);
    if let Some(bytes) = bytes {
        send(&mut lock(&shell.page), EngineMessage::Frame(bytes));
    }
}

/// Sends `message` to the page, and forgets a page that is gone.
fn send(page: &mut Option<Page>, message: EngineMessage) {
    if page.as_ref().is_some_and(|page| !page.send(message)) {
        *page = None;
    }
}

/// The notice kinds kept for a page that subscribes later, the latest of
/// each, in the order that page gets them again. `config` and `responses`
/// never go back to an older revision ([`Retained::is_older`]).
pub(crate) const RETAINED: [&str; 16] = [
    // The settings view, published into every shell by the `qn-shared` thread.
    "config",
    // The summary of the response epochs in the store (P15), likewise.
    "responses",
    // Stats replace it as the last notice.
    "status",
    // The status of every configured source.
    "sources",
    // Auto-pick fails while the station list is still empty.
    "stations",
    // The first one usually arrives before the page subscribes.
    "catalog",
    // The event-folder listing, sent at startup and after each save.
    "saved_events",
    // The auto monitor's state, the first one sent before the page subscribes.
    "monitor",
    // The automatic event list, sent at startup and on every change.
    "auto_events",
    "monitor_picks",
    "monitor_circles",
    "mseed_loaded",
    "history",
    "station_qc",
    // Including a failed station-metadata fetch.
    "problem",
    // Other notices replace it as the last notice.
    "event",
];

/// The latest notice of each [`RETAINED`] kind, by its place there.
#[derive(Default)]
pub(crate) struct Retained([Option<Arc<Value>>; RETAINED.len()]);

impl Retained {
    fn slot(kind: &str) -> Option<usize> {
        RETAINED.iter().position(|retained| *retained == kind)
    }

    /// The latest notice of `kind`; `None` for a kind that is not retained.
    pub(crate) fn get(&self, kind: &str) -> Option<&Arc<Value>> {
        self.0[Self::slot(kind)?].as_ref()
    }

    /// Keeps `notice` as the latest of `kind`, if `kind` is retained.
    pub(crate) fn keep(&mut self, kind: &str, notice: Arc<Value>) {
        if let Some(slot) = Self::slot(kind) {
            self.0[slot] = Some(notice);
        }
    }

    /// Every notice kept, in [`RETAINED`] order.
    fn in_order(&self) -> Vec<Arc<Value>> {
        self.0.iter().flatten().cloned().collect()
    }

    /// Two threads may publish settings views into one shell at once (the
    /// `qn-shared` thread and a new window's first view), and likewise
    /// responses summaries. The retained one only moves forward: a notice
    /// of an older revision than the one kept is dropped, and so is one
    /// without a revision once one with a revision is kept. The same one is
    /// sent again, so a replay reaches a client that attached late.
    fn is_older(&self, kind: &str, notice: &Value) -> bool {
        let revision: fn(&Value) -> Option<u64> = match kind {
            "config" => config_revision,
            "responses" => responses_revision,
            _ => return false,
        };
        let held = self.get(kind).and_then(|held| revision(held));
        match (held, revision(notice)) {
            (Some(held), Some(new)) => new < held,
            (Some(_), None) => true,
            (None, _) => false,
        }
    }
}

/// Sends `notice` to `page` as JSON text; false when the page is gone.
pub(crate) fn send_notice(page: &Page, notice: &Value) -> bool {
    page.send(EngineMessage::Notice(notice.to_string()))
}

/// Stores `notice` for a later page and sends it to the page.
///
/// Every notice is stored and sent under the page's lock ([`Shell::page`]),
/// and a page registers and gets its replay under it too, so the replay and
/// the live notices reach the page as one ordered stream, and what the page
/// holds of each retained kind ends equal to what is stored. Sending never
/// blocks: it posts to the page's port. Nothing under the lock calls the
/// engine.
pub(crate) fn publish_notice(shell: &Shell, notice: impl Into<Arc<Value>>) {
    let notice = notice.into();
    let mut page = lock(&shell.page);
    let kind = notice.get("type").and_then(Value::as_str);
    if let Some(kind) = kind {
        let mut retained = lock(&shell.retained);
        if retained.is_older(kind, &notice) {
            return;
        }
        retained.keep(kind, Arc::clone(&notice));
    }
    // An alert is said once: a page that subscribes later must not raise it again.
    if kind != Some("monitor_alert") {
        *lock(&shell.last_notice) = Some(Arc::clone(&notice));
    }
    if page.is_some() {
        send(&mut page, EngineMessage::Notice(notice.to_string()));
    }
}

/// A `config` notice's `config.revision`.
fn config_revision(notice: &Value) -> Option<u64> {
    notice.get("config")?.get("revision")?.as_u64()
}

/// A `responses` notice's `revision`.
fn responses_revision(notice: &Value) -> Option<u64> {
    notice.get("revision")?.as_u64()
}

/// The `responses` notice: the summary of the response epochs in the store,
/// with the temporary epochs' counts, at `revision`: the sum of both stores'
/// revisions, which grows with a write to either (docs/STATE.md 3.5, P15).
pub(crate) fn responses_notice(summary: &ResponseInventorySummary, revision: u64) -> Value {
    json!({ "type": "responses", "summary": summary, "revision": revision })
}

/// Store changes that name the response table: an import, a download, a
/// delete or a clear, in any window or engine, or another process; in the
/// temporary store, an import, a delete, a clear or a save.
pub(crate) fn changes_responses(change: &StoreChange) -> bool {
    change.tables.iter().any(|table| table == RESPONSES_TABLE)
}

/// Publish the current responses summary into each of `shells`, retained.
/// They all hold the same shared state; the summary is read once.
pub(crate) fn publish_responses(shells: &[Arc<Shell>]) {
    let Some(first) = shells.first() else {
        return;
    };
    let (summary, revision) = first.shared.responses_summary_with_revision();
    let notice = Arc::new(responses_notice(&summary, revision));
    for shell in shells {
        publish_notice(shell, Arc::clone(&notice));
    }
}

/// The response epochs changed (docs/STATE.md R5, D18): every window gets
/// the new summary, and every engine fills its stations from the store
/// again, dropping what a deleted or replaced epoch had filled.
pub(crate) fn responses_changed(shells: &[Arc<Shell>]) {
    publish_responses(shells);
    for shell in shells {
        let _ = shell.send(EngineCommand::RefreshResponses {
            clear_missing: true,
        });
    }
}

/// The `config` notice: the settings view every window mirrors
/// (docs/STATE.md 3.5).
pub(crate) fn config_notice(view: &ConfigView) -> Value {
    json!({ "type": "config", "config": view })
}

/// Settings changes that send a `config` notice: any section but
/// `workspace` and `window`, which the view leaves out. Table changes (the
/// caches) send nothing.
pub(crate) fn sends_config(change: &StoreChange) -> bool {
    change
        .sections
        .iter()
        .any(|section| section != "workspace" && section != "window")
}

/// Publish the current settings view into each of `shells`, retained. They
/// all hold the same shared state; the view is read once.
pub(crate) fn publish_config(shells: &[Arc<Shell>]) {
    let Some(first) = shells.first() else {
        return;
    };
    match first.shared.config.view() {
        Ok(view) => {
            let notice = Arc::new(config_notice(&view));
            for shell in shells {
                publish_notice(shell, Arc::clone(&notice));
            }
        }
        Err(err) => log::warn!("settings: cannot read the settings view: {err}"),
    }
}

/// A change of the `time` section: the shared clock may need a new server.
pub(crate) fn changes_time(change: &StoreChange) -> bool {
    change.sections.iter().any(|section| section == "time")
}

/// The `qn-shared` thread (docs/STATE.md 3.2). It publishes the settings
/// view and the responses summary into every shell `targets` lists now,
/// retained for pages that subscribe later, and again after each change of
/// the settings or of the response table, saved or temporary
/// ([`responses_changed`]). One thread hears both stores, so the summaries
/// it publishes go out in the order it read them. A change of
/// `time.ntp_server`, from `set{time}` in any window or a restored backup,
/// also points the shared clock at the new server first
/// (docs/STATE.md D3, D15). `targets` holds its shells weakly and returns
/// `None` once their owner is gone; the thread then ends, as it does when
/// the store closes.
pub(crate) fn spawn_shared_forwarder<F>(shared: &SharedState, targets: F)
where
    F: Fn() -> Option<Vec<Arc<Shell>>> + Send + 'static,
{
    // Subscribed before the first view is read, so no change falls between.
    let changes = shared.config.subscribe();
    let temporary = shared.temporary_responses.store().subscribe();
    if let Some(shells) = targets() {
        publish_config(&shells);
        publish_responses(&shells);
    }
    thread::Builder::new()
        .name("qn-shared".into())
        .spawn(move || {
            loop {
                let (mut send, mut time, mut responses) = crossbeam_channel::select! {
                    recv(changes) -> change => {
                        let Ok(change) = change else { break };
                        (
                            sends_config(&change),
                            changes_time(&change),
                            changes_responses(&change),
                        )
                    }
                    recv(temporary) -> change => {
                        let Ok(change) = change else { break };
                        (false, false, changes_responses(&change))
                    }
                };
                // One view for a burst of commits, in either store.
                while let Ok(more) = changes.try_recv() {
                    send |= sends_config(&more);
                    time |= changes_time(&more);
                    responses |= changes_responses(&more);
                }
                while let Ok(more) = temporary.try_recv() {
                    responses |= changes_responses(&more);
                }
                if !(send || responses) {
                    continue;
                }
                let Some(shells) = targets() else {
                    break;
                };
                if time && let Some(first) = shells.first() {
                    // Every shell holds the same shared state and clock.
                    first.shared.follow_time_settings();
                }
                if send {
                    publish_config(&shells);
                }
                if responses {
                    responses_changed(&shells);
                }
            }
        })
        .expect("spawn shared-state forwarder");
}

/// The `qn-frames` thread: frames and notices from `shell`'s engine to its
/// page. Never joined: [`Shell::shutdown`] may run on it, when it holds the
/// last reference.
pub(crate) fn spawn_forwarder(shell: &Arc<Shell>) {
    let events = shell.engine.events();
    let shared = Arc::clone(shell);
    thread::Builder::new()
        .name("qn-frames".into())
        .spawn(move || {
            while let Ok(event) = events.recv() {
                if shared.stop.load(Ordering::Relaxed) {
                    break;
                }
                let beat = match &event {
                    EngineEvent::Stats(stats) => Some(stats.now),
                    _ => None,
                };
                if let Some(now) = beat {
                    lock(&shared.beat).saw(now);
                }
                match event {
                    EngineEvent::Frame(bytes) => publish_frame(&shared, bytes),
                    other => {
                        if let Some(notice) = notice_json(&shared, &other) {
                            let notice = Arc::new(notice);
                            if is_hub_wide(&notice) {
                                publish_hub_wide(&shared, &notice);
                            } else if is_mirrored(&notice) {
                                publish_notice(&shared, Arc::clone(&notice));
                                publish_mirrored(&shared, &notice);
                            } else {
                                publish_notice(&shared, notice);
                            }
                        }
                    }
                }
                // After the notice went out, which is how a page that is gone
                // shows.
                if let Some(now) = beat {
                    let hub = lock(&shared.hub).upgrade();
                    if let Some(hub) = hub.filter(|hub| Arc::ptr_eq(&hub.live, &shared)) {
                        hub.watch(now);
                    }
                }
            }
        })
        .expect("spawn frame forwarder");
}

/// Notice types the live engine owns for the whole app: its shell passes
/// them on to every manual window's shell (docs/STATE.md 3.2, D21): the
/// earthquake catalogue, and the data sources' connection status, which the
/// data-source settings show and edit from the desk too.
const MIRRORED: &[&str] = &["catalog", "sources", "status"];

/// Notice types every shell of the hub shows the same, whichever engine
/// sends them: `saved_events`, the listing of the one events folder every
/// engine saves to (docs/STATE.md 3.2). A save in a manual window updates
/// the main window's list too.
const HUB_WIDE: &[&str] = &["saved_events"];

fn is_hub_wide(notice: &Value) -> bool {
    notice
        .get("type")
        .and_then(Value::as_str)
        .is_some_and(|kind| HUB_WIDE.contains(&kind))
}

/// Publish `notice` into every shell of `source`'s hub, retained; into
/// `source` alone before it is listed in one.
fn publish_hub_wide(source: &Shell, notice: &Arc<Value>) {
    let hub = lock(&source.hub).upgrade();
    match hub {
        Some(hub) => {
            for shell in hub.shells() {
                publish_notice(&shell, Arc::clone(notice));
            }
        }
        None => publish_notice(source, Arc::clone(notice)),
    }
}

fn is_mirrored(notice: &Value) -> bool {
    notice
        .get("type")
        .and_then(Value::as_str)
        .is_some_and(|kind| MIRRORED.contains(&kind))
}

/// Publish `notice` into every shell `source` mirrors to, retained. The
/// list stays locked while it publishes, so a shell being added gets either
/// this notice or the retained one, never the older one last.
fn publish_mirrored(source: &Shell, notice: &Arc<Value>) {
    let mut mirrors = lock(&source.mirrors);
    mirrors.retain(|shell| shell.strong_count() > 0);
    for shell in mirrors.iter().filter_map(std::sync::Weak::upgrade) {
        publish_notice(&shell, Arc::clone(notice));
    }
}

/// Make `target` a mirror of `source`, and give it `source`'s retained
/// mirrored notices now (docs/STATE.md D21: a manual window shows the live
/// catalogue and the sources' status at once).
pub(crate) fn add_mirror(source: &Shell, target: &Arc<Shell>) {
    let mut mirrors = lock(&source.mirrors);
    mirrors.retain(|shell| shell.strong_count() > 0);
    mirrors.push(Arc::downgrade(target));
    for kind in MIRRORED {
        let retained = source.retained_notice(kind);
        if let Some(notice) = retained {
            publish_notice(target, notice);
        }
    }
}

/// Stop mirroring into `target`.
pub(crate) fn remove_mirror(source: &Shell, target: &Shell) {
    lock(&source.mirrors)
        .retain(|shell| shell.strong_count() > 0 && !std::ptr::eq(shell.as_ptr(), target));
}

/// The retained notices, in [`RETAINED`] order.
pub(crate) fn retained_notices(shell: &Shell) -> Vec<Arc<Value>> {
    lock(&shell.retained).in_order()
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;
    use qn_engine::{
        AutoEventItem, AutoMagnitude, AutoOrigin, CatalogItem, CatalogView, EventSession,
        EventSource, EventStatus, MonitorState, MonitorView, ReplayView, RowUpdate, SavedEvent,
        SavedEventsView, TeleseismItem,
    };
    use std::io::ErrorKind;
    use std::net::UdpSocket;
    use std::sync::mpsc;

    use std::sync::atomic::AtomicBool;
    use std::thread::JoinHandle;
    use std::time::{Duration, Instant};

    use qn_core::{Nslc, Phase};
    use qn_engine::{
        ClockSpec, DisplayOptions, Engine, EngineCommand, EngineConfig, HelicorderSpec, RowKind,
    };
    use qn_net::{NetClock, NetClockHandle};

    use crate::modes::Mode;

    /// Local SNTP responder. Replies echo the client's transmit timestamp, so
    /// the offset stays near zero and the test never leaves the machine.
    pub(crate) struct NtpProbe {
        pub(crate) addr: String,
        stop: Arc<AtomicBool>,
        join: Option<JoinHandle<()>>,
    }

    impl NtpProbe {
        pub(crate) fn spawn() -> Self {
            let sock = UdpSocket::bind("127.0.0.1:0").unwrap();
            sock.set_nonblocking(true).unwrap();
            let addr = sock.local_addr().unwrap().to_string();
            let stop = Arc::new(AtomicBool::new(false));
            let stop2 = Arc::clone(&stop);
            let join = thread::spawn(move || {
                let mut buf = [0u8; 128];
                while !stop2.load(Ordering::SeqCst) {
                    match sock.recv_from(&mut buf) {
                        Ok((n, src)) => {
                            if n >= 48 {
                                let mut packet = [0u8; 48];
                                packet[0] = 0x24;
                                packet[1] = 1;
                                packet[12..16].copy_from_slice(b"LOCL");
                                packet[24..32].copy_from_slice(&buf[40..48]);
                                packet[32..40].copy_from_slice(&buf[40..48]);
                                packet[40..48].copy_from_slice(&buf[40..48]);
                                let _ = sock.send_to(&packet, src);
                            }
                        }
                        Err(e)
                            if e.kind() == ErrorKind::WouldBlock
                                || e.kind() == ErrorKind::TimedOut =>
                        {
                            thread::sleep(Duration::from_millis(2));
                        }
                        Err(e) if e.kind() == ErrorKind::Interrupted => {}
                        Err(_) => break,
                    }
                }
            });
            Self {
                addr,
                stop,
                join: Some(join),
            }
        }
    }

    impl Drop for NtpProbe {
        fn drop(&mut self) {
            self.stop.store(true, Ordering::SeqCst);
            if let Some(thread) = self.join.take() {
                let _ = thread.join();
            }
        }
    }

    /// The shared state of a smoke shell: in memory, on the system clock.
    pub(crate) fn smoke_shared() -> Arc<SharedState> {
        SharedState::in_memory(ClockSpec::System).expect("in-memory settings store")
    }

    /// A shell that does not open SeedLink, on `handle`'s clock (the system
    /// clock when `None`) and its own in-memory store.
    pub(crate) fn shell_with(handle: Option<NetClockHandle>) -> Shell {
        let spec = handle.map_or(ClockSpec::System, ClockSpec::Running);
        shell_on(SharedState::in_memory(spec).expect("in-memory settings store"))
    }

    /// A shell on `shared` that does not open SeedLink. The catalogue points
    /// at a closed port so the actor's first fetch stays on the machine.
    pub(crate) fn shell_on(shared: Arc<SharedState>) -> Shell {
        let engine = Engine::spawn(
            EngineConfig {
                catalog_url: Some("http://127.0.0.1:1".into()),
                shared: Some(Arc::clone(&shared)),
                ..EngineConfig::default()
            },
            shared.clock(),
        );
        Shell::new(engine, shared)
    }

    fn auto_item() -> AutoEventItem {
        AutoEventItem {
            id: "20260928182045.10".into(),
            status: EventStatus::Final,
            revision: 5,
            created_at: 1_790_619_660.0,
            updated_at: 1_790_619_720.0,
            origin: AutoOrigin {
                time: 1_790_619_645.1,
                lat: 23.74,
                lon: 121.81,
                depth_km: f64::NAN,
                depth_fixed: false,
                depth_source: qn_core::DepthSource::Free,
                rms: None,
                quality: Some("B".into()),
            },
            magnitude: Some(AutoMagnitude {
                value: 5.1,
                mag_type: "ML".into(),
                lower_bound: false,
            }),
            picks: 34,
            stations: 23,
            place: None,
            path: Some("/tmp/events/auto/a.xml".into()),
        }
    }

    #[test]
    fn monitor_notices_have_the_client_shapes() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let view = MonitorView {
            state: MonitorState::NoData,
            busy: false,
            stations_live: 3,
            stations_total: 70,
            last_cycle_at: Some(10.0),
            cycle_ms: Some(250.0),
            lag_s: Some(12.5),
            picks_10m: 4,
            events_today: 1,
            error: None,
            replay: Some(ReplayView {
                t0: 1.0,
                t1: 2.0,
                now: 1.5,
            }),
            teleseisms: vec![TeleseismItem {
                id: 1,
                origin_time: 100.0,
                lat: 44.0,
                lon: 147.6,
                depth_km: 80.0,
                distance_km: 3270.0,
                n_stations: 6,
                rms_s: 0.5,
                p_at_network: Some(456.0),
                s_at_network: None,
                detected_at: 280.0,
                active_until: 1600.0,
            }],
        };
        let notice = notice_json(&shell, &EngineEvent::Monitor(view)).expect("monitor notice");
        assert_eq!(notice["type"], "monitor");
        let m = &notice["monitor"];
        assert_eq!(m["state"], "no_data");
        assert_eq!(m["busy"], false);
        assert_eq!(m["stations_live"], 3);
        assert_eq!(m["stations_total"], 70);
        assert_eq!(m["last_cycle_at"], 10.0);
        assert_eq!(m["cycle_ms"], 250.0);
        assert_eq!(m["lag_s"], 12.5);
        assert_eq!(m["picks_10m"], 4);
        assert_eq!(m["events_today"], 1);
        assert!(m["error"].is_null());
        assert_eq!(m["replay"], json!({"t0": 1.0, "t1": 2.0, "now": 1.5}));
        let tele = &m["teleseisms"][0];
        assert_eq!(tele["id"], 1);
        assert_eq!(tele["distance_km"], 3270.0);
        assert_eq!(tele["n_stations"], 6);
        assert_eq!(tele["p_at_network"], 456.0);
        assert!(tele["s_at_network"].is_null());
        assert_eq!(m.as_object().unwrap().len(), 12);
        publish_notice(&shell, notice.clone());
        assert_eq!(shell.retained_notice("monitor").as_deref(), Some(&notice));

        let list = notice_json(&shell, &EngineEvent::AutoEvents(vec![auto_item()]))
            .expect("auto events notice");
        assert_eq!(list["type"], "auto_events");
        let item = &list["items"][0];
        assert_eq!(item["id"], "20260928182045.10");
        assert_eq!(item["status"], "final");
        assert_eq!(item["revision"], 5);
        assert_eq!(item["origin"]["quality"], "B");
        assert!(item["origin"]["depth_km"].is_null(), "NaN arrives as null");
        assert!(item["origin"]["rms"].is_null());
        assert_eq!(
            item["magnitude"],
            json!({"value": 5.1, "type": "ML", "lower_bound": false})
        );
        assert_eq!(item["picks"], 34);
        assert_eq!(item["stations"], 23);
        assert!(item["place"].is_null());
        assert_eq!(item["path"], "/tmp/events/auto/a.xml");
        assert_eq!(item.as_object().unwrap().len(), 11);
        assert!(!list.to_string().contains("NaN"));
        publish_notice(&shell, list.clone());
        assert_eq!(shell.retained_notice("auto_events").as_deref(), Some(&list));

        // An alert goes out once and is never replayed to a late subscriber.
        let alert =
            notice_json(&shell, &EngineEvent::MonitorAlert(auto_item())).expect("alert notice");
        assert_eq!(alert["type"], "monitor_alert");
        assert_eq!(alert["event"], list["items"][0]);
        publish_notice(&shell, alert);
        assert_eq!(lock(&shell.last_notice).as_deref(), Some(&list));

        // Intensity map progress: stations read of the total, not retained.
        let progress = notice_json(
            &shell,
            &EngineEvent::IntensityProgress {
                id: 4,
                done: 2,
                total: 9,
            },
        )
        .expect("intensity progress notice");
        assert_eq!(
            progress,
            json!({"type": "intensity_progress", "id": 4, "done": 2, "total": 9})
        );
        assert!(shell.retained_notice("intensity_progress").is_none());

        // Live scan read-heads serialize cleanly and are transient (not retained).
        let scan = notice_json(
            &shell,
            &EngineEvent::MonitorScan(Some(qn_engine::MonitorScanView {
                t0: 100.0,
                t1: 200.0,
                rows: vec![qn_engine::ProgressRow {
                    station: "TW.YULB".into(),
                    state: qn_engine::RowState::Running,
                    t: Some(150.0),
                    error: None,
                }],
            })),
        )
        .expect("scan notice");
        assert_eq!(scan["type"], "monitor_scan");
        assert_eq!(scan["scan"]["t0"], 100.0);
        assert_eq!(scan["scan"]["rows"][0]["station"], "TW.YULB");
        assert_eq!(scan["scan"]["rows"][0]["t"], 150.0);
        let cleared = notice_json(&shell, &EngineEvent::MonitorScan(None)).expect("scan clear");
        assert_eq!(cleared["type"], "monitor_scan");
        assert!(cleared["scan"].is_null());

        // Auto-monitor P/S picks serialize cleanly and are retained for late subscribers.
        let picks = notice_json(
            &shell,
            &EngineEvent::MonitorPicks(vec![qn_engine::MonitorPickItem {
                id: "auto|TW.YULB..BHZ|P|150.000".into(),
                nslc: "TW.YULB..BHZ".into(),
                phase: "P".into(),
                time: 150.0,
                probability: Some(0.92),
                method: "auto".into(),
                auto_id: Some("20261213055907".into()),
            }]),
        )
        .expect("picks notice");
        assert_eq!(picks["type"], "monitor_picks");
        assert_eq!(picks["picks"][0]["phase"], "P");
        assert_eq!(picks["picks"][0]["auto_id"], "20261213055907");
        publish_notice(&shell, picks.clone());
        assert_eq!(
            shell.retained_notice("monitor_picks").as_deref(),
            Some(&picks)
        );

        // gdms-eq arrival location circles serialize cleanly and are retained.
        let circles = notice_json(
            &shell,
            &EngineEvent::MonitorCircles(Some(qn_engine::MonitorCirclesView {
                event_id: "20261213055907".into(),
                lat: 23.74,
                lon: 121.81,
                depth_km: 16.9,
                erh_km: Some(0.7),
                circles: vec![qn_engine::ArrivalCircleItem {
                    station: "TW.YULB".into(),
                    lat: 23.39,
                    lon: 121.30,
                    phase: "P".into(),
                    distance_km: 64.0,
                    residual: Some(0.12),
                    radius_km: 64.7,
                }],
                magnitude_stations: vec!["TW.YULB".into()],
            })),
        )
        .expect("circles notice");
        assert_eq!(circles["type"], "monitor_circles");
        assert_eq!(circles["circles"]["event_id"], "20261213055907");
        assert_eq!(
            circles["circles"]["magnitude_stations"],
            serde_json::json!(["TW.YULB"])
        );
        assert_eq!(circles["circles"]["circles"][0]["radius_km"], 64.7);
        publish_notice(&shell, circles.clone());
        assert_eq!(
            shell.retained_notice("monitor_circles").as_deref(),
            Some(&circles)
        );
        shell.shutdown();
    }

    #[test]
    fn saved_events_notice_is_retained_and_replayed() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let notice = notice_json(
            &shell,
            &EngineEvent::SavedEvents(SavedEventsView {
                dir: "/tmp/events".into(),
                items: vec![SavedEvent {
                    path: "20261108T135000Z_a.json".into(),
                    name: "20261108T135000Z_a".into(),
                    time: Some(10.0),
                    magnitude: None,
                    mag_type: None,
                    n_picks: 3,
                    located: false,
                    lat: None,
                    lon: None,
                    source: Some(EventSource::auto("20261108135000.00")),
                }],
            }),
        )
        .expect("saved events notice");
        assert_eq!(notice["type"], "saved_events");
        assert_eq!(notice["dir"], "/tmp/events");
        assert_eq!(notice["items"][0]["path"], "20261108T135000Z_a.json");
        assert_eq!(notice["items"][0]["n_picks"], 3);
        assert!(notice["items"][0]["magnitude"].is_null());
        assert_eq!(notice["items"][0]["located"], false);
        assert!(notice["items"][0]["lat"].is_null());
        // The automatic event it reviews, as the live window matches it.
        assert_eq!(
            notice["items"][0]["source"],
            json!({"kind": "auto", "id": "20261108135000.00"})
        );
        publish_notice(&shell, notice.clone());
        assert_eq!(
            shell.retained_notice("saved_events").as_deref(),
            Some(&notice)
        );
        shell.shutdown();
    }

    #[test]
    fn catalog_notice_is_type_catalog() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let notice = notice_json(
            &shell,
            &EngineEvent::Catalog(CatalogView {
                state: "ready".into(),
                items: vec![CatalogItem {
                    id: "a".into(),
                    time: 10.0,
                    lat: 23.0,
                    lon: 121.0,
                    depth_km: None,
                    magnitude: None,
                    mag_type: None,
                    place: String::new(),
                }],
                fetched_at: None,
                message: None,
            }),
        )
        .expect("catalog notice");
        assert_eq!(notice["type"], "catalog");
        assert!(notice["catalog"]["items"][0]["depth_km"].is_null());
        assert!(notice["catalog"]["items"][0]["magnitude"].is_null());
        assert!(notice["catalog"]["items"][0]["mag_type"].is_null());
        assert!(!notice.to_string().contains("NaN"));
        shell.shutdown();
    }

    #[test]
    fn event_notice_carries_the_read_head_rows() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let mut session = EventSession::default();
        session.set_scope(Some(qn_engine::Scope {
            t0: 100.0,
            t1: 250.0,
            channels: vec![
                Nslc::new("TW", "NACB", "", "BHZ"),
                Nslc::new("TW", "SSLB", "", "BHZ"),
            ],
        }));
        session.mark_pending("picking");
        session.set_progress("picking", 0, 2);
        session.start_rows();
        session.update_row("TW.NACB", RowUpdate::ReadTo(130.0));
        session.update_row("TW.SSLB", RowUpdate::Failed("no data".into()));
        let notice = notice_json(&shell, &EngineEvent::EventChanged(Box::new(session.view())))
            .expect("event notice");
        assert_eq!(notice["type"], "event");
        assert_eq!(
            notice["event"]["progress"]["rows"],
            json!([
                {"station": "TW.NACB", "state": "running", "t": 130.0, "error": null},
                {"station": "TW.SSLB", "state": "failed", "t": null, "error": "no data"},
            ])
        );
        assert_eq!(notice["event"]["auto_id"], Value::Null);
        session.add_auto("20261108135028.15", Default::default());
        let notice = notice_json(&shell, &EngineEvent::EventChanged(Box::new(session.view())))
            .expect("event notice");
        assert_eq!(notice["event"]["auto_id"], "20261108135028.15");
        shell.shutdown();
    }

    /// The workspace half of `EventView` in `client.ts`: picks with ids and
    /// their event, every event, the current id, the unassociated count.
    #[test]
    fn event_notice_carries_the_workspace() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let mut session = EventSession::default();
        session.place(Nslc::new("TW", "NACB", "", "BHZ"), Phase::P, 100.0);
        session.place(Nslc::new("TW", "SSLB", "", "BHZ"), Phase::S, 104.0);
        session.unassociate_pick("p2");
        let second = session.new_event();
        let notice = notice_json(&shell, &EngineEvent::EventChanged(Box::new(session.view())))
            .expect("event notice");
        let event = &notice["event"];
        assert_eq!(event["current_id"], second.as_str());
        assert_eq!(event["unassociated"], 1);
        assert_eq!(event["picks"], json!([]));
        assert_eq!(
            event["other_picks"][0],
            json!({
                "id": "p1",
                "event_id": "e1",
                "nslc": "TW.NACB..BHZ",
                "phase": "P",
                "time": 100.0,
                "uncertainty": 0.05,
                "weight": 0,
                "polarity": "unknown",
                "source": "Manual",
                "method": "manual",
                "probability": null,
            })
        );
        assert_eq!(event["other_picks"][1]["event_id"], Value::Null);
        assert_eq!(
            event["events"],
            json!([
                {
                    "id": "e1", "number": 1, "time": 100.0, "lat": null, "lon": null,
                    "depth_km": null, "depth_fixed": false, "depth_source": "free", "magnitude": null, "quality": null, "n_picks": 1,
                    "n_stations": 1, "located": false, "origin_stale": false, "dirty": true,
                    "edited": true, "unreliable": false, "reference": null, "auto_id": null, "path": null,
                },
                {
                    "id": second, "number": 2, "time": null, "lat": null, "lon": null,
                    "depth_km": null, "depth_fixed": false, "depth_source": "free", "magnitude": null, "quality": null, "n_picks": 0,
                    "n_stations": 0, "located": false, "origin_stale": false, "dirty": false,
                    "edited": false, "unreliable": false, "reference": null, "auto_id": null, "path": null,
                },
            ])
        );
        assert!(event["rejected"].is_null() && event["associated"].is_null());
        shell.shutdown();
    }

    #[test]
    fn set_helicorder_parses() {
        let spec: HelicorderSpec = serde_json::from_value(json!({
            "id": "heli",
            "nslc": {"net": "TW", "sta": "NACB", "loc": "", "cha": "BHZ"},
            "line_s": 600.0,
            "lines": 24,
            "end": null,
            "px_width": 800.0,
            "display": {"utc_offset_secs": 28800}
        }))
        .unwrap();
        assert_eq!(
            spec,
            HelicorderSpec {
                id: "heli".into(),
                nslc: Nslc::new("TW", "NACB", "", "BHZ"),
                line_s: 600.0,
                lines: 24,
                end: None,
                px_width: 800.0,
                display: DisplayOptions {
                    utc_offset_secs: 28_800,
                    ..DisplayOptions::default()
                },
                kind: RowKind::Wave,
                spectro_window_s: None,
            }
        );
        assert!(matches!(
            EngineCommand::SetHelicorder(spec),
            EngineCommand::SetHelicorder(_)
        ));
    }

    #[test]
    fn ntp_json_includes_the_server_in_use() {
        let smoke = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        assert_eq!(
            ntp_json(&smoke),
            json!({"synced": false, "offset_s": 0.0, "server": ""})
        );
        smoke.shutdown();

        let probe = NtpProbe::spawn();
        let handle = NetClock::spawn(probe.addr.clone(), Duration::from_secs(3_600));
        let clock = Arc::clone(&handle.clock);
        let shell = shell_with(Some(handle));
        let started = Instant::now();
        while started.elapsed() < Duration::from_secs(3) && !clock.status().synced {
            thread::sleep(Duration::from_millis(10));
        }
        assert!(clock.status().synced, "{:?}", clock.status());
        let ntp = ntp_json(&shell);
        assert_eq!(ntp["synced"].as_bool(), Some(true));
        assert!(ntp["offset_s"].as_f64().is_some());
        assert_eq!(ntp["server"].as_str(), Some(probe.addr.as_str()));
        let mut keys: Vec<_> = ntp
            .as_object()
            .expect("ntp object")
            .keys()
            .map(String::as_str)
            .collect();
        keys.sort_unstable();
        assert_eq!(keys, ["offset_s", "server", "synced"]);
        shell.shutdown();
    }

    /// A page that hands the test every message.
    pub(crate) fn message_channel() -> (Page, mpsc::Receiver<EngineMessage>) {
        let (tx, rx) = mpsc::channel();
        (Page::new(move |message| tx.send(message).is_ok()), rx)
    }

    /// The frames among what a page has been sent.
    pub(crate) fn frames_of(rx: &mpsc::Receiver<EngineMessage>) -> Vec<Vec<u8>> {
        rx.try_iter()
            .filter_map(|message| match message {
                EngineMessage::Frame(bytes) => Some(bytes),
                EngineMessage::Notice(_) => None,
            })
            .collect()
    }

    #[test]
    fn the_engines_analyze_viewport_never_reaches_the_page() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let (page, rx) = message_channel();
        shell.subscribe(page);
        let hidden = empty_frame(ANALYZE_VIEWPORT);
        let shown = empty_frame("main");
        publish_frame(&shell, hidden);
        publish_frame(&shell, shown.clone());
        assert_eq!(frames_of(&rx), std::slice::from_ref(&shown));
        assert_eq!(
            lock(&shell.frames).latest.iter().collect::<Vec<_>>(),
            [(&"main".to_owned(), &shown)]
        );
        shell.shutdown();
    }

    /// Every viewport of the engine is on the one page: a page that
    /// subscribes later gets the latest frame of each, until it is removed.
    #[test]
    fn a_later_page_gets_the_latest_frame_of_every_open_viewport() {
        let shell = shell_with(None);
        for viewport in ["main", "helicorder", "main"] {
            publish_frame(&shell, empty_frame(viewport));
        }
        let (page, rx) = message_channel();
        shell.subscribe(page);
        assert_eq!(
            frames_of(&rx),
            [empty_frame("helicorder"), empty_frame("main")]
        );
        shell.remove_viewport("helicorder".into()).expect("remove");
        let (page, rx) = message_channel();
        shell.subscribe(page);
        assert_eq!(frames_of(&rx), [empty_frame("main")]);
        shell.shutdown();
    }

    /// A frame of `viewport` without rows.
    pub(crate) fn empty_frame(viewport: &str) -> Vec<u8> {
        empty_frame_at(viewport, 0.0)
    }

    /// [`empty_frame`] made when the engine's clock said `now`.
    pub(crate) fn empty_frame_at(viewport: &str, now: f64) -> Vec<u8> {
        let meta = qn_engine::FrameMeta {
            viewport: viewport.into(),
            now,
            t0: 0.0,
            t1: 1.0,
            dt: 1.0,
            k0: 0,
            rows: Vec::new(),
            ticks: Vec::new(),
            helicorder: None,
        };
        qn_engine::encode_frame(&meta, &[]).expect("frame")
    }

    /// A two-line helicorder frame for `helicorder-1`; row `i` is left out
    /// (`kept`) when `kept[i]`.
    fn heli_frame(kept: [bool; 2], samples: [[f32; 2]; 2]) -> Vec<u8> {
        let rows = (0..2)
            .map(|i| qn_engine::RowMeta {
                label: format!("line {i}"),
                rate: 20.0,
                y_min: -1.0,
                y_max: 1.0,
                latency_s: None,
                mode: "columns".into(),
                count: if kept[i] { 0 } else { 1 },
                coverage: Vec::new(),
                picks: Vec::new(),
                arrivals: Vec::new(),
                grid: None,
                xy: None,
                kept: kept[i],
            })
            .collect();
        let meta = qn_engine::FrameMeta {
            viewport: "helicorder-1".into(),
            now: 700.0,
            t0: 0.0,
            t1: 300.0,
            dt: 300.0,
            k0: 0,
            rows,
            ticks: Vec::new(),
            helicorder: Some(qn_engine::HelicorderMeta {
                line_s: 300.0,
                lines: vec![300.0, 600.0],
                now_line: Some(1),
                now_offset_s: Some(100.0),
                half: 1.0,
            }),
        };
        let payload: Vec<f32> = (0..2)
            .filter(|i| !kept[*i])
            .flat_map(|i| samples[i])
            .collect();
        qn_engine::encode_frame(&meta, &payload).expect("frame")
    }

    #[test]
    fn a_page_gets_kept_helicorder_lines_but_a_later_page_gets_them_whole() {
        let shell = shell_with(None);
        let (page, rx) = message_channel();
        shell.subscribe(page);
        let first = heli_frame([false, false], [[1.0, 2.0], [3.0, f32::NAN]]);
        let next = heli_frame([true, false], [[1.0, 2.0], [3.0, 4.0]]);
        publish_frame(&shell, first.clone());
        publish_frame(&shell, next.clone());
        assert_eq!(frames_of(&rx), [first, next]);
        let whole = heli_frame([false, false], [[1.0, 2.0], [3.0, 4.0]]);
        assert_eq!(lock(&shell.frames).latest.get("helicorder-1"), Some(&whole));
        // The replay to a page that subscribes now is the whole frame.
        let (later, rx) = message_channel();
        shell.subscribe(later);
        assert_eq!(frames_of(&rx), [whole]);
        shell.shutdown();
    }

    /// A main-window frame with one spectrogram row of three columns of two
    /// bins: the whole grid, a patch of `(first column, columns)`, or none.
    fn spectro_frame(patch: Option<(i64, u32)>, values: &[f32]) -> Vec<u8> {
        spectro_frame_at(700.0, patch, values)
    }

    /// [`spectro_frame`] made when the engine's clock said `now`.
    pub(crate) fn spectro_frame_at(now: f64, patch: Option<(i64, u32)>, values: &[f32]) -> Vec<u8> {
        let has_payload = !values.is_empty();
        let row = qn_engine::RowMeta {
            label: "TW.NACB..BHZ".into(),
            rate: 20.0,
            y_min: 0.0,
            y_max: 80.0,
            latency_s: None,
            mode: "spectrogram".into(),
            count: values.len() / 2,
            coverage: Vec::new(),
            picks: Vec::new(),
            arrivals: Vec::new(),
            grid: Some(qn_engine::GridMeta {
                k0: 5,
                dt: 1.0,
                cols: 3,
                bins: 2,
                f_min: 0.0,
                f_max: 10.0,
                f_nyq: None,
                db_min: 0.0,
                db_max: 80.0,
                has_payload,
                patch_k0: patch.map(|(k0, _)| k0),
                patch_cols: patch.map(|(_, cols)| cols),
                freq_ticks: Vec::new(),
            }),
            xy: None,
            kept: false,
        };
        let meta = qn_engine::FrameMeta {
            viewport: "main".into(),
            now,
            t0: 0.0,
            t1: 300.0,
            dt: 1.0,
            k0: 0,
            rows: vec![row],
            ticks: Vec::new(),
            helicorder: None,
        };
        qn_engine::encode_frame(&meta, values).expect("frame")
    }

    #[test]
    fn a_page_gets_spectrogram_patches_but_a_later_page_gets_the_whole_grid() {
        let shell = shell_with(None);
        let (page, rx) = message_channel();
        shell.subscribe(page);
        let first = spectro_frame(None, &[1.0, 2.0, 3.0, 4.0, f32::NAN, f32::NAN]);
        let withheld = spectro_frame(None, &[]);
        let patch = spectro_frame(Some((7, 1)), &[5.0, 6.0]);
        for frame in [&first, &withheld, &patch] {
            publish_frame(&shell, frame.clone());
        }
        assert_eq!(frames_of(&rx), [first, withheld, patch]);
        let whole = spectro_frame(None, &[1.0, 2.0, 3.0, 4.0, 5.0, 6.0]);
        let (later, rx) = message_channel();
        shell.subscribe(later);
        assert_eq!(frames_of(&rx), [whole]);
        shell.shutdown();
    }

    /// A page that hands the test its notices.
    pub(crate) fn page_channel() -> (Page, mpsc::Receiver<Value>) {
        let (tx, rx) = mpsc::channel();
        let page = Page::new(move |message| match message {
            EngineMessage::Notice(text) => tx
                .send(serde_json::from_str(&text).expect("valid JSON"))
                .is_ok(),
            EngineMessage::Frame(_) => true,
        });
        (page, rx)
    }

    #[test]
    fn the_page_and_what_is_kept_get_the_same_notice() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        let (page, rx) = page_channel();
        *lock(&shell.page) = Some(page);

        let monitor = json!({"type": "monitor", "monitor": {"state": "running", "rows": [1, 2]}});
        publish_notice(&shell, monitor.clone());
        assert_eq!(rx.try_recv().ok(), Some(monitor.clone()));
        assert_eq!(shell.retained_notice("monitor").as_deref(), Some(&monitor));
        assert_eq!(lock(&shell.last_notice).as_deref(), Some(&monitor));

        let alert = json!({"type": "monitor_alert", "event": {"id": "a"}});
        publish_notice(&shell, alert.clone());
        assert_eq!(rx.try_recv().ok(), Some(alert));
        assert_eq!(
            lock(&shell.last_notice).as_deref(),
            Some(&monitor),
            "an alert is not replayed"
        );

        // The page went away: it is let go, and later notices are kept.
        drop(rx);
        let stats = json!({"type": "stats", "packets_per_s": 2.0});
        publish_notice(&shell, stats.clone());
        assert!(lock(&shell.page).is_none());
        assert_eq!(lock(&shell.last_notice).as_deref(), Some(&stats));
        assert_eq!(shell.retained_notice("monitor").as_deref(), Some(&monitor));
        shell.shutdown();
    }

    /// The order a page that subscribes gets the retained notices in, one
    /// of each of the 16 kinds, whatever order they were published in.
    const REPLAY_ORDER: [&str; 16] = [
        "config",
        "responses",
        "status",
        "sources",
        "stations",
        "catalog",
        "saved_events",
        "monitor",
        "auto_events",
        "monitor_picks",
        "monitor_circles",
        "mseed_loaded",
        "history",
        "station_qc",
        "problem",
        "event",
    ];

    fn kind_of(notice: &Value) -> String {
        notice["type"].as_str().unwrap_or_default().to_owned()
    }

    #[test]
    fn every_retained_kind_is_replayed_once_in_a_fixed_order() {
        let shell = Shell::start(Mode::Smoke, smoke_shared(), None, None);
        // Published newest-first, with kinds that are not retained between.
        for (n, kind) in REPLAY_ORDER.iter().rev().enumerate() {
            publish_notice(&shell, json!({"type": kind, "n": n}));
            publish_notice(&shell, json!({"type": "data_changed", "n": n}));
        }
        // A second of each kind replaces the first.
        for (n, kind) in REPLAY_ORDER.iter().enumerate() {
            publish_notice(&shell, json!({"type": kind, "n": 100 + n}));
        }
        publish_notice(&shell, json!({"type": "coverage_changed"}));
        publish_notice(&shell, json!({"type": "monitor_alert", "event": {}}));
        let stats = json!({"type": "stats", "packets_per_s": 1.0});
        publish_notice(&shell, stats.clone());

        let replayed: Vec<Value> = retained_notices(&shell)
            .iter()
            .map(|notice| Value::clone(notice))
            .collect();
        let kinds: Vec<String> = replayed.iter().map(kind_of).collect();
        assert_eq!(kinds, REPLAY_ORDER);
        for (n, notice) in replayed.iter().enumerate() {
            assert_eq!(notice["n"], 100 + n, "{notice}");
        }

        // A page that subscribes gets them in that order, then the last notice.
        let (page, rx) = page_channel();
        shell.subscribe(page);
        let got: Vec<Value> = rx.try_iter().collect();
        let mut want = replayed;
        want.push(stats);
        assert_eq!(got, want);
        shell.shutdown();
    }

    /// A notice published while a page subscribes, after the replay was
    /// read and before it is sent, reaches the page after the whole replay:
    /// the page ends with the newest value of each kind, the one stored.
    #[test]
    fn a_publish_during_a_subscription_never_leaves_the_page_older() {
        let shell = Arc::new(Shell::start(Mode::Smoke, smoke_shared(), None, None));
        let config = |revision: u64| json!({"type": "config", "config": {"revision": revision}});
        let stations = |n: u64| json!({"type": "stations", "stations": [n]});
        publish_notice(&shell, config(1));
        publish_notice(&shell, stations(1));

        let (joined_tx, joined_rx) = mpsc::channel();
        let publisher = Arc::clone(&shell);
        *lock(&shell.subscribe_hook) = Some(Box::new(move || {
            let (done_tx, done_rx) = mpsc::channel();
            let thread = thread::spawn(move || {
                publish_notice(&publisher, config(2));
                publish_notice(&publisher, stations(2));
                let _sent = done_tx.send(());
            });
            // Unless the subscription holds it back, the publish lands here,
            // between the replay being read and being sent.
            let _landed = done_rx.recv_timeout(Duration::from_millis(500));
            let _sent = joined_tx.send(thread);
        }));
        let (page, rx) = page_channel();
        shell.subscribe(page);
        joined_rx
            .recv()
            .expect("the hook ran")
            .join()
            .expect("the publisher finished");

        let got: Vec<Value> = rx.try_iter().collect();
        let kinds: Vec<String> = got.iter().map(kind_of).collect();
        let last_of = |kind: &str| got.iter().rev().find(|n| n["type"] == kind).cloned();
        assert_eq!(last_of("config"), Some(config(2)), "{kinds:?}");
        assert_eq!(last_of("stations"), Some(stations(2)), "{kinds:?}");
        assert_eq!(shell.retained_notice("config").as_deref(), Some(&config(2)));
        // The replay first, whole: the retained kinds, then the last notice.
        assert_eq!(kinds[..3], ["config", "stations", "stations"], "{got:?}");
        assert_eq!(got[0], config(1));
        shell.shutdown();
    }
}
