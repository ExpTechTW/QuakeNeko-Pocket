import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/features/events/domain/status_summary.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../support.dart';

void main() {
  final l10n = lookupAppLocalizations(AppLanguage.zhTW.locale);

  test('writes magnitude, origin and quality, or a dash', () {
    expect(statusSummary(l10n, null).text, '—');
    expect(statusSummary(l10n, view()).text, '—');
    final bare = statusSummary(l10n, view({'origin': origin()}));
    expect(bare.magnitude, isNull);
    expect(bare.rest, '23.95N 121.60E 14.6 km · B');
    expect(bare.text, bare.rest);
    final located = statusSummary(
      l10n,
      view({
        'origin': origin({'quality': ''}),
        'magnitudes': [magnitude('ML', 4.62)],
      }),
    );
    expect(located.magnitude, 'ML 4.6');
    expect(located.warnings, isEmpty);
    expect(located.text, 'ML 4.6 · 23.95N 121.60E 14.6 km');
    final alone = statusSummary(
      l10n,
      view({
        'magnitudes': [magnitude('ML', 4.62)],
      }),
    );
    expect((alone.rest, alone.text), ('', 'ML 4.6'));
  });

  test("carries the headline's warnings, a lower bound's too", () {
    final summary = statusSummary(
      l10n,
      view({
        'origin': origin(),
        'magnitudes': [
          magnitude('Mw', 6.58, {
            'lower_bound': true,
            'bound_reason': 'stress_drop_implausible',
            'warnings': [fewStations],
            'preferred': true,
          }),
          magnitude('Mpd', 6.2, {'preferred': false}),
        ],
      }),
    );
    expect(summary.magnitude, 'Mw ≥6.6');
    expect(summary.warnings, const [
      MessageView(key: 'event.mag_warning.few_stations', args: {'n': '2'}),
    ]);
    expect(summary.text, 'Mw ≥6.6 · 23.95N 121.60E 14.6 km · B');
  });
}
