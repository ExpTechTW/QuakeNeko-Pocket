import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';

const String _es = 'earthscope-tw-fdsn';
const double _t = 1709164800.25;

const ReviewRef _auto = ReviewRef(
  kind: ReviewKind.auto,
  id: 'qn-a',
  time: _t,
  stations: ['TW.NACB', 'TW.SSLB'],
);
const ReviewRef _catalog = ReviewRef(
  kind: ReviewKind.catalog,
  id: 'us7000abcd',
  time: _t,
  stations: [],
);

/// `history.spec.ts` and `review.spec.ts` of the desktop, below the page.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeWindow window;
  late WindowScope desk;
  late ReviewDeskController controller;
  late HistoryQuery query;

  Future<void> settle() => pumpEventQueue();

  /// A desk whose stored selection is [selection]. [before] runs before the
  /// controller is there, as a hand-off that waited does.
  Future<void> open({
    List<String> selection = const [],
    PickerMode mode = PickerMode.map,
    void Function(ReviewDesk desk)? before,
  }) async {
    window = FakeWindow(
      mode: WindowMode.desk,
      stored: {
        'stations': {'history_selection': selection, 'picker_mode': mode.wire},
      },
    );
    desk = window.scope;
    before?.call(desk.desk!);
    controller = ReviewDeskController.attach(desk);
    query = controller.history;
    await settle();
  }

  List<Map<String, Object?>> calls(String command) => [
    for (final (name, args) in window.engine.calls)
      if (name == command) args,
  ];

  List<Object?> commands() => [
    for (final args in calls('event_command')) args['cmd'],
  ];

  List<Object?> stored() => [
    for (final args in calls('config_command'))
      if (args['cmd'] case {'type': 'set', 'patch': final patch}) patch,
  ];

  Future<void> history(String state, double t0, double t1) async {
    window.engine.addNotice(
      notice('history', {
        'history': {
          'state': state,
          't0': t0,
          't1': t1,
          'channels': <Object?>[],
        },
      }),
    );
    await settle();
  }

  Future<void> lands(double t0, double t1) async {
    await history('loading', t0, t1);
    await history('ready', t0, t1);
  }

  Map<String, Object?> fetch(double t0, double t1, List<String> channels) => {
    't0': t0,
    't1': t1,
    'targets': [
      {'source_id': _es, 'channels': channels},
    ],
  };

  final scope = fetch(_t - 30, _t + 150, ['TW.NACB.*.*', 'TW.SSLB.*.*']);

  group('a hand-off', () {
    test('fetches its scope, then opens the event on it', () async {
      await open(
        selection: ['$_es|TW.YULB'],
        before: (desk) => desk.handOver(_auto),
      );
      expect(calls('fetch_history'), [scope]);
      expect(commands(), isEmpty);
      // What the query shows: the real range and the stations of the event.
      expect((query.start, query.span), ((_t - 30).floorToDouble(), 180.0));
      expect(query.stationCount, 2);
      await lands(_t - 30, _t + 150);
      const auto = {'type': 'open_auto_event', 'id': 'qn-a'};
      expect(commands(), [auto]);

      // 撈取 fetches the same scope, and the event opens on it again.
      query.submit();
      await settle();
      expect(calls('fetch_history'), [scope, scope]);
      expect(desk.desk!.scope, isA<DeskEventScope>());
      await lands(_t - 30, _t + 150);
      expect(commands(), [auto, auto]);
      expect(stored(), isEmpty);

      // The user moves the time: the scope ends and its span stays.
      final start = query.start;
      query.step(forward: false);
      expect((query.start, query.span), (start - 90, 180.0));
      expect(query.stationCount, 1);
      query.submit();
      await settle();
      expect(
        calls('fetch_history').last,
        fetch(start - 90, start + 90, ['TW.YULB.*.*']),
      );
      expect(desk.desk!.scope, isA<DeskQueryScope>());
      expect(commands(), [auto, auto]);
      expect(stored(), isEmpty);
    });

    test('replaced before its data lands opens only the new event', () async {
      await open(before: (desk) => desk.handOver(_auto));
      window.engine.addNotice(
        notice('review', {
          'event': const ReviewRef(
            kind: ReviewKind.auto,
            id: 'qn-b',
            time: _t + 300,
            stations: ['TW.HUAL'],
          ).toJson(),
        }),
      );
      await settle();
      expect(calls('fetch_history'), hasLength(2));
      await history('loading', _t - 30, _t + 150);
      await lands(_t + 270, _t + 450);
      expect(commands(), [
        {'type': 'open_auto_event', 'id': 'qn-b'},
      ]);
    });

    test('a refused fetch opens the event and is told', () async {
      await open();
      window.engine.answers['fetch_history'] = const EngineCommandException(
        'time span exceeds 6 hours',
      );
      desk.desk!.handOver(_auto);
      await settle();
      expect(commands(), hasLength(1));
      expect(query.refusal, 'time span exceeds 6 hours');
      window.engine.answers['fetch_history'] = null;
      query.submit();
      expect(query.refusal, isNull);
      await settle();
    });

    test('without picks takes the selection, and opens nothing', () async {
      await open(
        selection: ['$_es|TW.YULB'],
        before: (desk) => desk.handOver(_catalog),
      );
      expect(calls('fetch_history'), [
        fetch(_t - 30, _t + 150, ['TW.YULB.*.*']),
      ]);
      await lands(_t - 30, _t + 150);
      expect(commands(), isEmpty);
      expect(stored(), isEmpty);
    });

    test('without a station asks for one', () async {
      await open(before: (desk) => desk.handOver(_catalog));
      expect(calls('fetch_history'), isEmpty);
      expect(query.pickerOpen, isTrue);
    });

    test('without a time opens the event as it is', () async {
      await open(
        selection: ['$_es|TW.YULB'],
        before: (desk) => desk.handOver(
          const ReviewRef(
            kind: ReviewKind.saved,
            id: 'x.json',
            time: null,
            stations: [],
          ),
        ),
      );
      expect(calls('fetch_history'), isEmpty);
      expect(commands(), [
        {'type': 'open_event', 'path': 'x.json'},
      ]);
      expect(query.pickerOpen, isTrue);
    });

    test('a station edit starts from its stations', () async {
      await open(
        selection: ['$_es|TW.YULB'],
        before: (desk) => desk.handOver(_auto),
      );
      query.toggleStation('$_es|TW.HUAL');
      expect(query.stationCount, 3);
      expect(desk.desk!.query, isNull);
      await settle();
      expect(stored(), [
        {
          'history_selection': ['$_es|TW.NACB', '$_es|TW.SSLB', '$_es|TW.HUAL'],
        },
      ]);
      expect(query.stationCount, 3);
    });

    test('shows the data tab, and its earthquake once it is listed', () async {
      await open();
      desk.workspace.setLeft(tab: LeftTab.log, collapsed: true);
      desk.desk!.handOver(_catalog);
      expect(desk.workspace.state.left.tab, LeftTab.data);
      expect(desk.workspace.state.left.collapsed, isFalse);
      expect(desk.desk!.reference?.origin, isNull);
      window.engine.addNotice(
        notice('catalog', {
          'catalog': {
            'state': 'ready',
            'items': [
              {
                'id': 'us7000abcd',
                'time': _t,
                'lat': 23.9,
                'lon': 121.6,
                'depth_km': 10,
                'magnitude': 5.6,
                'mag_type': 'mww',
                'place': 'Hualien',
              },
            ],
          },
        }),
      );
      await settle();
      expect(desk.desk!.reference?.origin?.magnitude, 5.6);
    });
  });

  group('a desk opened on a range', () {
    Future<void> openOn(List<String> selection) async {
      window = FakeWindow(
        mode: WindowMode.desk,
        range: (t0: _t, t1: _t + 120),
        stored: {
          'stations': {'history_selection': selection},
        },
      );
      desk = window.scope;
      query = ReviewDeskController.attach(desk).history;
      await settle();
    }

    test('fetches it once', () async {
      await openOn(['$_es|TW.YULB']);
      expect(calls('fetch_history'), [
        fetch(_t, _t + 120, ['TW.YULB.*.*']),
      ]);
      expect((query.start, query.span), (_t.floorToDouble(), 120.0));
      window.settings.put('stations', {'history_selection': <String>[]});
      await settle();
      expect(calls('fetch_history'), hasLength(1));
    });

    test('asks for a station first', () async {
      await openOn(const []);
      expect(calls('fetch_history'), isEmpty);
      expect(query.pickerOpen, isTrue);
      expect(query.canFetch, isFalse);
    });
  });

  group("the user's query", () {
    test('is the last quarter hour to start with', () async {
      await open(selection: ['$_es|TW.YULB']);
      expect(query.start % 10, 0);
      expect(query.now - query.start, inInclusiveRange(900, 912));
      expect(query.span, 600);
      expect(query.canFetch, isTrue);
    });

    test('ends now, and never starts in the future', () async {
      await open(selection: ['$_es|TW.YULB']);
      query.setStart(query.now + 1000);
      expect(query.now - query.start, inInclusiveRange(10, 12));
      expect(query.canStepForward, isFalse);
      query.setSpan(21600);
      expect(query.range!.t1, lessThanOrEqualTo(query.now));
    });

    test(
      'follows the data until it is changed, and again once fetched',
      () async {
        await open(selection: ['$_es|TW.YULB']);
        await lands(_t, _t + 600);
        expect((query.start, query.span), (_t.floorToDouble(), 600.0));
        query
          ..setStart(_t + 100)
          ..setSpan(300);
        await lands(_t, _t + 1800);
        expect((query.start, query.span), ((_t + 100).floorToDouble(), 300.0));
        query.submit();
        await settle();
        final asked = calls('fetch_history').last;
        expect((asked['t0'], asked['t1']), (query.start, query.start + 300));
        await lands(query.start, query.start + 300);
        expect(query.span, 300);
        await lands(_t, _t + 1800);
        expect((query.start, query.span), (_t.floorToDouble(), 1800.0));
      },
    );

    test('is not sent while the engine loads', () async {
      await open(selection: ['$_es|TW.YULB']);
      await history('loading', _t, _t + 600);
      expect(query.loading, isTrue);
      expect(query.canFetch, isFalse);
    });

    test('a catalogue row sets it and asks for the stations', () async {
      await open(before: (desk) => desk.handOver(_auto));
      controller.pickTime(5000.5, 5180.5);
      expect((query.start, query.span), (5000.0, 180.0));
      expect(query.pickerOpen, isTrue);
      expect(desk.desk!.query, isNull);
      expect(desk.workspace.state.left.tab, LeftTab.data);
    });

    test('a catalogue row changes nothing while files are on show', () async {
      await open();
      final start = query.start;
      desk.desk!.setSource(DeskSource.file);
      controller.pickTime(5000, 5180);
      desk.desk!.setSource(DeskSource.history);
      controller.pickTime(5180, 5000);
      controller.pickTime(double.nan, 5000);
      expect(query.start, start);
      expect(query.pickerOpen, isFalse);
    });
  });

  test('files that load are what the desk shows', () async {
    await open();
    window.engine.addNotice(
      notice('mseed_loaded', {
        'mseed': {
          'files': ['a.mseed'],
          'channels': <Object?>[],
          't0': _t,
          't1': _t + 90,
          'traces': 1,
        },
      }),
    );
    await settle();
    expect(desk.desk!.scope, isA<DeskFileScope>());
    expect((query.start, query.span), (_t.floorToDouble(), 91.0));
    // The source tab changes only when the user picks it.
    expect(desk.desk!.source, DeskSource.history);
  });

  group('the picker', () {
    Object? answer(Map<String, Object?> args) => [
      {
        'id': _es,
        'stations': [station('TW', 'NACB'), station('TW', 'HUAL')],
        'error': null,
      },
      {'id': 'exptech-studio-fdsn', 'stations': <Object?>[], 'error': null},
    ];

    test('asks for the default region once per window', () async {
      await open(mode: PickerMode.list);
      query.pickerOpen = true;
      expect(query.listProbing, isTrue);
      await settle();
      expect(query.listProbing, isFalse);
      // An empty answer is an answer.
      query.search = 'x';
      await settle();
      expect(calls('probe_history_region'), hasLength(1));
      expect(calls('probe_history_region').single, {
        'source_ids': [_es, 'exptech-studio-fdsn'],
        'min_lat': 19.0,
        'max_lat': 27.5,
        'min_lon': 118.0,
        'max_lon': 126.2,
        't0': query.start,
        't1': query.start + 600,
      });
      window.engine.answers['probe_history_region'] = answer;
      query.step(forward: false);
      await settle();
      expect(calls('probe_history_region'), hasLength(2));
      expect(query.catalogs[_es]?.stations, hasLength(2));
      query.refresh();
      await settle();
      expect(calls('probe_history_region'), hasLength(3));
      // Another window: what was found is not known to be there.
      query
        ..pickerOpen = false
        ..step(forward: false);
      expect(query.catalogs, isEmpty);
      expect(query.listProbing, isFalse);
    });

    test('selects by station, by source and all', () async {
      await open(mode: PickerMode.list);
      window.engine.answers['probe_history_region'] = answer;
      query.pickerOpen = true;
      await settle();
      query.toggleStation('$_es|TW.NACB');
      // Before the store answered the first tap.
      query.toggleStation('$_es|TW.SSLB');
      expect(query.keys, {'$_es|TW.NACB', '$_es|TW.SSLB'});
      await settle();
      expect(query.keys, {'$_es|TW.NACB', '$_es|TW.SSLB'});
      query.toggleSource(_es);
      expect(query.keys, {'$_es|TW.NACB', '$_es|TW.SSLB', '$_es|TW.HUAL'});
      query.toggleSource(_es);
      expect(query.keys, {'$_es|TW.SSLB'});
      query.selectAvailable();
      expect(query.keys, hasLength(3));
      query.addStations([]);
      query.clearStations();
      expect(query.keys, isEmpty);
      await settle();
      expect(window.settings.section('stations')['history_selection'], isEmpty);
      // Another window's change shows here at once.
      window.settings.put('stations', {
        'history_selection': ['$_es|TW.HUAL'],
      });
      await settle();
      expect(query.keys, {'$_es|TW.HUAL'});
    });

    test('remembers map or list', () async {
      await open();
      query.pickerMode = PickerMode.list;
      expect(query.pickerMode, PickerMode.list);
      await settle();
      expect(stored(), [
        {'picker_mode': 'list'},
      ]);
      query.pickerMode = PickerMode.list;
      await settle();
      expect(stored(), hasLength(1));
    });

    test('a map adds the stations of its region', () async {
      await open();
      window.engine.answers['probe_history_region'] = answer;
      expect(await query.probe(defaultHistoryRegion), isTrue);
      expect(query.catalogs[_es]?.stations, hasLength(2));
      // The answer of a window that was left is dropped.
      final late = query.probe(defaultHistoryRegion);
      query.step(forward: false);
      expect(await late, isFalse);
      expect(query.catalogs, isEmpty);
      window.engine.answers['probe_history_region'] =
          const EngineCommandException('offline');
      expect(await query.probe(defaultHistoryRegion), isFalse);
      // The command answers although every archive failed.
      window.engine.answers['probe_history_region'] = [
        {'id': _es, 'stations': <Object?>[], 'error': 'timed out'},
      ];
      expect(await query.probe(defaultHistoryRegion), isFalse);
    });
  });

  testWidgets('a search finds stations of the world', (tester) async {
    await tester.runAsync(open);
    window.engine.answers['search_global_stations'] = [
      {
        'net': 'IU',
        'sta': 'TATO',
        'lat': 24.97,
        'lon': 121.5,
        'elev_m': 53,
        'name': 'Taipei',
        'active': true,
        'end_year': null,
      },
    ];
    query
      ..pickerOpen = true
      ..search = 't';
    await tester.pump(const Duration(milliseconds: 200));
    expect(calls('search_global_stations'), isEmpty);
    query
      ..search = 'ta'
      ..search = 'tato';
    await tester.pump(const Duration(milliseconds: 119));
    expect(calls('search_global_stations'), isEmpty);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    expect(calls('search_global_stations'), [
      {'query': 'tato', 'limit': 12},
    ]);
    expect(query.jumpTargets.single.code, 'IU.TATO');
    query.pickerOpen = false;
    expect(query.jumpTargets, isEmpty);
  });

  test('ends with the desk', () async {
    await open(before: (desk) => desk.handOver(_auto));
    expect(ReviewDeskController.attach(desk), same(controller));
    desk.dispose();
    window.engine.addNotice(
      const EngineNotice(type: 'catalog', data: {'catalog': null}),
    );
    await settle();
    expect(window.engine.calls, isNotEmpty);
  });
}
