/// Ported from `event/autoLocate.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_locate.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';

const _models = bundledVelocityModels;
const _h14 = LocateSettings(model: 'taiwan_h14_1d', stationTerms: true);

/// A located event after an edit of its S pick, [s].
Map<String, Object?> _stale([
  double s = 41,
  Map<String, Object?> over = const {},
]) => eventView({
  'picks': [
    pick('p1'),
    pick('p2', nslc: 'TW.SSLB..BHZ', time: 34),
    pick('p3', phase: 'S', time: s),
  ],
  'origin_stale': true,
  ...over,
});

void main() {
  group('a location is due', () {
    String? due(
      Map<String, Object?> json, {
      LocateSettings settings = _h14,
      String? lastAttempt,
    }) => dueLocate(
      EventView.fromJson(json),
      settings,
      _models,
      lastAttempt: lastAttempt,
    );

    test('without an origin, and after an edit', () {
      final key = due(eventView({'origin': null}));
      expect(key, isNotNull);
      // A location that failed is not tried again with the same inputs.
      expect(due(eventView({'origin': null}), lastAttempt: key), isNull);
      expect(due(_stale(41.5), lastAttempt: due(_stale())), isNotNull);
    });

    test('not for a clean event, a running job or a missing pick', () {
      expect(due(eventView()), isNull);
      expect(due(_stale(41, {'pending': 'picking'})), isNull);
      expect(
        due(
          _stale(41, {
            'prerequisites': {
              'locate': {
                'key': 'event.need_picks',
                'args': <String, Object?>{},
              },
            },
          }),
        ),
        isNull,
      );
      expect(dueLocate(null, _h14, _models, lastAttempt: null), isNull);
    });

    test('after another model was chosen', () {
      expect(
        due(eventView(), settings: const LocateSettings(model: 'taiwan_1d')),
        isNotNull,
      );
    });
  });

  test('station terms count only for a model that has them', () {
    const asked = LocateSettings(model: 'jma2001', stationTerms: true);
    expect(effectiveLocate(asked, _models).stationTerms, isFalse);
    expect(effectiveLocate(_h14, _models).stationTerms, isTrue);
  });

  group('an origin was located', () {
    bool located(String name, String model, {bool terms = false}) =>
        locatedWith(
          name,
          LocateSettings(model: model, stationTerms: terms),
          _models,
        );

    test('with the chosen model, by its id or its name', () {
      expect(located('taiwan_h14_1d', 'taiwan_h14_1d', terms: true), isTrue);
      expect(
        located('Taiwan H14 1-D + station terms', 'taiwan_h14_1d', terms: true),
        isTrue,
      );
      expect(located('Taiwan H14 1-D', 'taiwan_h14_1d'), isTrue);
      expect(located('Taiwan H14 1-D', 'taiwan_h14_1d', terms: true), isFalse);
      expect(
        located('Taiwan H14 1-D + station terms', 'taiwan_h14_1d'),
        isFalse,
      );
      expect(located('Taiwan H14 1-D', 'taiwan_1d'), isFalse);
      expect(located('', 'taiwan_h14_1d'), isFalse);
    });

    test('with a global table in its place', () {
      for (final global in ['AK135', 'IASP91']) {
        for (final model in ['taiwan_h14_1d', 'tw_ps_h14', 'swarm_default']) {
          expect(located(global, model), isTrue, reason: '$global $model');
        }
      }
      expect(located('PREM', 'taiwan_h14_1d'), isFalse);
    });

    test('with the model of another region in its place', () {
      expect(located('JMA2001', 'taiwan_h14_1d', terms: true), isTrue);
      expect(located('NEIC WUS', 'swarm_default'), isTrue);
      expect(located('Taiwan 1-D', 'jma2020c'), isTrue);
      // Another model of the same region is another solver.
      expect(located('JMA2001', 'jma2020a'), isFalse);
      // A stand-in has no station terms and is never 3-D or generic.
      expect(located('Taiwan H14 1-D + station terms', 'jma2001'), isFalse);
      expect(located('TW-PS-H14 3-D', 'jma2001'), isFalse);
      expect(located('Swarm default', 'taiwan_h14_1d'), isFalse);
      expect(locatedWith('JMA2001', _h14, const []), isFalse);
    });
  });

  group('the desk', () {
    late FakeWindow window;
    late AutoLocateController auto;

    void open(WindowMode mode) {
      window = FakeWindow(mode: mode);
      auto = AutoLocateController.attach(window.scope);
    }

    Future<void> show(WidgetTester tester, Map<String, Object?> event) async {
      window.engine.addNotice(notice('event', {'event': event}));
      await tester.pump();
    }

    List<Object?> sent() => [
      for (final (command, args) in window.engine.calls)
        if (command == 'event_command') args['cmd'],
    ];

    final locate = {
      'type': 'locate',
      'model': 'taiwan_h14_1d',
      'station_terms': true,
    };

    testWidgets('locates once, 5 s after the last edit', (tester) async {
      open(WindowMode.desk);
      await show(tester, _stale());
      expect(auto.seconds.value, 5);
      await tester.pump(const Duration(seconds: 1));
      expect(auto.seconds.value, 4);
      // Another view of the same inputs does not start the wait again.
      await show(tester, _stale(41, {'dirty': false, 'revision': 4}));
      expect(auto.seconds.value, 4);
      await tester.pump(const Duration(seconds: 2));
      await show(tester, _stale(41.5));
      expect(auto.seconds.value, 5);
      await tester.pump(const Duration(milliseconds: 4999));
      expect(sent(), isEmpty);
      await tester.pump(const Duration(milliseconds: 1));
      expect(sent(), [locate]);
      expect(auto.seconds.value, isNull);
      // It failed: the same inputs wait for nothing.
      await show(tester, _stale(41.5));
      await tester.pump(const Duration(seconds: 15));
      expect(sent(), hasLength(1));
    });

    testWidgets('waits for nothing while a job runs', (tester) async {
      open(WindowMode.desk);
      await show(tester, _stale());
      await tester.pump(const Duration(seconds: 2));
      await show(tester, _stale(41, {'pending': 'picking'}));
      expect(auto.seconds.value, isNull);
      await tester.pump(const Duration(seconds: 15));
      expect(sent(), isEmpty);
      await show(tester, _stale());
      expect(auto.seconds.value, 5);
      await tester.pump(const Duration(seconds: 5));
      expect(sent(), [locate]);
    });

    testWidgets('locates at once when it is asked to', (tester) async {
      open(WindowMode.desk);
      await show(tester, _stale());
      auto.locateNow();
      expect(auto.seconds.value, isNull);
      await show(tester, _stale());
      await tester.pump(const Duration(seconds: 15));
      expect(sent(), [locate]);
    });

    testWidgets('locates again with a model that was just chosen', (
      tester,
    ) async {
      open(WindowMode.desk);
      await show(tester, eventView());
      expect(auto.seconds.value, isNull);
      window.settings
        ..put('locate', {'model': 'taiwan_1d', 'station_terms': false})
        ..notify();
      await tester.pump();
      expect(auto.seconds.value, 5);
      await tester.pump(const Duration(seconds: 5));
      expect(sent(), [
        {'type': 'locate', 'model': 'taiwan_1d', 'station_terms': false},
      ]);
    });

    testWidgets('stops with its window', (tester) async {
      open(WindowMode.desk);
      await show(tester, _stale());
      window.scope.dispose();
      await tester.pump(const Duration(seconds: 15));
      expect(sent(), isEmpty);
    });

    testWidgets('is alone in it: the monitor wall never does', (tester) async {
      open(WindowMode.live);
      await show(tester, _stale());
      expect(auto.seconds.value, isNull);
      await tester.pump(const Duration(seconds: 15));
      expect(sent(), isEmpty);
    });
  });
}
