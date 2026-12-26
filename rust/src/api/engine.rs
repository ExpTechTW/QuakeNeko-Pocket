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

/// Installed by `RustLib.init` before any other call.
///
/// Not `setup_default_user_utils`: that also installs a console logger, and
/// the process has one logger only. `src/logging.rs` installs it when the
/// hub opens, with the console behind it.
#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_backtrace();
}

#[cfg(test)]
mod tests {
    use super::engine_version;

    #[test]
    fn engine_version_matches_qn_engine() {
        let version = engine_version();
        assert!(!version.is_empty());
        assert_eq!(version, qn_engine::version());
    }
}
