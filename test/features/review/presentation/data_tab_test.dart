import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/presentation/data_tab.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_station_map.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_station_picker.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_time_range.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/fake_map.dart';
import '../../../support/window_harness.dart';
import '../review_harness.dart';

const String _es = 'earthscope-tw-fdsn';

FakeWindow _desk({
  List<String> selection = const ['$_es|TW.YULB'],
  PickerMode mode = PickerMode.list,
}) => FakeWindow(
  mode: WindowMode.desk,
  stored: {
    'stations': {'history_selection': selection, 'picker_mode': mode.wire},
  },
);

/// The tab as wide as the left panel.
Widget _panel({
  Future<List<String>> Function()? pickFiles,
  HistoryMapBuilder? map,
}) => Align(
  alignment: AlignmentDirectional.topStart,
  child: SizedBox(
    width: 280,
    child: DataTab(pickFiles: pickFiles ?? () async => const [], map: map),
  ),
);

EngineNotice _history(String state, [Map<String, Object?> more = const {}]) =>
    notice('history', {
      'history': {
        'state': state,
        't0': 1000,
        't1': 1600,
        'channels': [
          {'net': 'TW', 'sta': 'YULB', 'loc': '', 'cha': 'BHZ'},
        ],
        ...more,
      },
    });

List<Map<String, Object?>> _calls(FakeWindow window, String command) => [
  for (final (name, args) in window.engine.calls)
    if (name == command) args,
];

