/// Crate version baked in at compile time. `#[frb(sync)]` so Dart receives a
/// `String` rather than a `Future`: the value does not wait on anything.
#[flutter_rust_bridge::frb(sync)]
pub fn bridge_version() -> String {
    env!("CARGO_PKG_VERSION").to_owned()
}

/// `qn-engine`'s package version. Read once at startup, same as
/// [`bridge_version`].
#[flutter_rust_bridge::frb(sync)]
pub fn engine_version() -> String {
    qn_engine::version().to_owned()
}

/// Starts an offline engine, reads one `inspect()`, and drops the handle so
/// the threads shut down.
///
/// Not `sync`: flutter_rust_bridge runs it on a worker thread. The app does
/// not call this at startup; it exists so the linker keeps the engine and so
/// a host test can see that `spawn` actually runs.
///
/// Offline skips catalogue polling and the auto-monitor. SeedLink starts only
/// after `Connect`, which this function never sends. The clock is
/// [`qn_engine::ManualClock`], so `qn_net`'s SNTP client is never constructed.
/// `EngineConfig` has no switch for that clock.
pub fn engine_self_test(data_dir: String) -> String {
    let root = std::path::PathBuf::from(&data_dir);
    let config = qn_engine::EngineConfig {
        offline: true,
        data_dir: Some(root.clone()),
        events_dir: Some(root.join("events")),
        auto_build_tables3d: false,
        workers: 1,
        ..qn_engine::EngineConfig::default()
    };
    let clock = std::sync::Arc::new(qn_engine::ManualClock::new(0.0));
    let handle = qn_engine::Engine::spawn(config, clock);
    let summary = match handle.inspect() {
        Ok(view) => format!("ok: now={}", view.now),
        Err(err) => format!("error: {err}"),
    };
    drop(handle);
    summary
}

/// Installed by `RustLib.init` before any other call.
#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}

#[cfg(test)]
mod tests {
    use super::{engine_self_test, engine_version};

    #[test]
    fn engine_version_matches_qn_engine() {
        let version = engine_version();
        assert!(!version.is_empty());
        assert_eq!(version, qn_engine::version());
    }

    #[test]
    fn engine_self_test_on_a_temp_dir_is_ok() {
        let dir = std::env::temp_dir().join(format!("qnp-engine-self-test-{}", std::process::id()));
        std::fs::create_dir_all(&dir).expect("temp dir");
        let summary = engine_self_test(dir.display().to_string());
        let _ = std::fs::remove_dir_all(&dir);
        assert!(summary.starts_with("ok:"), "self test failed: {summary}");
    }
}
