//! One engine, one pump, one subscriber.
//!
//! The desktop shell keeps a channel per window, replays the last frame and
//! the retained notices when a window subscribes, and routes a helicorder
//! frame to the window whose label matches its viewport. Pocket has a single
//! subscriber, so none of that cache is kept: each event is forwarded once,
//! as it arrives. Frames whose viewport id is [`qn_engine::SCOPE_VIEWPORT`]
//! (`analyze`) are the engine's own fetch window and are dropped, as the
//! desktop shell drops them before they reach a page.
//!
//! [`EngineSession::messages`] replaces any pump already running. The previous
//! sink stops receiving. When the current sink rejects an item (the Dart
//! subscription was cancelled), the pump thread exits. A later call starts
//! another one.

use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex};
use std::thread::{self, JoinHandle};
use std::time::Duration;

use anyhow::{anyhow, Context, Result};
use qn_engine::{
    frame_viewport_id, DataSourceConfig, Engine, EngineClock, EngineCommand, EngineConfig,
    EngineEvent, EngineHandle, HelicorderSpec, LinkPhase, ManualClock, SourceConfig, ViewportSpec,
    SCOPE_VIEWPORT,
};
use qn_net::{NetClock, NetClockHandle, DEFAULT_SYNC_INTERVAL, EXPTECH_NTP, FALLBACK_NTP};
use serde_json::{json, Value};

use crate::frb_generated::StreamSink;

/// One item on the session stream. `Frame` is a QNFR blob (`encode_frame`).
/// `Notice` is the JSON object `notice_json` would hand the desktop page.
#[derive(Debug)]
pub enum EngineMessage {
    Frame(Vec<u8>),
    Notice(String),
}

/// A running engine and the thread that reads its event channel.
///
/// `#[frb(opaque)]`: Dart holds the session and calls methods on it. The
/// event channel has one consumer. A second reader would steal events.
#[flutter_rust_bridge::frb(opaque)]
pub struct EngineSession {
    engine: EngineHandle,
    clock: Mutex<Option<LiveClock>>,
    pump: Mutex<Option<Pump>>,
}

enum LiveClock {
    /// SNTP on the desktop's default servers (`EXPTECH_NTP`, then `FALLBACK_NTP`).
    Network(NetClockHandle),
    /// No sockets. The engine clock is the system time captured at start.
    Manual,
}

struct Pump {
    stop: Arc<AtomicBool>,
    join: Option<JoinHandle<()>>,
}

impl EngineSession {
    /// Spawns the engine. Does not connect a source.
    ///
    /// `offline` is the engine's offline flag. The clock is separate: `false`
    /// starts [`qn_net::NetClock`] the way the desktop's normal mode does;
    /// `true` uses [`ManualClock`] set to the current system time, so the
    /// SNTP thread is never started.
    pub fn start(data_dir: String, events_dir: String, offline: bool) -> Result<Self> {
        let data = PathBuf::from(&data_dir);
        let events = PathBuf::from(&events_dir);
        std::fs::create_dir_all(&data).with_context(|| format!("create {}", data.display()))?;
        std::fs::create_dir_all(&events).with_context(|| format!("create {}", events.display()))?;

        let (live, clock) = if offline {
            let now = qn_core::time::now();
            let clock: Arc<dyn EngineClock> = Arc::new(ManualClock::new(now));
            (LiveClock::Manual, clock)
        } else {
            let handle = NetClock::spawn_with_fallbacks(
                EXPTECH_NTP,
                [FALLBACK_NTP.to_string()],
                DEFAULT_SYNC_INTERVAL,
            );
            let shared = Arc::clone(&handle.clock);
            let clock: Arc<dyn EngineClock> = shared;
            (LiveClock::Network(handle), clock)
        };
        let config = EngineConfig {
            data_dir: Some(data),
            events_dir: Some(events),
            offline,
            // The product shell turns this on. `EngineConfig::default` leaves
            // it off for unit tests.
            auto_build_tables3d: true,
            ..EngineConfig::default()
        };
        let engine = Engine::spawn(config, clock);
        Ok(Self {
            engine,
            clock: Mutex::new(Some(live)),
            pump: Mutex::new(None),
        })
    }

