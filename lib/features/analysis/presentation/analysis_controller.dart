/// Asks the engine to analyse one channel, and again when that is due.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';

/// The engine's text of [error].
String engineErrorText(Object error) =>
    error is EngineCommandException ? error.message : '$error';

/// The analysis of one channel over one window.
///
/// It runs at once, after every change of its choices, and when the response
/// library changed: an import is usually made because this analysis missed a
/// response. A report stays until the next one is there.
class AnalysisController extends ChangeNotifier {
  /// The analysis of [nslc] from [t0] to [t1], epoch seconds, or of everything
  /// the engine holds of it.
  AnalysisController({
    required this.engine,
    required this.nslc,
    required this.responses,
    double? t0,
    double? t1,
  }) : viewport = t0 != null && t1 != null && t1 > t0
           ? (t0: t0, t1: t1)
           : null {
    _overViewport = viewport != null;
    _seen = responses.value?.summary;
    responses.addListener(_onResponses);
    unawaited(run());
  }

  /// The window's engine.
  final EngineWindow engine;

  /// The channel asked for; the engine finds the other two.
  final String nslc;

  /// The response library, as the settings mirror has it.
  final ValueListenable<ResponsesState?> responses;

  /// The time the row showed when the page was opened.
  final ({double t0, double t1})? viewport;

  late bool _overViewport;
  CalibrationMode _calibration = CalibrationMode.auto;
  ResponseInventorySummary? _seen;
  ChannelAnalysisReport? _report;
  String? _error;
  int _latest = 0;
  bool _loading = false;
  bool _disposed = false;

  /// Whether only [viewport] is analysed, and not the whole buffer.
  bool get overViewport => _overViewport;

  /// Where the responses come from.
  CalibrationMode get calibration => _calibration;

  /// Whether the engine is at work.
  bool get loading => _loading;

  /// Why the last run failed.
  String? get error => _error;

  /// The last report.
  ChannelAnalysisReport? get report => _report;

  /// Analyses [viewport] only, or everything.
  void setOverViewport({required bool only}) {
    if (viewport == null || only == _overViewport) return;
    _overViewport = only;
    unawaited(run());
  }

  /// Takes the responses from [mode].
  void setCalibration(CalibrationMode mode) {
    if (mode == _calibration) return;
    _calibration = mode;
    unawaited(run());
  }

  /// Runs the analysis. Only the answer to the newest request counts: the
  /// engine may answer an older one later.
  Future<void> run() async {
    final request = ++_latest;
    _loading = true;
    _error = null;
    notifyListeners();
    final range = _overViewport ? viewport : null;
    ChannelAnalysisReport? report;
    String? error;
    try {
      report = ChannelAnalysisReport.fromJson(
        await engine.analyzeChannel(
          nslc,
          t0: range?.t0,
          t1: range?.t1,
          calibration: _calibration.wire,
        ),
      );
    } on Object catch (failure) {
      error = engineErrorText(failure);
    }
    if (_disposed || request != _latest) return;
    _loading = false;
    _error = error;
    if (report != null) _report = report;
    notifyListeners();
  }

  void _onResponses() {
    final next = responses.value?.summary;
    final before = _seen;
    if (next == null || next == before) return;
    _seen = next;
    // The first summary is what this analysis was already made with.
    if (before != null) unawaited(run());
  }

  @override
  void dispose() {
    _disposed = true;
    responses.removeListener(_onResponses);
    super.dispose();
  }
}
