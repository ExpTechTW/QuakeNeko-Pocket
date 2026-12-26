import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/features/map/domain/map_focus.dart';

import '../map_fixtures.dart';

void main() {
  test('shows the origin before the catalogue, never less than 25 km', () {
    expect(eventFocus(null), isNull);
    expect(eventFocus(EventView.empty), isNull);
    expect(
      eventFocus(
        eventOf({'origin': originJson(), 'reference': referenceJson()}),
      ),
      (at: (lat: 23.95, lon: 121.6), radiusKm: focusMinKm),
    );
    expect(eventFocus(eventOf({'origin': originJson(erh: 40)}))!.radiusKm, 40);
    expect(
      eventFocus(
        eventOf({
          'origin': originJson(lon: null),
          'reference': referenceJson(),
        }),
      ),
      (at: (lat: 23.9, lon: 121.62), radiusKm: focusMinKm),
    );
    const focus = (at: (lat: 23.95, lon: 121.6), radiusKm: 25.0);
    for (final point in focusPoints(focus)) {
      expect(distanceKm(focus.at, point), closeTo(25, 1e-6));
    }
  });

  test('goes back to the newest automatic event', () {
    expect(latestAutoFocus(const []), isNull);
    expect(
      latestAutoFocus([
        auto('nowhere', 10, lat: null),
        auto('gone', 20, status: 'withdrawn', lat: 22),
        auto('kept', 30, lat: 23),
      ])!.at.lat,
      23,
    );
    expect(
      latestAutoFocus([auto('gone', 20, status: 'withdrawn', lat: 22)])!.at.lat,
      22,
    );
  });

  test('fits once when an event is opened, loaded or first located', () {
    var memo = fitStart;
    (bool, bool) step(EventView? event) {
      final next = fitTrigger(memo, event);
      memo = next.memo;
      return (next.fit, next.exited);
    }

    const nothing = (false, false);
    const fit = (true, false);
    const exited = (false, true);
    final reference = referenceJson();

    expect(step(EventView.empty), nothing);
    expect(memo, fitStart);
    // A catalogue earthquake, and the same one again.
    expect(step(eventOf({'reference': reference})), fit);
    expect(step(eventOf({'reference': reference, 'revision': 4})), nothing);
    // Its first origin, and a new location.
    expect(
      step(eventOf({'reference': reference, 'origin': originJson()})),
      fit,
    );
    expect(
      step(eventOf({'reference': reference, 'origin': originJson(lat: 24.1)})),
      nothing,
    );
    expect(step(eventOf({'reference': referenceJson('other')})), fit);
    // Closed.
    expect(step(EventView.empty), exited);
    expect(memo, fitStart);
    // From one located event to another.
    expect(step(eventOf({'origin': originJson()})), fit);
    Map<String, Object?> second(double lat) => {
      'current_id': 'e2',
      'auto_id': 'auto-2',
      'origin': originJson(lat: lat, lon: 121.1),
    };
    expect(step(eventOf(second(22.8))), fit);
    expect(step(eventOf(second(22.82))), nothing);
    expect(step(null), exited);
  });
}
