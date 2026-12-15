/// The shared infrastructure the app shell is built on.
///
/// Assembled once in `bootstrap` and handed to [coreProviders].
library;

import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Process-wide dependencies: [SettingsStore] and [EngineInfo].
class SharedDeps {
  /// Assembles the shared dependencies.
  const SharedDeps({required this.settings, required this.engine});

  /// Persistence for locale and theme.
  final SettingsStore settings;

  /// Bridge and engine versions, read once during startup.
  final EngineInfo engine;
}
