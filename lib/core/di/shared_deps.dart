/// The shared infrastructure the app shell is built on.
///
/// Assembled once in `bootstrap` and handed to [coreProviders].
library;

import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Process-wide dependencies: settings, the engine versions, the engines,
/// and the clock.
class SharedDeps {
  /// Assembles the shared dependencies.
  const SharedDeps({
    required this.settings,
    required this.engine,
    required this.hub,
    required this.time,
  });

  /// The app's own settings. The engine keeps the ones it has.
  final SettingsStore settings;

  /// Bridge and engine versions, read once during startup.
  final EngineInfo engine;

  /// The running engines, or [UnavailableEngineHub] when they did not start.
  final EngineHub hub;

  /// Clock corrected by the engine's NTP offset. Offset zero until a stats
  /// notice arrives, including when [hub] is [UnavailableEngineHub].
  final EngineTimeSource time;
}
