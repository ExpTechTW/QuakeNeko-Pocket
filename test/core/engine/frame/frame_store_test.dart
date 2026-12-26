import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/spectro_grids.dart';

import 'qnfr_bytes.dart';

QnfrRow _row({
  required QnfrMode mode,
  required List<double> samples,
  String label = 'TW.NACB..BHZ',
  QnfrGrid? grid,
  bool kept = false,
}) => QnfrRow(
  label: label,
  rate: 20,
  yMin: -1,
  yMax: 1,
  latencyS: null,
  mode: mode,
  count: samples.length ~/ 2,
  coverage: const [],
  picks: const [],
  arrivals: const [],
  grid: grid,
  xy: null,
  samples: Float32List.fromList(samples),
  kept: kept,
);

QnfrFrame _wave(double now, [List<QnfrRow> rows = const [], String? id]) =>
    QnfrFrame(
      viewport: id ?? 'main',
      now: now,
      t0: now - 600,
      t1: now,
      dt: 1,
      k0: 0,
      rows: rows,
      ticks: const [],
      helicorder: null,
    );

QnfrFrame _heli(
  List<QnfrRow> rows, {
  List<double>? lines,
  String viewport = 'helicorder',
  double now = 1000,
}) => QnfrFrame(
  viewport: viewport,
  now: now,
  t0: 0,
  t1: now,
  dt: 1,
  k0: 0,
  rows: rows,
  ticks: const [],
  helicorder: QnfrHelicorder(
    lineS: 900,
    lines: lines ?? [for (var i = 0; i < rows.length; i++) i * 900],
    nowLine: rows.length - 1,
    nowOffsetS: 10,
    half: 1,
  ),
);

/// A helicorder line of two columns; a kept one has no samples.
QnfrRow _line(double value, {bool kept = false}) => _row(
  mode: QnfrMode.columns,
  label: 'line $value',
  samples: kept ? const [] : List.filled(4, value),
  kept: kept,
);

/// A helicorder spectrogram line of two columns of two bins; null withholds it.
QnfrRow _spectroLine(double? value, [int k0 = 0]) => _row(
  mode: QnfrMode.spectrogram,
  samples: value == null ? const [] : List.filled(4, value),
  grid: _grid(k0: k0, dt: 450, cols: 2, bins: 2, hasPayload: value != null),
);

QnfrGrid _grid({
  required int k0,
  required double dt,
  required int cols,
  required int bins,
  required bool hasPayload,
  int? patchK0,
  int? patchCols,
}) => QnfrGrid(
  k0: k0,
  dt: dt,
  cols: cols,
  bins: bins,
  fMin: 0,
  fMax: 10,
  fNyq: 10,
  dbMin: 0,
  dbMax: 80,
  hasPayload: hasPayload,
  freqTicks: const [],
  patchK0: patchK0,
  patchCols: patchCols,
);

// A live row of four columns of two bins from column 10.
const _cols = 4;
const _bins = 2;
const _k0 = 10;

/// Every cell of column `c` is about `base + c`; NaN on column [gap].
List<double> _values(double base, {int gap = -1}) => [
  for (var col = 0; col < _cols; col++)
    for (var bin = 0; bin < _bins; bin++)
      col == gap ? double.nan : base + col + bin / 8,
];

/// [values] with [cols] columns from [first] taken from [over].
List<double> _written(
  List<double> values,
  List<double> over,
  int first,
  int cols,
) => [
  for (var i = 0; i < values.length; i++)
    i >= first * _bins && i < (first + cols) * _bins ? over[i] : values[i],
];

/// A wave frame of one spectrogram row: the whole grid, the columns of [patch]
/// cut from [values], or no payload when [values] is null.
QnfrFrame _spectro(
  List<double>? values, {
  (int, int)? patch,
  int k0 = _k0,
  String viewport = 'main',
}) {
  final sent = values == null
      ? const <double>[]
      : patch == null
      ? values
      : values.sublist(patch.$1 * _bins, (patch.$1 + patch.$2) * _bins);
  return _wave(1000, [
    _row(
      mode: QnfrMode.spectrogram,
      samples: sent,
      grid: _grid(
        k0: k0,
        dt: 2,
        cols: _cols,
        bins: _bins,
        hasPayload: values != null,
        patchK0: patch == null ? null : k0 + patch.$1,
        patchCols: patch?.$2,
      ),
    ),
  ], viewport);
}

