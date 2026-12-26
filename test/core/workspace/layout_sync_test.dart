import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/workspace/layout_sync.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

typedef Doc = Map<String, Object?>;

WaveFilter band(double high) => WaveFilter.bandpass(lowHz: 1, highHz: high);

final WorkspaceState base = WorkspaceState.monitor();

/// What the store holds when the window starts.
final Doc stored = layoutDoc(
  base
      .copyWith(rows: const [WaveRow('TW.SSLB..BHZ', RowKind.spectrogram)])
      .setFilter(band(10)),
  300,
);

/// What a settings archive brings.
final Doc imported = layoutDoc(
  base
      .copyWith(
        rows: const [
          WaveRow('TW.YULB..BHZ', RowKind.spectrogram),
          WaveRow('TW.YULB..BHN', RowKind.spectrogram),
        ],
      )
      .setFilter(const WaveFilter.highpass(lowHz: 2))
      .setLeft(tab: LeftTab.channels, collapsed: true),
  300,
);

class Views extends ChangeNotifier {
  int? revision;

  /// A settings view that shows the section at [next].
  void show(int next) {
    revision = next;
    notifyListeners();
  }
}

/// An engine that numbers its writes as the real store does: a save is refused
/// unless it names the stored revision, and gets the next one.
class Store {
  final views = Views();
  int revision = 2;
  Doc doc = stored;
  final List<Completer<StoredLayout>> loads = [];
  final List<Doc> saves = [];
  final List<int> bases = [];

  /// Runs inside the next save, before it commits.
  VoidCallback? beforeCommit;

  /// Runs inside the next save, after it commits.
  VoidCallback? afterCommit;

  /// Holds the reply of the next save.
  Completer<void>? holdReply;

  Future<StoredLayout> load() {
    final reply = Completer<StoredLayout>();
    loads.add(reply);
    return reply.future;
  }

  void answer(int index) =>
      loads[index].complete((doc: doc, revision: revision));

  Future<int> save(Doc next, int baseRevision) async {
    saves.add(next);
    bases.add(baseRevision);
    beforeCommit?.call();
    beforeCommit = null;
    if (baseRevision != revision) throw Exception('$staleRevision: workspace');
    revision += 1;
    doc = next;
    final reply = revision;
    views.show(reply);
    afterCommit?.call();
    afterCommit = null;
    final hold = holdReply;
    holdReply = null;
    if (hold != null) await hold.future;
    return reply;
  }

  /// Another writer replaces the section. Only the next view shows it.
  void replace(Doc next) {
    revision += 1;
    doc = next;
  }

  void notice() => views.show(revision);
}

