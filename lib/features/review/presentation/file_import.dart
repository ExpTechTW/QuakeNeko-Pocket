/// The 檔案 side of the review desk's 資料 tab.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/review/domain/wave_files.dart';

/// Where an import stands.
enum FileImportStep {
  /// Nothing goes on.
  idle,

  /// The system's picker is open.
  picking,

  /// The engine reads the files.
  reading,
}

/// Picks waveform files, or takes dropped ones, and hands them to the engine of
/// one desk.
///
/// The engine takes the paths at once and tells later: the loaded files as one
/// notice, and a problem for each file it cannot read. It reads one import
/// after the other, so what it tells is about the oldest it has not finished.
final class FileImport extends ChangeNotifier {
  /// For the desk [_scope].
  FileImport(this._scope) {
    _notices = _scope.session.notices.listen(_onNotice);
  }

  final WindowScope _scope;
  late final StreamSubscription<Notice> _notices;
  final List<_Import> _imports = [];
  bool _picking = false;
  List<String> _problems = const [];
  Object? _pickerError;
  bool _disposed = false;

  /// Where it stands.
  FileImportStep get step => _picking
      ? FileImportStep.picking
      : _imports.isEmpty
      ? FileImportStep.idle
      : FileImportStep.reading;

  /// Why the files of the last import could not be read, in the engine's
  /// words, a line for each.
  List<String> get problems => _problems;

  /// Why the picker did not open for the last import; null when it did.
  Object? get pickerError => _pickerError;

  /// Asks for files with [pick] and loads them: beside the loaded ones when
  /// [append], else in their place.
  Future<void> run(WaveFilePicker pick, {required bool append}) async {
    if (step != FileImportStep.idle) return;
    _picking = true;
    notifyListeners();
    var paths = const <String>[];
    try {
      paths = await pick();
      _pickerError = null;
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the file picker did not open');
      _pickerError = error;
    }
    if (_disposed) return;
    _picking = false;
    notifyListeners();
    if (paths.isNotEmpty) unawaited(load(paths, append: append));
  }

  /// Loads the files at [paths], as [run] does with the picked ones. Completes
  /// when the engine needs them no more: it has read them, or the desk closed.
  Future<void> load(List<String> paths, {required bool append}) async {
    if (_disposed) return;
    final import = _Import(waveFileNames(paths));
    _imports.add(import);
    _problems = const [];
    _pickerError = null;
    notifyListeners();
    try {
      await _scope.window.importMseedPaths(paths, append: append);
      // An empty folder is nothing to tell about.
      if (import.unread == 0) _end(import);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the waveform files were not imported');
      _problems = List.unmodifiable([
        ..._problems,
        error is EngineCommandException ? error.message : '$error',
      ]);
      _end(import);
    }
    return import.done.future;
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_notices.cancel());
    for (final import in _imports.toList()) {
      _end(import);
    }
    super.dispose();
  }

  void _onNotice(Notice notice) {
    final import = _imports.firstOrNull;
    if (import == null) return;
    switch (notice) {
      case MseedLoadedNotice():
        _end(import);
      case ProblemNotice(:final message) when aboutFile(message, import.names):
        _problems = List.unmodifiable([..._problems, message]);
        import.unread -= 1;
        // With no file left to read there is no notice of loaded ones.
        import.unread > 0 ? notifyListeners() : _end(import);
      case _:
    }
  }

  void _end(_Import import) {
    if (!_imports.remove(import)) return;
    import.done.complete();
    if (!_disposed) notifyListeners();
  }
}

/// Files the engine was given and has not finished.
final class _Import {
  _Import(this.names) : unread = names.length;

  /// What they are called.
  final List<String> names;

  /// How many it has not refused.
  int unread;

  /// Completes when the engine is through with them.
  final Completer<void> done = Completer<void>();
}