Matcher _cells(List<double> values) =>
    equals([for (final value in values) value.isNaN ? isNaN : value]);

void main() {
  late ValueNotifier<bool> visible;
  late Duration clock;
  late FrameStore store;
  late List<double?> wave;
  late List<double?> heli;

  setUp(() {
    visible = ValueNotifier(true);
    clock = Duration.zero;
    store = FrameStore(visible: visible, clock: () => clock);
    wave = [];
    heli = [];
    store.wave.addListener(() => wave.add(store.wave.value.frame?.now));
    store.helicorder.addListener(
      () => heli.add(store.helicorder.value.frame?.now),
    );
  });

  tearDown(() => store.dispose());

  group('visibility', () {
    test('stores while hidden and tells each changed pane once', () {
      store.add(_wave(1));
      expect(wave, [1]);
      visible.value = false;
      for (var i = 0; i < 50; i++) {
        store.add(_wave(100.0 + i));
      }
      expect(wave, [1]);
      expect(store.wave.value.frame?.now, 149);
      visible.value = true;
      expect(wave, [1, 149]);
      expect(heli, isEmpty);
      store.add(_wave(200));
      expect(wave, [1, 149, 200]);
    });

    test('hidden and shown with nothing new tells nobody', () {
      visible.value = false;
      store
        ..add(_heli(const [], now: 1))
        ..add(_heli(const [], now: 2));
      visible.value = true;
      expect(heli, [2]);
      visible
        ..value = false
        ..value = true;
      expect(heli, [2]);
      expect(wave, isEmpty);
    });

    test('the analysis viewport is not a pane', () {
      store.add(_wave(1, const [], analyzeViewport));
      expect(wave, isEmpty);
      expect(store.wave.value.frame, isNull);
    });
  });

  group('kept helicorder lines', () {
    test('take the samples of the frame before, and stay kept', () {
      final before = _heli([_line(1), _line(2), _line(3)]);
      final next = _heli([
        _line(0, kept: true),
        _line(0, kept: true),
        _line(4),
      ]);
      final filled = fillKeptLines(before, next);
      expect(filled.rows.map((row) => row.count), [2, 2, 2]);
      expect(filled.rows.map((row) => row.kept), [true, true, false]);
      // The very lists, so a renderer keeps its cached paths.
      expect(filled.rows[0].samples, same(before.rows[0].samples));
      expect(filled.rows[1].samples, same(before.rows[1].samples));
      expect(filled.rows[2].samples, same(next.rows[2].samples));
      expect(filled.rows[0].label, 'line 0.0');

      final whole = _heli([_line(5), _line(6), _line(7)]);
      expect(fillKeptLines(before, whole), same(whole));
      final other = _wave(1, [_line(0, kept: true)]);
      expect(fillKeptLines(before, other), same(other));
    });

    test('stay empty when the frame before cannot fill them', () {
      final next = _heli([_line(0, kept: true), _line(4)]);
      for (final before in [
        null,
        _heli([_line(1), _line(2)], viewport: 'helicorder-2'),
        _heli([_line(1), _line(2)], lines: [900, 1800]),
        _heli([_line(1), _line(2), _line(3)]),
      ]) {
        final filled = fillKeptLines(before, next);
        expect(filled.rows[0].count, 0);
        expect(filled.rows[0].samples, isEmpty);
      }
    });

    test('are filled as frames arrive, even one that is never drawn', () {
      store.add(_heli([_line(1), _line(2)]));
      visible.value = false;
      store
        ..add(_heli([_line(0, kept: true), _line(3)]))
        ..add(_heli([_line(0, kept: true), _line(0, kept: true)]));
      visible.value = true;
      final shown = store.helicorder.value.frame!;
      expect(shown.rows.map((row) => row.samples), [
        [1, 1, 1, 1],
        [3, 3, 3, 3],
      ]);
    });
  });

  group('live spectrogram patches', () {
    test('are written over the held grid, and every reader sees it whole', () {
      final grids = SpectroGrids();
      final a = _values(0, gap: 3);
      final b = _written(a, _values(20), 1, 2);
      final whole = grids.apply(_spectro(a)).rows.single;
      expect(whole.samples, _cells(a));
      expect(whole.grid!.isPatch, isFalse);
      final first = whole.grid!.revision;
      expect(first, greaterThan(0));

      final patched = grids.apply(_spectro(b, patch: (1, 2))).rows.single;
      expect(patched.samples, _cells(b));
      expect(patched.count, _cols * _bins / 2);
      expect((patched.grid!.patchK0, patched.grid!.patchCols), (11, 2));
      expect(patched.grid!.patchBase, first);
      expect(patched.grid!.revision, greaterThan(first));
      // The first patch may not write into the bytes of an earlier frame.
      expect(whole.samples, _cells(a));

      // A frame without a payload changes nothing held but still reads whole.
      final quiet = grids.apply(_spectro(null)).rows.single;
      expect(quiet.grid!.hasPayload, isFalse);
      expect(quiet.grid!.revision, patched.grid!.revision);
      expect(quiet.samples, _cells(b));

      final c = _written(b, _values(40), 3, 1);
      final again = grids.apply(_spectro(c, patch: (3, 1))).rows.single;
      expect(again.samples, _cells(c));
      expect(again.grid!.patchBase, patched.grid!.revision);
      expect(grids.find('main', 'TW.NACB..BHZ')!.samples, _cells(c));
      // In place: a patch a fifth of a second must not allocate a grid.
      expect(again.samples, same(patched.samples));
    });

    test('over no grid, or another layout, are a row without a payload', () {
      final a = _values(0);
      final patch = _spectro(_written(a, _values(20), 1, 1), patch: (1, 1));
      void expectEmpty(QnfrFrame frame) {
        final row = frame.rows.single;
        expect(row.grid!.hasPayload, isFalse);
        expect(row.grid!.patchK0, isNull);
        expect(row.samples, isEmpty);
        expect(row.count, 0);
      }

      expectEmpty(SpectroGrids().apply(patch));
      for (final before in [
        _spectro(a, k0: _k0 + 1),
        _spectro(a, viewport: 'other'),
      ]) {
        final grids = SpectroGrids()..apply(before);
        expectEmpty(grids.apply(patch));
      }
      // One past the grid drops it: only a whole one starts again.
      final grids = SpectroGrids()..apply(_spectro(a));
      expectEmpty(grids.apply(_spectro([...a, 1, 2], patch: (3, 2))));
      expectEmpty(grids.apply(patch));
      // A row that went away drops its grid.
      grids
        ..apply(_spectro(a))
        ..apply(_wave(1000));
      expectEmpty(grids.apply(patch));
      grids
        ..apply(_spectro(a))
        ..remove('main');
      expect(grids.find('main', 'TW.NACB..BHZ'), isNull);
    });

    test('one label shown twice keeps two grids', () {
      final grids = SpectroGrids();
      final a = _spectro(_values(0)).rows.single;
      final b = _spectro(_values(50)).rows.single;
      grids.apply(_wave(1, [a, b]));
      final patch = _spectro(_values(90), patch: (0, 1)).rows.single;
      final quiet = _spectro(null).rows.single;
      final frame = grids.apply(_wave(2, [quiet, patch]));
      expect(frame.rows[0].samples, _cells(_values(0)));
      expect(
        frame.rows[1].samples,
        _cells(_written(_values(50), _values(90), 0, 1)),
      );
    });

    test('between paints grow into one patch over the grid last drawn', () {
      final a = _values(0, gap: 2);
      store.add(_spectro(a));
      final drawn = store.wave.value.frame!;
      final base = drawn.rows.single.grid!.revision;
      store.markDrawn(FrameKind.wave, drawn);
      final b = _written(a, _values(20), 1, 1);
      final c = _written(b, _values(40), 3, 1);
      store
        ..add(_spectro(b, patch: (1, 1)))
        ..add(_spectro(c, patch: (3, 1)))
        ..add(_spectro(null));
      final row = store.wave.value.frame!.rows.single;
      expect(row.samples, _cells(c));
      expect(row.grid!.hasPayload, isTrue);
      expect((row.grid!.patchK0, row.grid!.patchCols), (11, 3));
      expect(row.grid!.patchBase, base);

      store.markDrawn(FrameKind.wave, store.wave.value.frame!);
      final d = _written(c, _values(60), 0, 1);
      store.add(_spectro(d, patch: (0, 1)));
      final next = store.wave.value.frame!.rows.single;
      expect(next.samples, _cells(d));
      expect((next.grid!.patchK0, next.grid!.patchCols), (10, 1));
      expect(next.grid!.patchBase, row.grid!.revision);
    });

    test('around a grid that moved are drawn whole', () {
      final a = _values(0);
      final moved = _values(100, gap: 1);
      store.add(_spectro(a));
      store.markDrawn(FrameKind.wave, store.wave.value.frame!);
      store
        ..add(_spectro(_written(a, _values(20), 2, 1), patch: (2, 1)))
        ..add(_spectro(moved, k0: _k0 + 2));
      var row = store.wave.value.frame!.rows.single;
      expect(row.samples, _cells(moved));
      expect(row.grid!.k0, _k0 + 2);
      expect(row.grid!.isPatch, isFalse);

      // A patch over that whole grid before anything drew it: whole too.
      final c = _written(moved, _values(120), 0, 2);
      store.add(_spectro(c, patch: (0, 2), k0: _k0 + 2));
      row = store.wave.value.frame!.rows.single;
      expect(row.samples, _cells(c));
      expect(row.grid!.hasPayload, isTrue);
      expect(row.grid!.isPatch, isFalse);
      expect(row.grid!.patchBase, isNull);
    });

    test('are not carried to another layout or viewport', () {
      final grids = SpectroGrids()..apply(_spectro(_values(0)));
      final patched = grids.apply(_spectro(_values(20), patch: (1, 1)));
      final moved = _spectro(null, k0: _k0 + 1);
      expect(mergeUndrawnFrame(patched, moved), same(moved));
      final other = _spectro(null, viewport: 'other');
      expect(mergeUndrawnFrame(patched, other), same(other));
    });
  });

  test('a helicorder spectrogram line nobody drew is drawn from the next', () {
    store.add(_heli([_spectroLine(1), _spectroLine(2, 2)]));
    store.markDrawn(FrameKind.helicorder, store.helicorder.value.frame!);
    visible.value = false;
    store
      ..add(_heli([_spectroLine(null), _spectroLine(3, 2)]))
      ..add(_heli([_spectroLine(null), _spectroLine(null, 2)]));
    visible.value = true;
    final shown = store.helicorder.value.frame!;
    expect(shown.rows.map((row) => row.grid!.hasPayload), [false, true]);
    expect(shown.rows[0].samples, [1, 1, 1, 1]);
    expect(shown.rows[1].samples, [3, 3, 3, 3]);

    store
      ..markDrawn(FrameKind.helicorder, shown)
      ..add(_heli([_spectroLine(null), _spectroLine(null, 2)]));
    final quiet = store.helicorder.value.frame!;
    expect(quiet.rows.map((row) => row.grid!.hasPayload), [false, false]);
    expect(quiet.rows[1].samples, same(shown.rows[1].samples));

    // A line that rolled, or another grid, carries nothing.
    final before = _heli([_spectroLine(4), _spectroLine(5, 2)]);
    for (final next in [
      _heli([_spectroLine(null), _spectroLine(null, 2)], lines: [900, 1800]),
      _heli([_spectroLine(null, 1), _spectroLine(null, 3)]),
    ]) {
      expect(mergeUndrawnFrame(before, next), same(next));
    }
  });

  test(
    'bytes from the engine are decoded, and a bad frame is dropped',
    () async {
      final frames = StreamController<Uint8List>(sync: true);
      store.listen(frames.stream);
      frames
        ..add(engineFixture('frame_v1.bin'))
        ..add(Uint8List(8))
        ..add(engineFixture('frame_v1_kept.bin'));
      expect(wave, [1000]);
      expect(store.helicorder.value.frame?.viewport, 'helicorder');
      await frames.close();
    },
  );

  test('the engine clock runs on from the newest frame', () {
    expect(store.engineNow, isNull);
    clock = const Duration(seconds: 5);
    store.add(_wave(100));
    clock = const Duration(seconds: 7);
    expect(store.engineNow, 102);
  });

  test('drawn frames are reported at once, then at most once a second', () {
    final reported = <(String, double)>[];
    final reports = FrameDrawnReports(
      (frame) => reported.add((frame.viewport, frame.now)),
      clock: () => clock,
    );
    reports
      ..drawn(_wave(1))
      ..drawn(_wave(2))
      ..drawn(_heli(const [], now: 3));
    clock = const Duration(milliseconds: 1000);
    reports.drawn(_wave(4));
    expect(reported, [('main', 1), ('helicorder', 3), ('main', 4)]);
  });
}
