/// Initializes logging, orientation, and settings, then launches the app.
library;

import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quakeneko_pocket/app/app.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/bridge/api/engine.dart';
import 'package:quakeneko_pocket/core/engine/bridge/frb_generated.dart';
import 'package:quakeneko_pocket/core/engine/bridge/api/session.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/engine/rust_engine_client.dart';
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

/// Spawns one session. Does not connect a source.
///
/// The data directory is under application support and the events directory
/// is under documents, matching the desktop's split of cache and saved files.
Future<EngineClient> _startSession() async {
  final support = await getApplicationSupportDirectory();
  final documents = await getApplicationDocumentsDirectory();
  final data = Directory('${support.path}/engine');
  final events = Directory('${documents.path}/events');
  await data.create(recursive: true);
  await events.create(recursive: true);
  final session = await EngineSession.start(
    dataDir: data.path,
    eventsDir: events.path,
    offline: false,
  );
  return RustEngineClient(session);
}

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
  // EngineInfo and an EngineClient and never reach this call.
  EngineInfo engine;
  try {
    await RustLib.init();
    engine = EngineInfo(
      bridgeVersion: bridgeVersion(),
      engineVersion: engineVersion(),
    );
  } catch (error, stackTrace) {
    Log.handle(error, stackTrace, 'engine library unavailable');
    engine = const EngineInfo(bridgeVersion: '', engineVersion: '');
    runApp(
      QnpApp(
        deps: SharedDeps(
          settings: settings,
          engine: engine,
          client: const UnavailableEngineClient(),
          time: time,
        ),
      ),
    );
    return;
  }
  final EngineClient client;
  try {
    client = await _startSession();
  } catch (error, stackTrace) {
    Log.handle(error, stackTrace, 'engine unavailable');
    return runApp(
      QnpApp(
        deps: SharedDeps(
          settings: settings,
          engine: engine,
          client: const UnavailableEngineClient(),
          time: time,
        ),
      ),
    );
  }
  runApp(
    QnpApp(
      deps: SharedDeps(
        settings: settings,
        engine: engine,
        client: client,
        time: time,
      ),
    ),
  );
}
