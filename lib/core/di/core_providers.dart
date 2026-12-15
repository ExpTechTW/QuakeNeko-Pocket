/// App-wide providers.
library;

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Providers for the dependencies in [deps].
///
/// [SettingsStore] notifies, so a [ChangeNotifierProvider] is what lets the
/// shell rebuild when locale or theme changes. [EngineInfo] and
/// [EngineClient] do not change after startup. [EngineTimeSource] is that
/// same object for the process; a stats notice moves its offset.
List<SingleChildWidget> coreProviders(SharedDeps deps) => [
  ChangeNotifierProvider<SettingsStore>.value(value: deps.settings),
  Provider<EngineInfo>.value(value: deps.engine),
  Provider<EngineClient>.value(value: deps.client),
  Provider<EngineTimeSource>.value(value: deps.time),
];
