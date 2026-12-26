/// Ported from `event/list.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

PickItem _pick(
  String id, {
  double time = 100,
  String? event,
  String nslc = 'TW.NACB..BHZ',
}) => PickItem(
  id: id,
  eventId: event,
  nslc: nslc,
  phase: 'P',
  time: time,
  uncertainty: null,
  weight: 0,
  polarity: Polarity.unknown,
  source: 'Automatic',
  method: 'auto',
  probability: 0.87,
);

EventView _view(
  List<WorkspaceEvent> events, {
  String current = 'e1',
  bool dirty = false,
  List<PickItem> others = const [],
}) => EventView(
  events: events,
  currentId: current,
  dirty: dirty,
  otherPicks: others,
);

void main() {
  final tw = lookupAppLocalizations(AppLanguage.zhTW.locale);

  EventListRow only(WorkspaceEvent item) => eventListRows(_view([item])).single;

  test('an unlocated event is never also stale', () {
    expect(
      eventChips(const WorkspaceEvent(id: 'e1', number: 1, originStale: true)),
      [EventChip.unlocated],
    );
    expect(
      eventChips(const WorkspaceEvent(id: 'e1', number: 1, located: true)),
      isEmpty,
    );
    expect(
      eventChips(
        const WorkspaceEvent(
          id: 'e1',
          number: 1,
          located: true,
          originStale: true,
        ),
      ),
      [EventChip.stale],
    );
  });

  test('dirty, catalogue and automatic come in that order', () {
    expect(
      eventChips(
        const WorkspaceEvent(
          id: 'e1',
          number: 1,
          located: true,
          dirty: true,
          reference: 'cwa2024001',
          autoId: 'a1',
        ),
      ),
      [EventChip.dirty, EventChip.catalog, EventChip.auto],
    );
  });

  test('rows are in number order, with the current one marked', () {
    final rows = eventListRows(
      _view(const [
        WorkspaceEvent(id: 'e3', number: 3),
        WorkspaceEvent(id: 'e1', number: 1),
        WorkspaceEvent(id: 'e2', number: 2, dirty: true),
      ], current: 'e2'),
    );
    expect([for (final row in rows) row.label], ['#1', '#2', '#3']);
    expect([for (final row in rows) row.current], [false, true, false]);
  });

  test('a row writes its magnitude, depth and quality', () {
    final row = only(
      const WorkspaceEvent(
        id: 'e1',
        number: 1,
        located: true,
        depthKm: 14.4,
        magnitude: HeadlineMagnitude(value: 4.624, type: 'ML'),
        quality: 'B',
      ),
    );
    expect(row.magnitude, 'ML 4.6');
    expect(row.magnitudeTitle(tw), 'ML 4.62');
    expect(row.depth(tw), '14 km');
    expect(row.quality, 'B');
    expect(row.epicentre, isNull);
  });

  test('a held depth says where it came from', () {
    String depth(double? km, DepthSource source) => only(
      WorkspaceEvent(
        id: 'e1',
        number: 1,
        located: true,
        depthKm: km,
        depthFixed: true,
        depthSource: source,
      ),
    ).depth(tw);
    expect(depth(33, DepthSource.conventional), '33 km（固定）');
    expect(depth(48.6, DepthSource.seismicityPrior), '49 km（區域歷史深度）');
    expect(depth(10, DepthSource.user), '10 km（手動固定）');
    expect(depth(null, DepthSource.user), '—');
  });

  test('what an event does not have yet is a dash', () {
    final row = only(
      const WorkspaceEvent(
        id: 'e1',
        number: 1,
        magnitude: HeadlineMagnitude(
          value: double.nan,
          type: 'ML',
          lowerBound: true,
          warnings: [MessageView(key: 'event.mag_warning.few_stations')],
        ),
        quality: '',
      ),
    );
    expect(row.time, isNull);
    expect(row.magnitude, '—');
    expect(row.magnitudeTitle(tw), isNull);
    expect(row.magnitudeLowerBound, isFalse);
    expect(row.magnitudeWarnings, isEmpty);
    expect(row.depth(tw), '—');
    expect(row.quality, '—');
  });

  test('a lower bound is marked, explained, and keeps its warnings', () {
    const few = MessageView(
      key: 'event.mag_warning.few_stations',
      args: {'n': '2'},
    );
    final row = only(
      const WorkspaceEvent(
        id: 'e1',
        number: 1,
        located: true,
        magnitude: HeadlineMagnitude(
          value: 6.58,
          type: 'Mw',
          lowerBound: true,
          warnings: [few],
        ),
      ),
    );
    expect(row.magnitude, 'Mw ≥6.6');
    expect(row.magnitudeTitle(tw), 'Mw ≥6.58\n下限值：此規模在大地震時會飽和，實際規模可能更大');
    expect(row.magnitudeWarnings, [few]);
  });

  test('only picks without an event are unassociated, earliest first', () {
    final picks = unassociatedPicks(
      _view(
        const [],
        others: [
          _pick('a', time: 30),
          _pick('b', time: 10, event: 'e2'),
          _pick('x', time: double.nan),
          _pick('c', time: 20),
          _pick('d', time: 20),
        ],
      ),
    );
    expect([for (final pick in picks) pick.id], ['c', 'd', 'a', 'x']);
  });

  test('the edits a removal would lose', () {
    final view = _view(const [
      WorkspaceEvent(id: 'e3', number: 3, dirty: true),
      WorkspaceEvent(id: 'e1', number: 1),
      WorkspaceEvent(id: 'e2', number: 2),
    ], dirty: true);
    expect(dirtyNumbers(view), [1, 3]);
    expect(dirtyNumbers(view, {'e2', 'e3'}), [3]);
    expect(dirtyNumbers(view, {'e2'}), isEmpty);
    expect(dirtyNumbers(null), isEmpty);
  });

  test('150 s around an event, inside the loaded range', () {
    expect(eventFocusWindow(null), isNull);
    expect(eventFocusWindow(1000), (t0: 975.0, t1: 1125.0));
    expect(eventFocusWindow(1000, (t0: 990, t1: 2000)), (
      t0: 990.0,
      t1: 1140.0,
    ));
    expect(eventFocusWindow(1950, (t0: 1000, t1: 2000)), (
      t0: 1850.0,
      t1: 2000.0,
    ));
    expect(eventFocusWindow(1050, (t0: 1000, t1: 1100)), (
      t0: 1000.0,
      t1: 1100.0,
    ));
  });

  test('a summary leaves out unlocated and unreliable events', () {
    final view = _view(const [
      WorkspaceEvent(id: 'e1', number: 1, located: true),
      WorkspaceEvent(id: 'e2', number: 2),
      WorkspaceEvent(id: 'e4', number: 4, located: true, unreliable: true),
      WorkspaceEvent(id: 'e5', number: 5, located: true),
    ]);
    expect([for (final row in locatedEventRows(view)) row.id], ['e1', 'e5']);
  });
}
