/// The shared infrastructure the app shell is built on.
///
/// Assembled once in `bootstrap` and handed to [coreProviders].
library;

import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Process-wide dependencies: settings, the engine versions, the session,
/// and the clock.
class SharedDeps {
  /// Assembles the shared dependencies.
  const SharedDeps({
    required this.settings,
    required this.engine,
    required this.client,
    required this.time,
  });

  /// Persistence for locale and theme.
  final SettingsStore settings;

  /// Bridge and engine versions, read once during startup.
  final EngineInfo engine;

  /// The running session, or [UnavailableEngineClient] when it did not start.
  final EngineClient client;

  /// Clock corrected by the engine's NTP offset. Offset zero until a stats
  /// notice arrives, including when [client] is [UnavailableEngineClient].
  final EngineTimeSource time;
}
