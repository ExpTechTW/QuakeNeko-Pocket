/// How far the engine has read each row while a job runs.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/features/wave/domain/read_heads.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// What is being read: a job of the event, or the auto monitor's own round.
@immutable
final class ReadScan {
  const ReadScan._({
    required this.progress,
    required this.scope,
    required this.monitor,
  });

  /// The rows' positions; null before the first notice of a job.
  final ProgressView? progress;

  /// What the job reads.
  final EventScope? scope;

  /// Whether it is the monitor's. That one runs every few seconds, and dimming
  /// what it has not read would make the whole wall blink.
  final bool monitor;

  /// The state of one row.
  ReadRow row(
    String label, {
    required bool timeAxis,
    required PlotEdges edges,
  }) => readRow(
    label,
    timeAxis: timeAxis,
    progress: progress,
    edges: edges,
    scope: scope,
  );
}

/// The scan the rows show, null while nothing is read.
///
/// The engine tells positions a few times a second. A head slides to a new one
/// instead of jumping there; [reduced] turns that off.
final class ReadProgress extends ChangeNotifier
    implements ValueListenable<ReadScan?> {
  /// The scan of [session].
  ReadProgress(EngineSession session, TickerProvider vsync)
    : _session = session {
    _ticker = vsync.createTicker(_slide);
    _sources = Listenable.merge([
      session.event,
      session.jobProgress,
      session.monitorScan,
    ])..addListener(_read);
    _read();
  }

  static const Duration _slideTime = Duration(milliseconds: 120);

  final EngineSession _session;
  late final Listenable _sources;
  late final Ticker _ticker;

  /// Whether the user asked for less motion.
  bool reduced = false;

  ReadScan? _value;
  ReadScan? _target;
  Map<String, double> _from = const {};

  @override
  ReadScan? get value => _value;

  void _read() {
    final next = _next();
    if (next == null && _target == null) return;
    final before = _value;
    _target = next;
    _from = {
      if (!reduced && next != null && before?.monitor == next.monitor)
        for (final row in before?.progress?.rows ?? const <ProgressRow>[])
          if (row.state == RowState.running)
            if (row.t case final t? when t.isFinite) row.station: t,
    };
    if (_ticker.isActive) _ticker.stop();
    if (_from.isEmpty) {
      _show(next);
    } else {
      _ticker.start();
      // The state of a row is not something to slide to.
      _slide(Duration.zero);
    }
  }

  ReadScan? _next() {
    final event = _session.event.value;
    if (event?.pending != null) {
      return ReadScan._(
        progress: _session.jobProgress.value,
        scope: event!.scope,
        monitor: false,
      );
    }
    final scan = _session.monitorScan.value;
    if (scan == null) return null;
    return ReadScan._(
      progress: ProgressView(
        stage: 'monitor',
        done: 0,
        total: scan.rows.length,
        rows: scan.rows,
      ),
      // It reads from before the plot's left edge.
      scope: null,
      monitor: true,
    );
  }

  void _slide(Duration elapsed) {
    final target = _target;
    final done = elapsed.inMicroseconds / _slideTime.inMicroseconds;
    final progress = target?.progress;
    if (done >= 1 || progress == null) {
      _ticker.stop();
      _show(target);
      return;
    }
    _show(
      ReadScan._(
        progress: progress.copyWith(
          rows: [
            for (final row in progress.rows)
              switch ((_from[row.station], row.t)) {
                (final from?, final to?) when to > from => row.copyWith(
                  t: from + (to - from) * done,
                ),
                _ => row,
              },
          ],
        ),
        scope: target!.scope,
        monitor: target.monitor,
      ),
    );
  }

  void _show(ReadScan? scan) {
    _value = scan;
    notifyListeners();
  }

  @override
  void dispose() {
    _sources.removeListener(_read);
    _ticker.dispose();
    super.dispose();
  }
}