    /// Reads `EngineHandle::events` on one thread and pushes frames and
    /// notices into `sink`.
    ///
    /// A second call stops the pump that is already running and starts one
    /// for this sink. The two calls do not read the channel at the same time:
    /// a cloned `Receiver` would compete for events.
    pub fn messages(&self, sink: StreamSink<EngineMessage>) -> Result<()> {
        // `SseEncode` for [`EngineMessage`] is written into `frb_generated`
        // by codegen. `cargo expand` sets `frb_expand` and runs before that
        // impl exists, so this call is not type-checked on that pass.
        #[cfg(not(frb_expand))]
        return self.spawn_pump(Box::new(move |message| sink.add(message).is_ok()));
        #[cfg(frb_expand)]
        {
            let _ = sink;
            Ok(())
        }
    }

    /// JSON object in the desktop `ViewportSpec` shape.
    pub fn set_viewport(&self, spec_json: String) -> Result<()> {
        self.send_cmd(viewport_command(&spec_json)?)
    }

    /// JSON object in the desktop `HelicorderSpec` shape.
    pub fn set_helicorder(&self, spec_json: String) -> Result<()> {
        self.send_cmd(helicorder_command(&spec_json)?)
    }

    /// Drops the viewport or helicorder with this id.
    pub fn remove_viewport(&self, id: String) -> Result<()> {
        self.send_cmd(EngineCommand::RemoveViewport(id))
    }

    /// `EngineCommand::Connect(SourceConfig::taiwan())`, the desktop `connect`.
    pub fn connect_default(&self) -> Result<()> {
        self.send_cmd(EngineCommand::Connect(SourceConfig::taiwan()))
    }

    /// JSON array of desktop `DataSourceConfig` objects.
    /// `refresh` selects `ReconnectSources` instead of `ConnectSources`.
    pub fn connect_sources(&self, sources_json: String, refresh: bool) -> Result<()> {
        self.send_cmd(sources_command(&sources_json, refresh)?)
    }

    /// `NET.STA.LOC.CHA` strings. An empty list is a no-op, as on the desktop.
    /// An unparsable code is an error and nothing is sent.
    pub fn subscribe_channels(&self, nslcs: Vec<String>) -> Result<()> {
        self.send_channels(nslcs, true)
    }

    /// Same coding as [`Self::subscribe_channels`].
    pub fn unsubscribe_channels(&self, nslcs: Vec<String>) -> Result<()> {
        self.send_channels(nslcs, false)
    }

    /// Substring search of streams the connected servers have advertised.
    pub fn search_available_streams(&self, query: String, limit: u32) -> Result<Vec<String>> {
        self.engine
            .search_available_streams(query, limit as usize)
            .map(|list| list.into_iter().map(|nslc| nslc.to_string()).collect())
            .map_err(anyhow::Error::msg)
    }

    /// JSON array of `AvailableServerStation`, the desktop list serialized.
    pub fn list_available_stations(&self) -> Result<String> {
        let stations = self
            .engine
            .list_available_stations()
            .map_err(anyhow::Error::msg)?;
        Ok(serde_json::to_string(&stations)?)
    }

    /// Drops every source.
    pub fn disconnect(&self) -> Result<()> {
        self.send_cmd(EngineCommand::Disconnect)
    }

    /// Stops the pump, tells the engine to shut down, and stops SNTP.
    /// A second call does nothing further.
    pub fn shutdown(&self) {
        self.stop_pump();
        self.engine.shutdown();
        let _clock = self.clock_lock().take();
    }

    fn send_channels(&self, nslcs: Vec<String>, subscribe: bool) -> Result<()> {
        let parsed = parse_channels(&nslcs)?;
        if parsed.is_empty() {
            return Ok(());
        }
        let cmd = if subscribe {
            EngineCommand::Subscribe(parsed)
        } else {
            EngineCommand::Unsubscribe(parsed)
        };
        self.send_cmd(cmd)
    }

    fn send_cmd(&self, cmd: EngineCommand) -> Result<()> {
        self.engine
            .send(cmd)
            .map_err(|err| anyhow!(err.to_string()))
    }

    fn spawn_pump(&self, mut emit: Box<dyn FnMut(EngineMessage) -> bool + Send>) -> Result<()> {
        self.stop_pump();
        let stop = Arc::new(AtomicBool::new(false));
        let stop_flag = Arc::clone(&stop);
        let rx = self.engine.events();
        let ntp = self.ntp_clock();
        let join = thread::Builder::new()
            .name("qnp-pump".into())
            .spawn(move || {
                while !stop_flag.load(Ordering::Relaxed) {
                    match rx.recv_timeout(Duration::from_millis(200)) {
                        Ok(event) => {
                            if let Some(message) = message_for(event, ntp.as_deref())
                                && !emit(message)
                            {
                                break;
                            }
                        }
                        Err(err) if err.is_timeout() => {}
                        Err(_) => break,
                    }
                }
            })
            .context("spawn engine pump")?;
        *self.pump_lock() = Some(Pump {
            stop,
            join: Some(join),
        });
        Ok(())
    }

