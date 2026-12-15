/// App-wide providers.
library;

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Providers for the dependencies in [deps].
///
/// [SettingsStore] notifies, so a [ChangeNotifierProvider] is what lets the
/// shell rebuild when locale or theme changes.
List<SingleChildWidget> coreProviders(SharedDeps deps) => [
  ChangeNotifierProvider<SettingsStore>.value(value: deps.settings),
];
