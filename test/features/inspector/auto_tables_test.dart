import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_locate.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_tables.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_tables_controller.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';

const _grid = LocateSettings(model: 'tw_ps_h14', stationTerms: true);

/// An event with a P on each of [stations], and [over].
Map<String, Object?> _picked(
  List<String> stations, [
  Map<String, Object?> over = const {},
]) => eventView({
  'picks': [
    for (final (i, sta) in stations.indexed)
      pick('p$i', nslc: 'TW.$sta..BHZ', time: 30.0 + i),
  ],
  ...over,
});

void main() {
  group('tables are due', () {
    final known = [
      for (final sta in ['NACB', 'SSLB', 'TPUB'])
        Station.fromJson(station('TW', sta)),
    ];

    Set<String> due(
      Map<String, Object?> event, {
      LocateSettings settings = _grid,
      List<Station>? stations,
      Set<String> asked = const {},
      Set<String> held = const {},
    }) => dueTables(
      EventView.fromJson(event),
      settings,
      bundledVelocityModels,
      stations ?? known,
      asked: asked,
      held: held,
    );

    test('for a station with picks that was not asked for', () {
      final event = _picked(['NACB', 'SSLB']);
      expect(due(event), {'TW.NACB', 'TW.SSLB'});
      expect(due(event, asked: {'TW.NACB'}), {'TW.NACB', 'TW.SSLB'});
      expect(due(event, asked: {'TW.NACB', 'TW.SSLB', 'TW.TPUB'}), isEmpty);
      expect(due(_picked([])), isEmpty);
    });

    test('for the model that needs them only', () {
      expect(
        due(
          _picked(['NACB']),
          settings: const LocateSettings(
            model: 'taiwan_h14_1d',
            stationTerms: true,
          ),
        ),
        isEmpty,
      );
    });

    test('not while a job holds the event, or before it can be located', () {
      expect(due(_picked(['NACB'], {'pending': 'locating'})), isEmpty);
      expect(
        due(
          _picked(
            ['NACB'],
            {
              'prerequisites': {
                'locate': {
                  'key': 'event.need_picks',
                  'args': <String, Object?>{},
                },
              },
            },
          ),
        ),
        isEmpty,
      );
    });

    test('not when the engine would build for every station instead', () {
      expect(due(_picked(['XXXX'])), isEmpty);
      expect(due(_picked(['NACB']), stations: const []), isEmpty);
    });

    test('not for a station the engine builds none for', () {
      Station at(double? lat, double? lon) =>
          Station.fromJson({...station('TW', 'NACB'), 'lat': lat, 'lon': lon});
      final event = _picked(['NACB']);
      expect(due(event, stations: [at(43, 145)]), isEmpty);
      expect(due(event, stations: [at(null, null)]), isEmpty);
      // The tables' domain ends at 27° N; stations within a degree count.
      expect(due(event, stations: [at(27.9, 121)]), {'TW.NACB'});
    });

    test('never for more stations than a phone can hold', () {
      final names = [for (var i = 0; i <= autoTablesLimit; i++) 'S$i'];
      final stations = [
        for (final sta in names) Station.fromJson(station('TW', sta)),
      ];
      final fits = names.sublist(1);
      expect(due(_picked(names), stations: stations), isEmpty);
      expect(
        due(_picked(fits), stations: stations),
        hasLength(autoTablesLimit),
      );
      // Those of an earlier desk or event are still in memory.
      expect(
        due(_picked(fits), stations: stations, held: {'TW.S1'}),
        hasLength(autoTablesLimit),
      );
      expect(due(_picked(fits), stations: stations, held: {'TW.OLD'}), isEmpty);
    });
  });

  test('tables on the disk are there before the event is located', () {
    expect(tablesSettle, lessThan(locateSettle));
  });

  group('the desk', () {
    late FakeWindow window;
    late SettingsStore settings;
    late Set<String> held;

    Future<void> open(WidgetTester tester, {bool on = true}) async {
      settings = SettingsStore.inMemory();
      if (on) await settings.setBool(SettingKeys.autoTables3d, true);
      held = {};
      window = FakeWindow(
        mode: WindowMode.desk,
        stored: {
          'locate': {'model': 'tw_ps_h14', 'station_terms': true},
        },
      );
      AutoTablesController.attach(window.scope, settings, held: held);
      window.engine.addNotice(
        notice('stations', {
          'stations': [
            station('TW', 'NACB'),
            station('TW', 'SSLB'),
            station('TW', 'TPUB'),
          ],
        }),
      );
      await tester.pump();
    }

    Future<void> show(WidgetTester tester, Map<String, Object?> event) async {
      window.engine.addNotice(notice('event', {'event': event}));
      await tester.pump();
    }

    List<Object?> sent() => [
      for (final (command, args) in window.engine.calls)
        if (command == 'event_command') args['cmd'],
    ];

    const build = {'type': 'build_tables3d'};

    testWidgets('asks once for each new set of stations', (tester) async {
      await open(tester);
      await show(tester, _picked(['NACB']));
      await tester.pump(const Duration(seconds: 1));
      // Another station within the wait: one question for both.
      await show(tester, _picked(['NACB', 'SSLB']));
      await tester.pump(const Duration(milliseconds: 1999));
      expect(sent(), isEmpty);
      await tester.pump(const Duration(milliseconds: 1));
      expect(sent(), [build]);
      expect(held, {'TW.NACB', 'TW.SSLB'});
      // A pick moved, one more at a station that has its table, one gone.
      await show(tester, _picked(['NACB', 'SSLB', 'NACB']));
      await tester.pump(const Duration(seconds: 10));
      await show(tester, _picked(['SSLB']));
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), hasLength(1));
      await show(tester, _picked(['SSLB', 'TPUB']));
      await tester.pump(tablesSettle);
      expect(sent(), [build, build]);
    });

    testWidgets('waits until the job that holds the event is done', (
      tester,
    ) async {
      await open(tester);
      await show(tester, _picked(['NACB']));
      await tester.pump(const Duration(seconds: 1));
      await show(tester, _picked(['NACB'], {'pending': 'picking'}));
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), isEmpty);
      await show(tester, _picked(['NACB']));
      await tester.pump(tablesSettle);
      expect(sent(), [build]);
    });

    testWidgets('asks for nothing until it is switched on', (tester) async {
      await open(tester, on: false);
      await show(tester, _picked(['NACB']));
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), isEmpty);
      await settings.setBool(SettingKeys.autoTables3d, true);
      await tester.pump(const Duration(seconds: 1));
      // Off again before it asked.
      await settings.setBool(SettingKeys.autoTables3d, false);
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), isEmpty);
      await settings.setBool(SettingKeys.autoTables3d, true);
      await tester.pump(tablesSettle);
      expect(sent(), [build]);
    });

    testWidgets('asks once the 3-D model is chosen', (tester) async {
      await open(tester);
      window.settings
        ..put('locate', {'model': 'taiwan_h14_1d', 'station_terms': true})
        ..notify();
      await show(tester, _picked(['NACB']));
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), isEmpty);
      window.settings
        ..put('locate', {'model': 'tw_ps_h14', 'station_terms': true})
        ..notify();
      await tester.pump();
      await tester.pump(tablesSettle);
      expect(sent(), [build]);
    });

    testWidgets('asks again on another desk, and stops with its own', (
      tester,
    ) async {
      await open(tester);
      await show(tester, _picked(['NACB']));
      await tester.pump(tablesSettle);
      final second = FakeWindow(
        mode: WindowMode.desk,
        stored: {
          'locate': {'model': 'tw_ps_h14', 'station_terms': true},
        },
      );
      AutoTablesController.attach(second.scope, settings, held: held);
      second.engine
        ..addNotice(
          notice('stations', {
            'stations': [station('TW', 'NACB')],
          }),
        )
        ..addNotice(
          notice('event', {
            'event': _picked(['NACB']),
          }),
        );
      await show(tester, _picked(['TPUB']));
      window.scope.dispose();
      await tester.pump(const Duration(seconds: 10));
      expect(sent(), [build]);
      expect(second.engine.lastArgs('event_command')?['cmd'], build);
      expect(held, {'TW.NACB'});
    });

    // The desktop's rule: its automatic location looks at the picks and the
    // solver, never at the tables.
    testWidgets('does not locate again when the tables are ready', (
      tester,
    ) async {
      await open(tester);
      AutoLocateController.attach(window.scope);
      Map<String, Object?> event(int ready) => _picked(
        ['NACB'],
        {
          'fallback_1d': true,
          'origin': {
            ...eventView()['origin']! as Map<String, Object?>,
            'velocity_model': 'TW-PS-H14 3-D + station terms',
          },
          'tables': {
            'requested': 1,
            'ready': ready,
            'pending': 1 - ready,
            'building': 1 - ready,
            'failed': 0,
          },
        },
      );
      await show(tester, event(0));
      await tester.pump(tablesSettle);
      await show(tester, event(1));
      await tester.pump(const Duration(seconds: 30));
      expect(sent(), [build]);
    });
  });
}