    fn stop_pump(&self) {
        let pump = self.pump_lock().take();
        if let Some(mut pump) = pump {
            pump.stop.store(true, Ordering::SeqCst);
            if let Some(join) = pump.join.take() {
                let _ = join.join();
            }
        }
    }

    fn ntp_clock(&self) -> Option<Arc<NetClock>> {
        match self.clock_lock().as_ref() {
            Some(LiveClock::Network(handle)) => Some(Arc::clone(&handle.clock)),
            _ => None,
        }
    }

    fn clock_lock(&self) -> std::sync::MutexGuard<'_, Option<LiveClock>> {
        self.clock.lock().unwrap_or_else(|err| err.into_inner())
    }

    fn pump_lock(&self) -> std::sync::MutexGuard<'_, Option<Pump>> {
        self.pump.lock().unwrap_or_else(|err| err.into_inner())
    }
}

impl Drop for EngineSession {
    fn drop(&mut self) {
        self.shutdown();
    }
}

fn viewport_command(spec_json: &str) -> Result<EngineCommand> {
    let spec: ViewportSpec = serde_json::from_str(spec_json).context("viewport spec")?;
    Ok(EngineCommand::SetViewport(spec))
}

fn helicorder_command(spec_json: &str) -> Result<EngineCommand> {
    let spec: HelicorderSpec = serde_json::from_str(spec_json).context("helicorder spec")?;
    Ok(EngineCommand::SetHelicorder(spec))
}

fn sources_command(sources_json: &str, refresh: bool) -> Result<EngineCommand> {
    let sources: Vec<DataSourceConfig> =
        serde_json::from_str(sources_json).context("data sources")?;
    Ok(if refresh {
        EngineCommand::ReconnectSources(sources)
    } else {
        EngineCommand::ConnectSources(sources)
    })
}

fn parse_channels(nslcs: &[String]) -> Result<Vec<qn_core::Nslc>> {
    let mut parsed = Vec::with_capacity(nslcs.len());
    for raw in nslcs {
        let nslc =
            qn_core::Nslc::parse(raw).ok_or_else(|| anyhow!("invalid channel code {raw:?}"))?;
        parsed.push(nslc);
    }
    Ok(parsed)
}

/// Desktop `notice_json`, without the per-window caches.
///
/// The only shell state it read was the NTP handle. That is `clock` here.
/// `None` is the desktop's answer when the shell has no SNTP thread: synced
/// false, offset 0, empty server.
fn notice_json(clock: Option<&NetClock>, event: &EngineEvent) -> Option<Value> {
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
            "ntp": ntp_json(clock),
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
    }
}

fn ntp_json(clock: Option<&NetClock>) -> Value {
    match clock {
        Some(clock) => {
            let status = clock.status();
            json!({
                "synced": status.synced,
                "offset_s": status.offset_s,
                "server": status.server,
            })
        }
        None => json!({
            "synced": false,
            "offset_s": 0.0,
            "server": "",
        }),
    }
}

fn phase_name(phase: LinkPhase) -> &'static str {
    match phase {
        LinkPhase::Connecting => "connecting",
        LinkPhase::Connected => "connected",
        LinkPhase::Reconnecting => "reconnecting",
        LinkPhase::Error => "error",
        LinkPhase::Disconnected => "disconnected",
    }
}

fn message_for(event: EngineEvent, clock: Option<&NetClock>) -> Option<EngineMessage> {
    if let EngineEvent::Frame(bytes) = event {
        if frame_viewport_id(&bytes).as_deref() == Some(SCOPE_VIEWPORT) {
            return None;
        }
        return Some(EngineMessage::Frame(bytes));
    }
    let value = notice_json(clock, &event)?;
    Some(EngineMessage::Notice(value.to_string()))
}

#[cfg(test)]
mod tests {
    use std::time::Instant;

    use qn_engine::{
        decode_frame, encode_frame, taiwan_bhz, FrameMeta, LinkPhase, LinkStats, RowKind, RowMeta,
        RowSpec, TimeWindow, ViewportSpec, SCOPE_VIEWPORT,
    };
    use serde_json::Value;

    use super::{
        message_for, parse_channels, sources_command, viewport_command, EngineMessage,
        EngineSession,
    };

