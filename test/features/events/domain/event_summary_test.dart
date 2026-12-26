import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';

import '../../../core/engine/notices.dart';
import '../support.dart';

CatalogView _catalog({int rows = 0, Map<String, Object?>? message}) =>
    CatalogView.fromJson({
      'state': 'ready',
      'items': [
        for (var i = 0; i < rows; i += 1) {'id': 'c$i'},
      ],
      'fetched_at': at,
      'message': message,
    });

SavedEventsView _saved(List<Map<String, Object?>> items) =>
    SavedEventsView.fromJson({'dir': '/events', 'items': items});

MonitorView _monitor(String state, String? error) =>
    MonitorView.fromJson({...runningMonitor, 'state': state, 'error': error});

void main() {
  test("counts each group's rows, none for a list not received yet", () {
    List<int> counts({
      List<AutoEventItem> events = const [],
      CatalogView? catalog,
      SavedEventsView? saved,
    }) => [
      for (final group in EventGroup.values)
        groupCount(group, autoEvents: events, catalog: catalog, saved: saved),
    ];
    expect(counts(), [0, 0, 0]);
    expect(
      counts(
        events: [
          auto('a'),
          auto('b', {'status': 'withdrawn'}),
          auto('c'),
        ],
        catalog: _catalog(rows: 5),
        saved: _saved([
          {'path': 'a'},
          {'path': 'b'},
        ]),
      ),
      [3, 5, 2],
    );
  });

  test('a failed catalogue fetch and a monitor in error are failures', () {
    const failed = MessageView(
      key: 'catalog.fetch_failed',
      args: {'text': 'HTTP 502'},
    );
    expect(groupErrors(catalog: null, monitor: null), isEmpty);
    expect(
      groupErrors(catalog: _catalog(), monitor: _monitor('running', null)),
      isEmpty,
    );
    expect(
      groupErrors(
        catalog: _catalog(
          message: {
            'key': failed.key,
            'args': {'text': 'HTTP 502'},
          },
        ),
        monitor: _monitor('error', ' boom '),
      ),
      {
        EventGroup.auto: (message: null, text: 'boom'),
        EventGroup.catalog: (message: failed, text: null),
      },
    );
    // Without its text it still counts; the page words it.
    expect(groupErrors(catalog: null, monitor: _monitor('error', '')), {
      EventGroup.auto: (message: null, text: null),
    });
    // A text left behind outside the error state does not.
    expect(
      groupErrors(catalog: null, monitor: _monitor('stopped', 'old')),
      isEmpty,
    );
  });

  test('an event is open once it has a source, an origin or picks', () {
    expect(hasOpenedEvent(null), isFalse);
    expect(hasOpenedEvent(view()), isFalse);
    for (final over in <Map<String, Object?>>[
      {'auto_id': 'a'},
      {'reference': reference()},
      {'path': 'x.json'},
      {'origin': origin()},
      {'picks': threePicks.sublist(0, 1)},
    ]) {
      expect(hasOpenedEvent(view(over)), isTrue, reason: '$over');
    }
  });

  group('the summary of', () {
    test('an automatic event is its row', () {
      final items = [
        auto('a', {'revision': 3}),
        auto('b', {
          'status': 'final',
          'place': '花蓮縣秀林鄉',
          'magnitude': {'value': 4.1, 'type': 'ML'},
        }),
        auto('c', {'status': 'withdrawn', 'magnitude': null}),
      ];
      // The view's own origin and picks differ: the card says what the row
      // says.
      final summary = EventSummary.of(
        view({
          'auto_id': 'a',
          'origin': origin({'depth_km': 30}),
          'picks': threePicks,
        }),
        items,
      );
      expect(summary.source, EventGroup.auto);
      expect(summary.row, items.first);
      expect(summary.magnitude, 'ML 3.4');
      expect(summary.magnitudeLowerBound, isFalse);
      expect(summary.magnitudeWarnings, isEmpty);
      expect(summary.time, at);
      expect(summary.place, '23.85°N 121.60°E');
      expect(summary.depthKm, 12);
      expect(summary.depthFixed, isFalse);
      expect(summary.quality, 'B');
      expect((summary.picks, summary.stations), (14, 8));

      final finished = EventSummary.of(view({'auto_id': 'b'}), items);
      expect(finished.place, '花蓮縣秀林鄉');
      expect(finished.magnitude, 'ML 4.1');
      final withdrawn = EventSummary.of(view({'auto_id': 'c'}), items);
      expect(withdrawn.magnitude, '—');
      expect(withdrawn.row?.status, AutoEventStatus.withdrawn);
    });

    test('an automatic event whose row is gone is the event', () {
      final summary = EventSummary.of(
        view({
          'auto_id': 'gone',
          'origin': origin(),
          'picks': threePicks,
          'magnitudes': [
            magnitude('Mw', 3.9),
            magnitude('ML', 3.62, {'preferred': true}),
          ],
        }),
        [auto('a')],
      );
      expect(summary.source, EventGroup.auto);
      expect(summary.row, isNull);
      expect(summary.magnitude, 'ML 3.6');
      expect(summary.time, at + 1);
      expect(summary.place, '23.95°N 121.60°E');
      expect(summary.depthKm, 14.6);
      expect(summary.depthSource, DepthSource.free);
      expect((summary.picks, summary.stations), (3, 2));

      // The engine's headline, whichever row it marks: a saturated one too.
      final large = EventSummary.of(
        view({
          'auto_id': 'gone',
          'origin': origin(),
          'magnitudes': [
            magnitude('Mj', 7.9, {'preferred': false}),
            magnitude('Mwp', 7.62, {
              'lower_bound': true,
              'bound_reason': 'mwp_saturation',
              'preferred': true,
            }),
          ],
        }),
        [auto('a')],
      );
      expect(large.magnitude, 'Mwp ≥7.6');
      expect(large.magnitudeLowerBound, isTrue);
    });

    test('a catalogue earthquake is its reference until it is located', () {
      final loaded = EventSummary.of(view({'reference': reference()}), []);
      expect(loaded.source, EventGroup.catalog);
      expect(loaded.magnitude, 'mb 4.2');
      expect(loaded.time, at - 60);
      expect(loaded.place, 'Hualien, Taiwan');
      expect(loaded.depthKm, 12.5);
      expect(loaded.quality, isNull);
      expect((loaded.picks, loaded.stations), (null, null));

      final located = EventSummary.of(
        view({
          'reference': reference(),
          'origin': origin(),
          'picks': threePicks,
          'magnitudes': [magnitude('ML', 4.6)],
        }),
        [],
      );
      expect(located.magnitude, 'ML 4.6');
      expect(located.time, at + 1);
      expect(located.depthKm, 14.6);
      // The catalogue's place name stays the place.
      expect(located.place, 'Hualien, Taiwan');
      expect((located.picks, located.stations), (3, 2));

      final bare = EventSummary.of(
        view({
          'reference': reference({
            'magnitude': null,
            'depth_km': null,
            'place': ' ',
          }),
        }),
        [],
      );
      expect(bare.magnitude, '—');
      expect(bare.depthKm, isNull);
      expect(bare.place, '23.50°N 121.40°E');
    });

    test('a depth the locator held is marked, a catalogue one is not', () {
      final held = EventSummary.of(
        view({
          'reference': reference(),
          'origin': origin({'depth_km': 33, 'depth_fixed': true}),
        }),
        [],
      );
      expect((held.depthKm, held.depthFixed), (33, true));
      final fallback = EventSummary.of(
        view({
          'reference': reference(),
          'origin': origin({'depth_km': null, 'depth_fixed': true}),
        }),
        [],
      );
      expect((fallback.depthKm, fallback.depthFixed), (12.5, false));
    });

    test('a saved event is the file, before what it was made from', () {
      final summary = EventSummary.of(
        view({
          'path': '20240229T000001Z_early.json',
          'auto_id': 'a',
          'reference': reference(),
          'origin': origin(),
          'picks': threePicks,
        }),
        [auto('a')],
      );
      expect(summary.source, EventGroup.saved);
      expect(summary.row, isNull);
      expect(summary.picks, 3);
      expect(summary.magnitude, 'mb 4.2');
    });

    test('an event without a source has the epicentre as its place', () {
      final summary = EventSummary.of(
        view({
          'origin': origin({'quality': ' '}),
          'picks': threePicks,
        }),
        [],
      );
      expect(summary.source, isNull);
      expect(summary.quality, isNull);
      expect(summary.place, '23.95°N 121.60°E');
      expect(EventSummary.of(view(), []).place, '—');
    });

    test("carries the headline magnitude's warnings", () {
      const few = MessageView(
        key: 'event.mag_warning.few_stations',
        args: {'n': '2'},
      );
      final flagged = auto('a', {
        'magnitude': {
          'value': 6.3,
          'type': 'Mw',
          'lower_bound': true,
          'warnings': [fewStations],
        },
      });
      final fromRow = EventSummary.of(view({'auto_id': 'a'}), [flagged]);
      expect(fromRow.magnitude, 'Mw ≥6.3');
      expect(fromRow.magnitudeLowerBound, isTrue);
      expect(fromRow.magnitudeWarnings, [few]);
      final fromView = EventSummary.of(
        view({
          'origin': origin(),
          'magnitudes': [
            magnitude('Mw', 6.3, {
              'warnings': [fewStations],
              'preferred': true,
            }),
            magnitude('Mpd', 6.1, {'preferred': false}),
          ],
        }),
        [],
      );
      expect(fromView.magnitudeWarnings, [few]);
      // A catalogue reference's magnitude carries none.
      expect(
        EventSummary.of(view({'reference': reference()}), []).magnitudeWarnings,
        isEmpty,
      );
    });
  });

  test('reviewed automatic events are the ones a saved event names', () {
    Map<String, Object?> from(String kind, String id) => {
      'path': '$id.json',
      'source': {'kind': kind, 'id': id},
    };
    expect(reviewedAutoIds(null), isEmpty);
    expect(reviewedAutoIds(_saved([])), isEmpty);
    expect(
      reviewedAutoIds(
        _saved([
          from('auto', 'qn-a'),
          {'path': 'x', 'source': null},
          from('auto', 'qn-b'),
          from('auto', 'qn-a'),
          from('auto', '  '),
          from('catalog', 'us1'),
        ]),
      ),
      {'qn-a', 'qn-b'},
    );
  });

  test('a saved event has an epicentre only with both coordinates', () {
    ({double lat, double lon})? of(Object? lat, Object? lon) => savedEpicentre(
      _saved([
        {'path': 'a', 'lat': lat, 'lon': lon},
      ]).items.single,
    );
    expect(of(23.85, 121.6), (lat: 23.85, lon: 121.6));
    expect(of(0, 0), (lat: 0.0, lon: 0.0));
    expect(of(null, null), isNull);
    expect(of(23.85, null), isNull);
  });

  test('the open file is found by the end of its path', () {
    final item = _saved([
      {'path': '/data/events/2026/a.json'},
    ]).items.single;
    expect(isOpenFile(item, view({'path': '2026/a.json'})), isTrue);
    expect(isOpenFile(item, view({'path': 'b.json'})), isFalse);
    expect(isOpenFile(item, view()), isFalse);
    expect(isOpenFile(item, null), isFalse);
  });
}
