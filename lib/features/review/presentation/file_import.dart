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

/// Picks waveform files and hands them to the engine of one desk.
///
/// The engine takes the paths at once and tells later: the loaded files as one
/// notice, and a problem for each file it cannot read.
final class FileImport extends ChangeNotifier {
  /// For the desk [_scope].
  FileImport(this._scope) {
    _notices = _scope.session.notices.listen(_onNotice);
  }

  final WindowScope _scope;
  late final StreamSubscription<Notice> _notices;
  FileImportStep _step = FileImportStep.idle;
  Set<String> _waiting = const {};
  List<String> _problems = const [];
  Object? _pickerError;
  bool _disposed = false;

  /// Where it stands.
  FileImportStep get step => _step;

  /// Why the files of the last import could not be read, in the engine's
  /// words, a line for each.
  List<String> get problems => _problems;

  /// Why the picker, or the engine, did not take the last import; null when it
  /// did.
  Object? get pickerError => _pickerError;

  /// Asks for files with [pick] and loads them: beside the loaded ones when
  /// [append], else in their place.
  Future<void> run(WaveFilePicker pick, {required bool append}) async {
    if (_step != FileImportStep.idle) return;
    _set(FileImportStep.picking);
    try {
      final paths = await pick();
      if (_disposed) return;
      if (paths.isEmpty) return _set(FileImportStep.idle);
      _problems = const [];
      _pickerError = null;
      _waiting = {for (final path in paths) fileName(path)};
      _set(FileImportStep.reading);
      await _scope.window.importMseedPaths(paths, append: append);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the waveform files were not imported');
      if (_disposed) return;
      _pickerError = error is EngineCommandException ? error.message : error;
      _set(FileImportStep.idle);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_notices.cancel());
    super.dispose();
  }

  void _onNotice(Notice notice) {
    if (_step != FileImportStep.reading) return;
    switch (notice) {
      case MseedLoadedNotice():
        _set(FileImportStep.idle);
      case ProblemNotice(:final message) when aboutFile(message, _waiting):
        _problems = List.unmodifiable([..._problems, message]);
        // With no file left to read there is no notice of loaded ones.
        _set(
          _problems.length < _waiting.length
              ? FileImportStep.reading
              : FileImportStep.idle,
        );
      case _:
    }
  }

  void _set(FileImportStep step) {
    _step = step;
    notifyListeners();
  }
}