void main() {
  late Store store;
  late WorkspaceController page;
  late LayoutSync sync;

  setUp(() {
    store = Store();
    page = WorkspaceController(initial: base, now: () => 1000);
  });

  void start() {
    sync = LayoutSync(
      controller: page,
      views: store.views,
      revision: () => store.views.revision,
      load: store.load,
      save: store.save,
    );
    addTearDown(sync.stop);
  }

  /// Starts and loads the stored layout.
  Future<void> open(WidgetTester tester) async {
    start();
    store
      ..notice()
      ..answer(0);
    await tester.pump(const Duration(seconds: 2));
  }

  testWidgets('waits for the first view, then takes the layout', (
    tester,
  ) async {
    start();
    expect(store.loads, isEmpty);
    store.views.show(2);
    expect(store.loads, hasLength(1));
    store.views.show(2);
    expect(store.loads, hasLength(1));
    store.answer(0);
    await tester.pump(const Duration(seconds: 2));
    expect(page.state.rows, const [
      WaveRow('TW.SSLB..BHZ', RowKind.spectrogram),
    ]);
    expect(page.state.filter, band(10));
    // The live window opens on the display settings' span, not the layout's.
    expect(page.state.window, const LiveWindow(600));
    expect(store.saves, isEmpty);
    sync.stop();
    expect(store.saves, isEmpty);
  });

  testWidgets('saves once, a second after the last change', (tester) async {
    await open(tester);
    page.setFilter(band(5));
    await tester.pump(const Duration(milliseconds: 500));
    page.setFilter(band(6));
    await tester.pump(const Duration(milliseconds: 400));
    page.setLeft(collapsed: true);
    await tester.pump(const Duration(milliseconds: 999));
    expect(store.saves, isEmpty);
    await tester.pump(const Duration(milliseconds: 1));
    expect(store.saves, hasLength(1));
    expect(store.saves.single, containsPair('filter', band(6).toJson()));
    expect(
      store.saves.single,
      containsPair('left', {'tab': 'map', 'collapsed': true}),
    );

    // Not part of the layout: nothing is saved.
    page.select('TW.SSLB..BHZ');
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, hasLength(1));
    // The live span is.
    page.setWindow(const LiveWindow(120));
    await tester.pump(layoutSaveDelay);
    expect(store.saves.last, containsPair('live_span_s', 120.0));
  });

  testWidgets('keeps a change made before the layout came, and saves it', (
    tester,
  ) async {
    start();
    store.notice();
    page.setLeft(tab: LeftTab.channels);
    await tester.pump(const Duration(seconds: 5));
    expect(store.saves, isEmpty);
    store.answer(0);
    await tester.pump();
    expect(page.state.left.tab, LeftTab.channels);
    expect(page.state.filter, band(10));
    expect(store.saves, isEmpty);
    await tester.pump(layoutSaveDelay);
    expect(store.saves, hasLength(1));
    expect(store.saves.single, containsPair('filter', band(10).toJson()));
  });

  testWidgets('asks again with the next view when the engine fails', (
    tester,
  ) async {
    start();
    store.notice();
    store.loads[0].completeError(StateError('busy'));
    await tester.pump();
    page.setFilter(band(7));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, isEmpty);
    store
      ..notice()
      ..answer(1);
    await tester.pump(layoutSaveDelay);
    await tester.pump(layoutSaveDelay);
    expect(page.state.filter, band(7));
    expect(store.saves, hasLength(1));
  });

  testWidgets('saves a waiting change when it stops, then nothing more', (
    tester,
  ) async {
    await open(tester);
    page.setFilter(band(8));
    sync.stop();
    expect(store.saves, hasLength(1));
    page.setFilter(band(9));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, hasLength(1));
  });

  testWidgets('does not load after it stopped', (tester) async {
    start();
    store.notice();
    sync.stop();
    store.answer(0);
    await tester.pump(const Duration(seconds: 2));
    expect(page.state.rows, base.rows);
    store.notice();
    expect(store.loads, hasLength(1));
  });

  testWidgets('its own saves never reload it', (tester) async {
    await open(tester);
    page.setFilter(band(5));
    await tester.pump(layoutSaveDelay);
    store.notice();
    await tester.pump(const Duration(seconds: 2));
    expect(store.loads, hasLength(1));
    expect(page.state.filter, band(5));
  });

  testWidgets('a newer revision drops the change and loads the store', (
    tester,
  ) async {
    await open(tester);
    page.setFilter(band(5));
    store
      ..replace(imported)
      ..notice();
    expect(store.loads, hasLength(2));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, isEmpty);
    store.answer(1);
    await tester.pump();
    expect(page.state.rows.first.nslc, 'TW.YULB..BHZ');
    expect(page.state.filter, const WaveFilter.highpass(lowHz: 2));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, isEmpty);

    page.setLeft(tab: LeftTab.map);
    await tester.pump(layoutSaveDelay);
    expect(store.saves.single, containsPair('rows', imported['rows']));
    expect(store.loads, hasLength(2));
  });

  testWidgets('an import here holds the saves, then loads what it wrote', (
    tester,
  ) async {
    await open(tester);
    page.setFilter(band(5));
    final release = sync.holdForImport();
    page.setFilter(band(6));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, isEmpty);
    store.replace(imported);
    release(imported: true);
    release(imported: true);
    expect(store.loads, hasLength(2));
    store.answer(1);
    await tester.pump(const Duration(seconds: 2));
    expect(page.state.filter, const WaveFilter.highpass(lowHz: 2));
    sync.stop();
    expect(store.saves, isEmpty);
  });

  testWidgets('an import that left the layout alone saves the change', (
    tester,
  ) async {
    await open(tester);
    page.setFilter(band(5));
    final release = sync.holdForImport();
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, isEmpty);
    release(imported: false);
    await tester.pump(layoutSaveDelay);
    expect(store.saves, hasLength(1));
    expect(store.loads, hasLength(1));
  });

  testWidgets('a second save waits for the first and uses its revision', (
    tester,
  ) async {
    await open(tester);
    final reply = store.holdReply = Completer<void>();
    page.setFilter(band(5));
    await tester.pump(layoutSaveDelay);
    expect(store.bases, [2]);
    page.setFilter(band(6));
    await tester.pump(const Duration(seconds: 2));
    expect(store.saves, hasLength(1));
    reply.complete();
    await tester.pump();
    expect(store.bases, [2, 3]);
    expect(store.doc, containsPair('filter', band(6).toJson()));
    expect(store.loads, hasLength(1));
  });

  testWidgets('an import right after a save is still loaded', (tester) async {
    await open(tester);
    store.afterCommit = () => store.replace(imported);
    page.setFilter(band(5));
    await tester.pump(layoutSaveDelay);
    store.notice();
    expect(store.loads, hasLength(2));
    store.answer(1);
    await tester.pump(const Duration(seconds: 2));
    expect(page.state.filter, const WaveFilter.highpass(lowHz: 2));
    expect(store.doc, imported);
  });

  testWidgets('a refused save loads the store, and the next one builds on it', (
    tester,
  ) async {
    await open(tester);
    store.beforeCommit = () => store.replace(imported);
    page.setFilter(band(5));
    await tester.pump(layoutSaveDelay);
    expect(store.bases, [2]);
    expect(store.doc, imported);
    expect(store.loads, hasLength(2));
    store.answer(1);
    await tester.pump(const Duration(seconds: 2));
    expect(page.state.filter, const WaveFilter.highpass(lowHz: 2));
    expect(store.saves, hasLength(1));

    page.setLeft(tab: LeftTab.map);
    await tester.pump(layoutSaveDelay);
    expect(store.bases, [2, 3]);
    expect(
      store.doc,
      containsPair('filter', const WaveFilter.highpass(lowHz: 2).toJson()),
    );
  });

  testWidgets('a stopped window takes no import', (tester) async {
    await open(tester);
    sync.stop();
    store
      ..replace(imported)
      ..notice();
    sync.holdForImport()(imported: true);
    expect(store.loads, hasLength(1));
  });
}
