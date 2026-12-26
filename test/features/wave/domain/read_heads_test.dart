import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/features/wave/domain/read_heads.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

// A 120 s window from t = 1000; the scope is the same window.
const _edges = PlotEdges(1000, 120);

EventScope _scope(double t0, double t1) =>
    EventScope.fromJson({'t0': t0, 't1': t1, 'channels': <Object?>[]});

ProgressView _progress(List<ProgressRow> rows) =>
    ProgressView(stage: 'picking', done: 0, total: rows.length, rows: rows);

ProgressRow _row(String station, RowState state, {double? t, String? error}) =>
    ProgressRow(station: station, state: state, t: t, error: error);

ReadRow _read(
  String label,
  ProgressView? progress, {
  bool timeAxis = true,
  PlotEdges edges = _edges,
  EventScope? scope,
}) => readRow(
  label,
  timeAxis: timeAxis,
  progress: progress,
  edges: edges,
  scope: scope ?? _scope(1000, 1120),
);

void main() {
  const whole = [(from: 0.0, to: 1.0)];

  test('waiting, failed and untouched rows are dimmed whole', () {
    final rows = _progress([
      _row('TW.NACB', RowState.waiting),
      _row('TW.SSLB', RowState.failed, error: 'unsupported sample rate 10 Hz'),
    ]);
    final waiting = _read('TW.NACB..BHZ', rows);
    expect(waiting.state, RowState.waiting);
    expect(waiting.dims, whole);
    expect(waiting.head, isNull);
    final failed = _read('TW.SSLB..BHN', rows);
    expect(failed.state, RowState.failed);
    expect(failed.dims, whole);
    expect(failed.error, 'unsupported sample rate 10 Hz');
    // A station the job does not read, and stages that read none.
    for (final shown in [rows, _progress(const []), null]) {
      final other = _read('IU.TATO.00.BHZ', shown);
      expect(other.state, isNull);
      expect(other.dims, whole);
      expect(other.head, isNull);
    }
  });

  test('the head is at the reported time and only the rest is dimmed', () {
    final rows = _progress([_row('TW.NACB', RowState.running, t: 1030)]);
    // Every component of the station gets the same head.
    for (final cha in ['BHZ', 'BHE']) {
      final read = _read('TW.NACB..$cha', rows);
      expect(read.state, RowState.running);
      expect(read.head, closeTo(0.25, 1e-9));
      expect(read.spinner, isFalse);
      expect(read.dims, hasLength(1));
      expect(read.dims.single.from, closeTo(0.25, 1e-9));
      expect(read.dims.single.to, 1);
    }
  });

  test('the bright part starts at the scope when that is in the window', () {
    final read = _read(
      'TW.NACB..BHZ',
      _progress([_row('TW.NACB', RowState.running, t: 1060)]),
      scope: _scope(1030, 1090),
    );
    expect(read.head, closeTo(0.5, 1e-9));
    expect(read.dims, [(from: 0.0, to: 0.25), (from: 0.5, to: 1.0)]);
  });

  test('no head outside the window, and only the part that is shown', () {
    // Panned past the reported position: all of the shown part is read.
    final ahead = _read(
      'TW.NACB..BHZ',
      _progress([_row('TW.NACB', RowState.running, t: 1200)]),
    );
    expect(ahead.head, isNull);
    expect(ahead.dims, isEmpty);
    // The window shows only time the picker has not reached yet.
    final behind = _read(
      'TW.NACB..BHZ',
      _progress([_row('TW.NACB', RowState.running, t: 1030)]),
      edges: const PlotEdges(1050, 60),
    );
    expect(behind.head, isNull);
    expect(behind.dims, whole);
    // At the very edge the head is still drawn.
    final edge = _read(
      'TW.NACB..BHZ',
      _progress([_row('TW.NACB', RowState.running, t: 1120)]),
    );
    expect(edge.head, 1);
    expect(edge.dims, isEmpty);
  });

  test('running without a position, or on a row without time, spins', () {
    final rows = _progress([
      _row('TW.NACB', RowState.running),
      _row('TW.SSLB', RowState.running, t: 1030),
    ]);
    for (final (label, timeAxis) in [
      ('TW.NACB..BHZ', true),
      ('TW.SSLB..BHZ', false),
    ]) {
      final read = _read(label, rows, timeAxis: timeAxis);
      expect(read.state, RowState.running);
      expect(read.dims, isEmpty);
      expect(read.head, isNull);
      expect(read.spinner, isTrue);
    }
  });

  test('done rows are bright without a head', () {
    final read = _read(
      'TW.NACB..BHZ',
      _progress([_row('TW.NACB', RowState.done, t: 1119.99)]),
    );
    expect(read.state, RowState.done);
    expect(read.dims, isEmpty);
    expect(read.head, isNull);
    expect(read.spinner, isFalse);
  });
}
