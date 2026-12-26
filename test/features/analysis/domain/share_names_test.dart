import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/domain/share_names.dart';

void main() {
  // 2026-11-08 21:50:28.931 in Taipei.
  final time =
      DateTime.utc(2026, 11, 8, 13, 50, 28, 931).millisecondsSinceEpoch / 1000;

  EventView event({double? time, String type = 'ML', double? value}) =>
      EventView.fromJson({
        'events': <Object?>[],
        'current_id': 'e1',
        'origin': {'time': time, 'lat': 24.0, 'lon': 121.0},
        'magnitudes': [
          {'mag_type': type, 'value': value, 'n_used': 3},
        ],
      });

  String name(EventView? event, [num zone = 8 * 3600]) =>
      reportFileName(event, ReportTheme.dark, zone);

  test('a report is named after the origin time and the magnitude', () {
    expect(
      name(event(time: time, value: 5.449)),
      'QuakeNeko_20261108_215028_ML5.4_dark.png',
    );
    expect(
      name(event(time: time, value: 5.449), 0),
      'QuakeNeko_20261108_135028_ML5.4_dark.png',
    );
    // A file name takes no brackets.
    expect(
      name(event(time: time, type: 'Mw(CMT)', value: 6)),
      'QuakeNeko_20261108_215028_MwCMT6.0_dark.png',
    );
  });

  test('what is not known is left out', () {
    expect(name(null), 'QuakeNeko_dark.png');
    expect(name(event(value: 4)), 'QuakeNeko_ML4.0_dark.png');
    expect(name(event(time: time)), 'QuakeNeko_20261108_215028_dark.png');
    expect(reportFileName(null, ReportTheme.light, 0), 'QuakeNeko_light.png');
  });
}
