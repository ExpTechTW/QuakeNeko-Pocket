import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/features/events/domain/status_readout.dart';

import '../../../core/engine/notices.dart';

final List<PickItem> _picks = [
  for (final item in [
    pick('p1', nslc: 'TW.NACB..BHZ', time: 100),
    pick('p2', nslc: 'TW.NACB..BHN', phase: 'S', time: 104.1),
    pick('p3', nslc: 'TW.SSLB..BHZ', time: 101),
    pick('p4', nslc: 'A.B..Z', time: 10),
    pick('p5', nslc: 'A.B..Z', phase: 'S', time: 9),
  ])
    PickItem.fromJson(item),
];

void main() {
  test('S−P takes the picks of the station on any component', () {
    final result = sMinusP(_picks, 'TW.NACB..BHE')!;
    expect(result.seconds, closeTo(4.1, 1e-9));
    expect(result.km, closeTo(4.1 * 6 / 0.73, 1e-9));
  });

  test('S−P needs both picks, S after P, and a row', () {
    expect(sMinusP(_picks, 'TW.SSLB..BHZ'), isNull);
    expect(sMinusP(_picks, 'A.B..Z'), isNull);
    expect(sMinusP(_picks, null), isNull);
  });

  test('problems read in another way never count below none', () {
    expect(unreadProblems(5, 2), 3);
    expect(unreadProblems(2, 5), 0);
  });
}
