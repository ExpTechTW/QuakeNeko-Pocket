/// What the app knows about the Rust bridge after it has started.
///
/// Built in `bootstrap` from the bridge's own version string. Widget tests
/// construct one of these directly and never load the native library.
library;

/// The bridge crate's identity, read once at startup.
final class EngineInfo {
  /// [bridgeVersion] is the crate version compiled into the library.
  const EngineInfo({required this.bridgeVersion});

  /// `CARGO_PKG_VERSION` of `qnp_bridge`.
  final String bridgeVersion;
}