    fn notice(event: qn_engine::EngineEvent) -> Value {
        match message_for(event, None) {
            Some(EngineMessage::Notice(text)) => serde_json::from_str(&text).unwrap(),
            other => panic!("expected a notice, got {other:?}"),
        }
    }

    fn tiny_frame(viewport: &str) -> Vec<u8> {
        let meta = FrameMeta {
            viewport: viewport.to_string(),
            now: 1.0,
            t0: 0.0,
            t1: 1.0,
            dt: 1.0,
            k0: 0,
            rows: vec![RowMeta {
                label: "IU.TATO.00.BHZ".into(),
                rate: 1.0,
                y_min: -1.0,
                y_max: 1.0,
                latency_s: None,
                mode: "columns".into(),
                count: 0,
                coverage: Vec::new(),
                picks: Vec::new(),
                arrivals: Vec::new(),
                grid: None,
                xy: None,
            }],
            ticks: Vec::new(),
            helicorder: None,
        };
        encode_frame(&meta, &[]).expect("empty frame")
    }

    #[test]
    fn viewport_json_round_trip_and_rejects_garbage() {
        let spec = ViewportSpec {
            id: "wave".into(),
            rows: vec![RowSpec::new(
                qn_core::Nslc::parse("IU.TATO.00.BHZ").unwrap(),
                RowKind::Wave,
            )],
            window: TimeWindow::Live { span_s: 60.0 },
            px_width: 800.0,
            display: qn_engine::DisplayOptions {
                utc_offset_secs: 28800,
                ..qn_engine::DisplayOptions::default()
            },
        };
        let json = serde_json::to_string(&spec).unwrap();
        let qn_engine::EngineCommand::SetViewport(parsed) = viewport_command(&json).unwrap() else {
            panic!("not a viewport command");
        };
        assert_eq!(parsed, spec);
        assert!(viewport_command("{").is_err());
        assert!(viewport_command(r#"{"id":"wave"}"#).is_err());
    }

    #[test]
    fn sources_json_and_channel_codes() {
        let ok = sources_command(r#"[{"name":"EarthScope"}]"#, false).unwrap();
        assert!(matches!(ok, qn_engine::EngineCommand::ConnectSources(_)));
        let refresh = sources_command(r#"[{"name":"EarthScope"}]"#, true).unwrap();
        assert!(matches!(
            refresh,
            qn_engine::EngineCommand::ReconnectSources(_)
        ));
        assert!(sources_command("[", false).is_err());
        assert!(sources_command("[{}]", false).is_err());

        let parsed = parse_channels(&["IU.TATO.00.BHZ".into()]).unwrap();
        assert_eq!(parsed[0].to_string(), "IU.TATO.00.BHZ");
        assert!(parse_channels(&["not-a-code".into()]).is_err());
        assert!(parse_channels(&[]).unwrap().is_empty());
    }

    #[test]
    fn notices_keep_the_desktop_type_names() {
        let status = notice(qn_engine::EngineEvent::Status {
            source: "EarthScope".into(),
            phase: LinkPhase::Connected,
            detail: "8 streams".into(),
        });
        assert_eq!(status["type"], "status");
        assert_eq!(status["phase"], "connected");
        assert_eq!(status["source"], "EarthScope");

        let problem = notice(qn_engine::EngineEvent::Problem {
            message: "seedlink down".into(),
        });
        assert_eq!(problem["type"], "problem");
        assert_eq!(problem["message"], "seedlink down");

        let coverage = notice(qn_engine::EngineEvent::CoverageChanged);
        assert_eq!(coverage["type"], "coverage_changed");

        let stats = notice(qn_engine::EngineEvent::Stats(LinkStats {
            packets_per_s: 1.5,
            latency: Vec::new(),
            median_latency_s: None,
            now: 10.0,
        }));
        assert_eq!(stats["type"], "stats");
        assert_eq!(stats["now"], 10.0);
        assert_eq!(stats["ntp"]["synced"], false);
        assert_eq!(stats["ntp"]["server"], "");
    }

    #[test]
    fn pump_filter_drops_the_analyze_viewport() {
        let dropped = message_for(
            qn_engine::EngineEvent::Frame(tiny_frame(SCOPE_VIEWPORT)),
            None,
        );
        assert!(dropped.is_none());
        match message_for(qn_engine::EngineEvent::Frame(tiny_frame("wave")), None) {
            Some(EngineMessage::Frame(bytes)) => {
                let (meta, _) = decode_frame(&bytes).unwrap();
                assert_eq!(meta.viewport, "wave");
                assert_eq!(meta.rows.len(), 1);
            }
            other => panic!("expected a frame, got {other:?}"),
        }
    }

    #[test]
    fn offline_start_shuts_down_twice() {
        let dir = std::env::temp_dir().join(format!("qnp-session-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let session = EngineSession::start(
            dir.display().to_string(),
            dir.join("events").display().to_string(),
            true,
        )
        .expect("offline session");
        session.shutdown();
        session.shutdown();
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// EarthScope SeedLink plus the ExpTech NTP server. Not part of `cargo test`
    /// without `--ignored`.
    #[test]
    #[ignore = "needs a network connection to EarthScope SeedLink"]
    fn live_waveform_frame() {
        let dir = std::env::temp_dir().join(format!(
            "qnp-session-live-{}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .map(|d| d.as_nanos())
                .unwrap_or(0)
        ));
        let session = EngineSession::start(
            dir.display().to_string(),
            dir.join("events").display().to_string(),
            false,
        )
        .expect("online session");
        let (tx, rx) = std::sync::mpsc::channel();
        session
            .spawn_pump(Box::new(move |message| {
                let _ = tx.send(message);
                true
            }))
            .unwrap();

        // First of `taiwan_bhz`: the desktop's default eight vertical rows
        // (`TW.KMNB..BHZ` … `IU.TATO.00.BHZ`).
        //
        // `connect_default` is `SourceConfig::taiwan()`, which leaves
        // `discover_pending` set. The data socket stays closed until
        // `INFO STREAMS` returns, and that listing did not finish inside
        // the 30s budget (phase stayed `Connecting`, zero samples). One
        // explicit stream on the same EarthScope host skips discovery, so
        // the wait below is the live packets.
        let nslc = taiwan_bhz().into_iter().next().expect("taiwan BHZ");
        let source = qn_engine::DataSourceConfig {
            id: "earthscope-tw".into(),
            name: "EarthScope".into(),
            protocol: qn_engine::SourceProtocol::Seedlink,
            enabled: true,
            endpoint: qn_net::DEFAULT_SEEDLINK.into(),
            fdsn: String::new(),
            discover_taiwan: false,
            filter: String::new(),
            poll_secs: 10,
            use_seedlink: true,
            use_fdsn: false,
            streams: vec![nslc.clone()],
        };
        let spec = ViewportSpec {
            id: "wave".into(),
            rows: vec![RowSpec::new(nslc.clone(), RowKind::Wave)],
            window: TimeWindow::Live { span_s: 60.0 },
            px_width: 800.0,
            display: qn_engine::DisplayOptions::default(),
        };
        session
            .connect_sources(serde_json::to_string(&vec![source]).unwrap(), false)
            .expect("connect");
        session
            .subscribe_channels(vec![nslc.to_string()])
            .expect("subscribe");
        session
            .set_viewport(serde_json::to_string(&spec).unwrap())
            .expect("viewport");

        let started = Instant::now();
        let deadline = started + std::time::Duration::from_secs(30);
        let mut frames = 0u32;
        let mut rows = 0usize;
        let mut samples = 0usize;
        while Instant::now() < deadline {
            let remain = deadline.saturating_duration_since(Instant::now());
            match rx.recv_timeout(remain.min(std::time::Duration::from_secs(1))) {
                Ok(EngineMessage::Frame(bytes)) => {
                    frames += 1;
                    let (meta, payload) = decode_frame(&bytes).expect("QNFR");
                    // The first paint can be an empty row, before SeedLink
                    // has delivered a packet. Wait for a row that carries samples.
                    if meta.rows.is_empty() || payload.is_empty() {
                        continue;
                    }
                    rows = meta.rows.len();
                    samples = payload.len();
                    break;
                }
                Ok(EngineMessage::Notice(_)) => {}
                Err(std::sync::mpsc::RecvTimeoutError::Timeout) => {}
                Err(std::sync::mpsc::RecvTimeoutError::Disconnected) => break,
            }
        }
        let elapsed = started.elapsed().as_secs_f64();
        let phase = session.engine.inspect().map(|info| info.phase);
        eprintln!(
            "live frame: count={frames} rows={rows} samples={samples} elapsed={elapsed:.1}s phase={phase:?}"
        );
        session.shutdown();
        let _ = std::fs::remove_dir_all(&dir);
        assert!(
            frames >= 1 && rows >= 1 && samples >= 1,
            "frames={frames} rows={rows} samples={samples} elapsed={elapsed:.1}s phase={phase:?}"
        );
    }
}
