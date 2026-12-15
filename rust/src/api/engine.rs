/// Crate version baked in at compile time. `#[frb(sync)]` so Dart receives a
/// `String` rather than a `Future`: the value does not wait on anything.
#[flutter_rust_bridge::frb(sync)]
pub fn bridge_version() -> String {
    env!("CARGO_PKG_VERSION").to_owned()
}

/// Installed by `RustLib.init` before any other call.
#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}
