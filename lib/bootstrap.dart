/// Initializes logging, orientation, and settings, then launches the app.
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quakeneko_pocket/app/app.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/bridge/api/engine.dart';
import 'package:quakeneko_pocket/core/engine/bridge/frb_generated.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/engine/rust_engine_hub.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/realtime/app_time.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:sqlite_async/sqlite_async.dart';

/// Set by `tool/run.sh` and `tool/run.ps1`, which is how the app is started.
///
/// Any value counts, deliberately. `bool.fromEnvironment` reads only the exact
/// string `true` and answers `false` to everything else — including `1`, which
/// is what a script can pass without meaning to.
const bool _launchedByTool = String.fromEnvironment('QNP_RUN_SH') != '';

/// Refuses to start a debug build that was not launched by the run script.
///
/// A release build is produced without this define and must not be blocked.
/// A bare `flutter run` resolves whatever SDK the shell cached, and
/// `mise exec -- flutter run` still leaves the log uncoloured — colour is
/// added by the pipe in `tool/run.sh` (`tool/internal/colorize_logs.sh`).
void _refuseUnlessLaunchedByTool() {
  if (!kDebugMode || _launchedByTool) return;
  const message =
      'QuakeNeko Pocket must be started through its run script.\n'
      '\n'
      '  macOS / Linux    tool/run.sh -d <device>\n'
      '  Windows          tool\\run.ps1 -d <device>\n'
      '\n'
      'Use tool/run.sh (or tool\\run.ps1 on Windows). '
      '`flutter run` and `mise exec -- flutter run` both start it, and both\n'
      "are wrong in ways nothing tells you about: the first builds against\n"
      "whatever SDK your shell's PATH cached rather than the one mise.toml\n"
      'pins, and neither colours the log — that is added by the pipe the\n'
      'script provides, not by the app.';
  Log.error(message);
  exit(1);
}

/// Opens the settings database, or a session-only store when it cannot.
Future<SettingsStore> _openSettings() async {
  try {
    final directory = await getApplicationSupportDirectory();
    final db = SqliteDatabase(
      path: '${directory.path}/quakeneko_pocket.db',
      options: const SqliteOptions(synchronous: SqliteSynchronous.full),
    );
    return await SettingsStore.open(db);
  } catch (error, stackTrace) {
    Log.handle(error, stackTrace, 'settings database unavailable');
    return SettingsStore.inMemory();
  }
}

/// Starts the engine, which opens the saved sources and the monitor by itself.
///
/// What cannot be made again goes where the system keeps it and backs it up:
/// the settings store under application support, and saved events under
/// documents, where the user can reach them. Caches and logs go under the
/// caches directory, which the system may empty. On Android the last two are
/// the same split.
Future<EngineHub> _openEngine() async {
  final support = await getApplicationSupportDirectory();
  final documents = await getApplicationDocumentsDirectory();
  final cache = await getApplicationCacheDirectory();
  return RustEngineHub.open(
    dataDir: '${support.path}/engine',
    cacheDir: '${cache.path}/engine',
    eventsDir: '${documents.path}/events',
    logDir: '${cache.path}/logs',
  );
}

/// Puts the app's warnings and errors into the engine's log, as the desktop
/// does with those of its web view. That log hides secrets when it is shown
/// and shared; what is sent is masked already, because it is also a file.
void _forwardLog(EngineWindow engine) => Log.forwardTo(
  (level, message) => unawaited(
    // A failure here must not be logged: it would be sent here again.
    engine
        .frontendLog(level, maskSecrets(message))
        .then<void>((_) {}, onError: (Object _) {}),
  ),
);

/// Wires process-wide services and runs [QnpApp].
Future<void> bootstrap() async {
  // First statement, and it has to stay first — see [Log.startClock].
  Log.startClock();
  WidgetsFlutterBinding.ensureInitialized();
  Log.installErrorHandlers();
  Log.info('QuakeNeko Pocket starting up');
  _refuseUnlessLaunchedByTool();
  // Phones honour this. Android 16 and later may ignore it on large screens;
  // the home page stacks vertically when the window is taller than it is wide.
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  // Offset zero and unsynced until a stats notice updates it. An engine that
  // never starts keeps this same source; nothing here pretends it synced.
  final time = EngineTimeSource();
  AppTime.install(time);
  final settings = await _openSettings();
  // The library is loaded here, and only here. Widget tests inject an
  // EngineInfo and an EngineHub and never reach this call.
  var engine = const EngineInfo(bridgeVersion: '', engineVersion: '');
  EngineHub hub = const UnavailableEngineHub();
  try {
    await RustLib.init();
    engine = EngineInfo(
      bridgeVersion: bridgeVersion(),
      engineVersion: engineVersion(),
    );
    hub = await _openEngine();
    _forwardLog(hub.live);
  } catch (error, stackTrace) {
    // The app still runs, and says that the engine is missing.
    Log.handle(error, stackTrace, 'engine unavailable');
  }
  runApp(
    QnpApp(
      deps: SharedDeps(
        settings: settings,
        engine: engine,
        hub: hub,
        time: time,
      ),
    ),
  );
}
