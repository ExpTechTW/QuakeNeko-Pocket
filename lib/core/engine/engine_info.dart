/// What the app knows about the Rust bridge after it has started.
///
/// Built in `bootstrap` from the two version strings. Widget tests construct
/// one of these directly and never load the native library.
library;

/// Versions read once at startup. The settings' About section shows them.
final class EngineInfo {
  /// [bridgeVersion] is `qnp_bridge`. [engineVersion] is `qn-engine`.
  const EngineInfo({required this.bridgeVersion, required this.engineVersion});

  /// `CARGO_PKG_VERSION` of `qnp_bridge`.
  final String bridgeVersion;

  /// `qn_engine::version()`.
  final String engineVersion;
}
