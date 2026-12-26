import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/features/events/domain/alert_queue.dart';

import '../support.dart';

MonitorPickItem _pick(String nslc, double time, String? autoId) =>
    MonitorPickItem.fromJson({
      'id': '$nslc-$time',
      'nslc': nslc,
      'phase': 'P',
      'time': time,
      'probability': 0.9,
      'method': 'auto',
      'auto_id': autoId,
    });

List<String> _ids(List<AutoEventItem> queue) => [
  for (final item in queue) item.id,
];

void main() {
  test('keeps alerts newest first, one per event, up to the cap', () {
    var queue = pushAlert(const [], auto('a'));
    queue = pushAlert(queue, auto('b'));
    queue = pushAlert(queue, auto('c'));
    expect(_ids(queue), ['c', 'b', 'a']);
    queue = pushAlert(queue, auto('a', {'revision': 4}));
    expect(_ids(queue), ['a', 'c', 'b']);
    expect(queue.first.revision, 4);

    var many = const <AutoEventItem>[];
    for (var i = 0; i < alertQueueMax + 5; i += 1) {
      many = pushAlert(many, auto('e$i'));
    }
    expect(many, hasLength(alertQueueMax));
    expect(many.first.id, 'e${alertQueueMax + 4}');
    expect(many.last.id, 'e5');
  });

  test('dismissing shows the next; an unknown id changes nothing', () {
    final queue = [auto('c'), auto('b'), auto('a')];
    expect(_ids(dismissAlert(queue, 'c')), ['b', 'a']);
    expect(_ids(dismissAlert(queue, 'b')), ['c', 'a']);
    expect(dismissAlert(queue, 'zz'), same(queue));
    expect(dismissAlert(const [], 'a'), isEmpty);
  });

  test("the banner shows the newest in the engine's latest values", () {
    expect(alertBannerOf(const [], const []), isNull);
    final queue = [auto('c'), auto('b'), auto('a')];
    expect(alertBannerOf(queue, const []), (item: queue.first, more: 2));
    expect(alertBannerOf([auto('a')], const [])?.more, 0);
    final updated = auto('c', {
      'revision': 3,
      'magnitude': {'value': 3.9, 'type': 'ML'},
      'status': 'withdrawn',
    });
    final banner = alertBannerOf(queue, [auto('x'), updated]);
    expect(banner?.item, same(updated));
    expect(banner?.more, 2);
  });

  test("a review names the event, its time and its picks' stations", () {
    final picks = [
      _pick('TW.SSLB..BHZ', at + 7, 'qn-a'),
      _pick('TW.NACB..BHZ', at + 5, 'qn-a'),
      _pick('TW.NACB..BHN', at + 9, 'qn-a'),
      _pick('TW.YULB..BHZ', at + 6, 'qn-b'),
      _pick('TW.TPUB..BHZ', at + 4, null),
    ];
    expect(
      alertReviewRef(auto('qn-a'), picks),
      ReviewRef(
        kind: ReviewKind.auto,
        id: 'qn-a',
        time: at,
        stations: const ['TW.NACB', 'TW.SSLB'],
      ),
    );
    // The picks are gone: the desk takes its own stations.
    expect(alertReviewRef(auto('qn-c'), picks).stations, isEmpty);
    final timeless = auto('qn-d');
    expect(
      alertReviewRef(
        timeless.copyWith(origin: timeless.origin.copyWith(time: double.nan)),
        const [],
      ).time,
      isNull,
    );
  });
}