void main() {
  testOnScreens('fetches, and says what came', (tester, size, language) async {
    final window = _desk();
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(),
      size: size,
      language: language,
    );
    await pumpWork(tester);
    expect(find.text(l10n.historyStationsBtn(n: '1')), findsOneWidget);
    await tester.tap(find.text(l10n.historyFetch));
    await pumpWork(tester);
    expect(_calls(window, 'fetch_history'), hasLength(1));
    await say(
      tester,
      window,
      _history('loading', const {
        'progress': {'stage': 'waveforms', 'done': 3, 'total': 8},
      }),
    );
    expect(find.text('${l10n.historyLoadingShort} 38%'), findsOneWidget);
    await say(
      tester,
      window,
      _history('ready', const {'report': fallbackReport}),
    );
    expect(find.text(l10n.historyLoadedSummary(channels: '1')), findsOneWidget);
    // Which stations are missing, and why.
    await tester.tap(find.textContaining(l10n.historyReportMissing(n: '14')));
    await pumpWork(tester);
    expect(
      find.text(l10n.historyReportTitle(loaded: '27', requested: '41')),
      findsOneWidget,
    );
    expect(find.textContaining('Internal error'), findsOneWidget);
  });

  testOnScreens('moves the window', (tester, size, language) async {
    final window = _desk();
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(),
      size: size,
      language: language,
    );
    await pumpWork(tester);
    final query = ReviewDeskController.attach(window.scope).history;
    final start = query.start;
    await tester.tap(find.byIcon(Icons.chevron_left));
    await pumpWork(tester);
    expect(query.start, start - 300);
    await tester.tap(
      find.descendant(
        of: find.byType(HistoryTimeRange),
        matching: find.byType(QnPopover),
      ),
    );
    await pumpWork(tester);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(l10n.historyAgo1h));
    await pumpWork(tester);
    expect(query.now - query.start, inInclusiveRange(3600, 3612));
    final hour = find.text(l10n.historySpan1h);
    await tester.ensureVisible(hour);
    await tester.pump();
    await tester.tap(hour);
    await pumpWork(tester);
    expect(query.span, 3600);
    final later = find.text('+10m');
    await tester.ensureVisible(later);
    await tester.pump();
    final before = query.start;
    await tester.tap(later);
    await pumpWork(tester);
    expect(query.start, before + 600);
  });

  testOnScreens('chooses stations from the list', (
    tester,
    size,
    language,
  ) async {
    final window = _desk(selection: const []);
    window.engine.answers['probe_history_region'] = [
      {
        'id': _es,
        'stations': [
          for (var i = 0; i < 200; i += 1) station('TW', 'S$i'),
          station('TW', 'ZEBRA'),
        ],
        'error': null,
      },
    ];
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(),
      size: size,
      language: language,
    );
    await pumpWork(tester);
    await tester.tap(find.text(l10n.historyStationsNone));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('0/201'), findsOneWidget);
    // Only what is on the screen is built.
    expect(find.textContaining('TW.S', findRichText: true), findsWidgets);
    expect(find.textContaining('TW.ZEBRA', findRichText: true), findsNothing);
    await tester.enterText(find.byType(EditableText), 'zebra');
    await pumpWork(tester);
    await tester.tap(find.textContaining('TW.ZEBRA', findRichText: true));
    await pumpWork(tester);
    expect(find.text('1/201'), findsOneWidget);
    await tester.tap(find.text(l10n.historyStationsSelectAll));
    await pumpWork(tester);
    expect(find.text('201/201'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.deselect));
    await pumpWork(tester);
    expect(find.text('0/201'), findsOneWidget);
    await tester.tap(find.text(l10n.actionClose));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('0/201'), findsNothing);
    expect(
      ReviewDeskController.attach(window.scope).history.pickerOpen,
      isFalse,
    );
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('the list survives the keyboard, and offers the map', (
    tester,
  ) async {
    final window = _desk(selection: const [], mode: PickerMode.map);
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(map: (context, query) => const Text('the map')),
      size: const Size(667, 375),
    );
    // A query without a station opens the picker by itself.
    window.scope.desk!.handOver(
      const ReviewRef(
        kind: ReviewKind.catalog,
        id: 'us7000abcd',
        time: 1000,
        stations: [],
      ),
    );
    await pumpWork(tester);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('the map'), findsOneWidget);
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(l10n.historyPickerList));
    await pumpWork(tester);
    expect(find.text('the map'), findsNothing);
    expect(find.text(l10n.historyStationsEmpty), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the list says that no archive answered, and asks again', (
    tester,
  ) async {
    final window = _desk(selection: const []);
    window.engine.answers['probe_history_region'] = [
      {'id': _es, 'stations': <Object?>[], 'error': 'timed out'},
    ];
    final l10n = await pumpInWindow(tester, window, _panel());
    await pumpWork(tester);
    await tester.tap(find.text(l10n.historyStationsNone));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(l10n.reviewDeskProbeFailed), findsOneWidget);
    window.engine.answers['probe_history_region'] = [
      {
        'id': _es,
        'stations': [station('TW', 'NACB')],
        'error': null,
      },
    ];
    await tester.tap(find.text(l10n.catalogRetry));
    await pumpWork(tester);
    expect(find.text(l10n.reviewDeskProbeFailed), findsNothing);
    expect(find.text('0/1'), findsOneWidget);
  });

  testOnScreens('chooses stations from the map', (
    tester,
    size,
    language,
  ) async {
    final map = useFakeMap();
    final window = _desk(
      selection: const ['$_es|TW.YULB', '$_es|TW.TPUB', '$_es|TW.SSLB'],
      mode: PickerMode.map,
    );
    window.engine.answers['probe_history_region'] = [
      {
        'id': _es,
        'stations': [station('TW', 'NACB')],
        'error': null,
      },
    ];
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(map: (_, query) => HistoryStationMap(query: query)),
      size: size,
      language: language,
    );
    await pumpWork(tester);
    await tester.tap(find.text(l10n.historyStationsBtn(n: '3')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await pumpWork(tester);
    expect(tester.takeException(), isNull);
    // Room to work in, also on the smallest phone.
    final room = tester.getSize(find.byType(QnMap));
    expect(room.height, greaterThan(150));
    expect(room.width, greaterThan(280));
    map.tap((lat: 24.1, lon: 121.5));
    await pumpWork(tester);
    expect(window.scope.config.stations.value.historySelection, hasLength(4));
    expect(
      find.text(
        l10n.historyStationsSelectedSummary(stations: '4', sources: '1'),
      ),
      findsOneWidget,
    );
    // A chip takes its station back.
    await tester.ensureVisible(find.text('TW.SSLB'));
    await tester.pump();
    await tester.tap(find.text('TW.SSLB'));
    await pumpWork(tester);
    expect(window.scope.config.stations.value.historySelection, hasLength(3));
  });

  testWidgets('says why a fetch failed or was refused', (tester) async {
    final window = _desk();
    final l10n = await pumpInWindow(tester, window, _panel());
    await say(
      tester,
      window,
      _history('error', const {
        'error': 'no station loaded',
        'report': fallbackReport,
      }),
    );
    expect(find.text('no station loaded'), findsOneWidget);
    expect(
      find.textContaining(l10n.historyReportMissing(n: '14')),
      findsOneWidget,
    );
  });

  testOnScreens('imports files', (tester, size, language) async {
    final window = _desk();
    window.engine.answers['import_mseed_paths'] = (Map<String, Object?> args) =>
        (args['paths']! as List<Object?>).length;
    var picked = ['/tmp/a.mseed', '/tmp/b.txt'];
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(pickFiles: () async => picked),
      size: size,
      language: language,
    );
    await tester.tap(find.text(l10n.modeFile));
    await pumpWork(tester);
    expect(find.text(l10n.fileEmptyHint), findsOneWidget);
    await tester.tap(find.text(l10n.fileImport));
    await pumpWork(tester);
    expect(window.engine.lastArgs('import_mseed_paths'), {
      'paths': picked,
      'append': false,
    });
    expect(find.text(l10n.filesReading), findsOneWidget);
    await say(
      tester,
      window,
      notice('problem', {'message': 'b.txt: no waveform records'}),
    );
    await say(
      tester,
      window,
      notice('mseed_loaded', {
        'mseed': {
          'files': ['a.mseed'],
          'channels': <Object?>[],
          't0': 1000,
          't1': 1090,
          'traces': 1,
        },
      }),
    );
    expect(find.text(l10n.filesReading), findsNothing);
    expect(find.text('b.txt: no waveform records'), findsOneWidget);
    expect(
      find.text(l10n.fileLoadedSummary(files: '1', channels: '0')),
      findsOneWidget,
    );
    picked = ['/tmp/c.sac'];
    await tester.tap(find.text(l10n.fileAppend));
    await pumpWork(tester);
    expect(window.engine.lastArgs('import_mseed_paths'), {
      'paths': picked,
      'append': true,
    });
    expect(find.text('b.txt: no waveform records'), findsNothing);
    // Nothing was read: there is no notice of loaded files to wait for.
    await say(
      tester,
      window,
      notice('problem', {'message': 'c.sac: bad header'}),
    );
    expect(find.text(l10n.filesReading), findsNothing);
    picked = [];
    await tester.tap(find.text(l10n.fileReplace));
    await pumpWork(tester);
    expect(_calls(window, 'import_mseed_paths'), hasLength(2));
  });

  testWidgets('says that the picker did not open', (tester) async {
    final window = _desk();
    final l10n = await pumpInWindow(
      tester,
      window,
      _panel(pickFiles: () async => throw Exception('no activity')),
    );
    await tester.tap(find.text(l10n.modeFile));
    await pumpWork(tester);
    await tester.tap(find.text(l10n.fileImport));
    await pumpWork(tester);
    expect(find.textContaining('no activity'), findsOneWidget);
    expect(find.byType(QnSpinner), findsNothing);
  });
}
