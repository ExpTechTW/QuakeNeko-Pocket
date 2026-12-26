import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

import '../notices.dart';

void main() {
  test('a view reads whole', () {
    final view = EventView.fromJson(
      eventView({
        'pending': 'picking',
        'progress': {
          'stage': 'picking',
          'done': 2,
          'total': 8,
          'rows': [
            {'station': 'TW.NACB', 'state': 'running', 't': 30, 'error': null},
            {
              'station': 'TW.SSLB',
              'state': 'failed',
              't': null,
              'error': 'no data',
            },
            {'station': 'TW.YULB', 'state': 'waiting', 't': null},
          ],
        },
        'prerequisites': {
          'locate': {
            'key': 'event.need_picks',
            'args': {'have': 3},
          },
          'autopick': null,
          'magnitudes': null,
        },
      }),
    );
    expect((view.revision, view.dirty, view.currentId), (3, true, 'e1'));
    expect(view.scope!.channels, ['TW.NACB..BHZ']);
    expect(view.picks.map((pick) => pick.id), ['p1', 'p2', 'p3']);
    expect(view.picks.first.polarity, Polarity.up);
    expect(view.picks.first.isManual, isFalse);
    expect(view.otherPicks.single.eventId, isNull);
    expect(view.unassociated, 1);
    expect(view.origin!.located, isTrue);
    expect(view.origin!.depthSource, DepthSource.free);
    expect(view.currentEvent!.magnitude!.lowerBound, isTrue);
    expect(view.progress!.stageId, JobStage.picking);
    expect(view.progress!.rows.map((row) => row.state), [
      RowState.running,
      RowState.failed,
      RowState.waiting,
    ]);
    expect(view.prerequisites.locate!.key, 'event.need_picks');
    expect(view.time, 25.5);
  });

  test('the workspace fields are filled in when the sender left them out', () {
    final view = EventView.fromJson({
      'revision': 3,
      'picks': [
        {'nslc': 'TW.NACB..BHZ', 'phase': 'P', 'time': 30, 'source': 'manual'},
      ],
    });
    expect(view.currentId, 'current');
    expect(view.picks.single.id, 'TW.NACB..BHZ|P|30');
    expect(view.picks.single.eventId, 'current');
    expect(view.picks.single.isManual, isTrue);
    expect(view.otherPicks, isEmpty);
    expect(view.unassociated, 0);
    expect(view.events, const [
      WorkspaceEvent(
        id: 'current',
        number: 1,
        time: 30,
        nPicks: 1,
        nStations: 1,
      ),
    ]);
  });

  test('an explicit null event stays unassociated', () {
    final view = EventView.fromJson({
      'current_id': 'e4',
      'picks': [pick('a', event: null)],
      'other_picks': [pick('b', event: null), pick('c', event: 'e2')],
    });
    expect(view.picks.single.eventId, isNull);
    expect(view.unassociated, 1);
  });

  test('the current entry is brought up to date from the view', () {
    final view = EventView.fromJson(
      eventView({
        'reference': {
          'time': 24,
          'lat': 23.8,
          'lon': 121.5,
          'depth_km': 10,
          'magnitude': 4.4,
          'place': 'Hualien',
          'catalog_id': 'us1',
        },
        'magnitudes': [
          {'mag_type': 'mb', 'value': 4.4, 'n': 3, 'preferred': false},
          {
            'mag_type': 'ML',
            'value': 4.1,
            'n': 5,
            'preferred': true,
            'lower_bound': false,
          },
        ],
      }),
    );
    final updated = view.withCurrentEvent();
    final item = updated.currentEvent!;
    expect((item.number, item.nPicks, item.nStations), (1, 3, 2));
    expect((item.located, item.quality, item.depthKm), (true, 'B', 15));
    expect(item.magnitude, const HeadlineMagnitude(value: 4.1, type: 'ML'));
    expect((item.reference, item.edited), ('us1', true));

    // An event the list does not have goes last, numbered after the others.
    final added = view.copyWith(currentId: 'e7').withCurrentEvent();
    expect(added.events.map((event) => (event.id, event.number)), [
      ('e1', 1),
      ('e7', 2),
    ]);
  });

  test('a new event says what it needs first', () {
    expect(EventView.empty.currentEvent!.id, 'e1');
    expect(
      EventView.empty.prerequisites.magnitudes,
      const MessageView(key: 'event.locate_first'),
    );
    expect(EventView.empty.time, isNull);
  });

  test('the depth-phase summary says measured, undetermined, or not run', () {
    DepthPhasesSummary? read(Object? summary) => EventView.fromJson(
      eventView({
        'origin': {'time': 1, 'depth_phases': summary},
      }),
    ).origin!.depthPhases;
    expect(read(null), isNull);
    expect(
      read({'n_stations': 6, 'depth_km': 31.5, 'uncertainty_km': 2}),
      const DepthPhasesMeasured(nStations: 6, depthKm: 31.5, uncertaintyKm: 2),
    );
    expect(
      read({
        'reason': {'key': 'depth.too_few', 'args': <String, Object?>{}},
      }),
      const DepthPhasesUndetermined(MessageView(key: 'depth.too_few')),
    );
  });
}
