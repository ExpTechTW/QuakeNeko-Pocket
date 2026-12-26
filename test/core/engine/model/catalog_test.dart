import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';

void main() {
  test('a review target reads back, checked', () {
    const auto = ReviewRef(
      kind: ReviewKind.auto,
      id: 'qn-a',
      time: 1709164800.25,
      stations: ['TW.NACB'],
    );
    expect(ReviewRef.tryParse(auto.toJson()), auto);
    // The stations go into a history query: only what can be one, once each.
    final ref = ReviewRef.tryParse({
      'kind': 'auto',
      'id': ' qn-a ',
      'time': 1709164800.25,
      'stations': ['TW.NACB', 'TW.NACB', 'bad', 7, 'TW.SSLB', 'TW.A B'],
    });
    expect(ref?.id, 'qn-a');
    expect(ref?.stations, ['TW.NACB', 'TW.SSLB']);
    expect(ReviewRef.tryParse({'kind': 'saved', 'id': 'a.json'})?.time, isNull);
  });

  test('a target nobody can open is none', () {
    for (final raw in [
      null,
      'qn-a',
      <String, Object?>{},
      {'kind': 'monitor', 'id': 'x'},
      {'kind': 'auto'},
      {'kind': 'auto', 'id': '  '},
    ]) {
      expect(ReviewRef.tryParse(raw), isNull);
    }
  });
}
