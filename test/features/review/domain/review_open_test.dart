import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/review/domain/review_open.dart';

/// `useOpenInManual.test.ts` of the desktop, and what an event is handed over
/// as.
void main() {
  const t = 1709164800.25;
  const now = 1709200000.6;
  const live = TimeWindow.live(600);

  test('opens on the review window around the origin time', () {
    expect(manualRange(t, live, now), (t0: t - 30, t1: t + 150));
  });

  test('without an origin time, opens on the fixed window shown', () {
    const fixed = TimeWindow.fixed(t, t + 120);
    expect(manualRange(null, fixed, now), (t0: t, t1: t + 120));
    expect(manualRange(double.nan, fixed, now), (t0: t, t1: t + 120));
  });

  test('else on the last span, 5 min to 1 h, before now', () {
    final end = now.floorToDouble();
    expect(manualRange(null, live, now), (t0: end - 600, t1: end));
    expect(manualRange(null, const TimeWindow.live(30), now), (
      t0: end - 300,
      t1: end,
    ));
    expect(manualRange(null, const TimeWindow.live(86400), now), (
      t0: end - 3600,
      t1: end,
    ));
  });

  test('an automatic event is handed over with its picked stations', () {
    final view = EventView.fromJson(const {
      'current_id': 'e1',
      'auto_id': 'qn-a',
      'events': <Object?>[],
      'picks': [
        {'nslc': 'TW.NACB..BHZ', 'phase': 'P', 'time': t + 4},
        {'nslc': 'TW.NACB..BHN', 'phase': 'S', 'time': t + 7},
      ],
    });
    final ref = reviewRefOfView(view);
    expect(ref?.kind, ReviewKind.auto);
    expect(ref?.id, 'qn-a');
    expect(ref?.time, t + 4);
    expect(ref?.stations, ['TW.NACB']);
  });

  test('an event that names nothing is not handed over', () {
    expect(
      reviewRefOfView(
        EventView.fromJson(const {'current_id': 'e1', 'events': <Object?>[]}),
      ),
      isNull,
    );
  });
}
