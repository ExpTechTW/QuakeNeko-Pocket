/// Ported from `event/format.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

const int _taipei = 8 * 3600;

void main() {
  final tw = lookupAppLocalizations(AppLanguage.zhTW.locale);
  final en = lookupAppLocalizations(AppLanguage.en.locale);

  String depth(
    AppLocalizations l10n,
    double? km,
    DepthSource? source, {
    bool held = false,
  }) => depthText(l10n, km, depthFixed: held, source: source, digits: 1);

  test('a day count since 1970 is a proleptic Gregorian date', () {
    expect(civilFromDays(0), (y: 1970, m: 1, d: 1));
    expect(civilFromDays(-1), (y: 1969, m: 12, d: 31));
    expect(civilFromDays(11016), (y: 2000, m: 2, d: 29));
    expect(civilFromDays(20803), (y: 2026, m: 12, d: 16));
    expect(civilFromDays(-719468), (y: 0, m: 3, d: 1));
  });

  test('determined numbers are written, the rest is a dash', () {
    expect(fixed(1.234, 2), '1.23');
    expect(fixed(13.31, 1), '13.3');
    expect(fixed(-0.0, 1), '0.0');
    expect(fixed(null, 2), dash);
    expect(fixed(double.nan, 1), dash);
    expect(fixed(double.infinity, 0), dash);
  });

  test('a residual has a plus or a real minus', () {
    expect(signed(0.25, 2), '+0.25');
    expect(signed(-1.5, 2), '\u22121.50');
    expect(signed(-0.004, 2), '\u22120.00');
    expect(signed(null, 2), dash);
    expect(signed(double.nan, 1), dash);
  });

  test('an origin is stamped in UTC and in UTC+8', () {
    const epoch = 1794145828.031;
    expect(originTime(epoch, 0), '2026-11-08 13:50:28.031 UTC');
    expect(originTime(epoch, _taipei), '2026-11-08 21:50:28.031 UTC+8');
    expect(originTime(0, _taipei), '1970-01-01 08:00:00.000 UTC+8');
    expect(originTime(null, 0), dash);
    expect(originTime(double.nan, _taipei), dash);
    expect(originTime(epoch, double.nan), dash);
  });

  test('a zone is named by its offset, the two of the app included', () {
    expect(zoneLabel(0), 'UTC');
    expect(zoneLabel(-0.0), 'UTC');
    expect(zoneLabel(_taipei + 0.4), 'UTC+8');
    expect(zoneLabel(9 * 3600), 'UTC+9');
    expect(zoneLabel(-5 * 3600), 'UTC-5');
    expect(zoneLabel(5.5 * 3600), 'UTC+5:30');
    expect(zoneLabel(-(3 * 3600 + 30 * 60)), 'UTC-3:30');
    expect(zoneLabel(12 * 3600 + 45 * 60), 'UTC+12:45');
    expect(zoneLabel(TimezoneSetting.utc.offsetSeconds), 'UTC');
    expect(zoneLabel(TimezoneSetting.taipei.offsetSeconds), 'UTC+8');
  });

  test('known UTC epochs, a leap day included', () {
    expect(utcStamp(null), dash);
    expect(utcStamp(0), '1970-01-01 00:00:00.000 UTC');
    expect(utcStamp(1709164800), '2024-02-29 00:00:00.000 UTC');
    expect(utcStamp(1794145828.031), '2026-11-08 13:50:28.031 UTC');
  });

  test('a clock to the hundredth of a second', () {
    expect(localClock(double.nan, 0), dash);
    expect(localClock(1709164800, _taipei), '08:00:00.00');
    expect(localClock(1709164800 + 10.5, _taipei), '08:00:10.50');
    expect(localClock(1709164800 + 3661.125, _taipei), '09:01:01.13');
    expect(localClock(1794145828.031, _taipei), '21:50:28.03');
    expect(localClock(0.995, 0), '00:00:01.00');
  });

  test('a stamp at a fixed offset', () {
    expect(localStamp(null, 0), dash);
    expect(localStamp(double.nan, 0), dash);
    expect(localStamp(0, 0), '1970-01-01 00:00:00');
    expect(localStamp(1709164800, _taipei), '2024-02-29 08:00:00');
    expect(localStamp(1794145828.031, _taipei), '2026-11-08 21:50:28');
  });

  test('fit and geometry are added only when both are A to D', () {
    String text(String quality, String fit, String geometry) =>
        qualityText(quality: quality, fit: fit, geometry: geometry);
    expect(text('C', 'B', 'C'), 'C (BC)');
    expect(text('D', 'AA', 'B'), 'D');
    expect(text('C', 'A', ''), 'C');
    expect(text('B', 'a', 'A'), 'B');
  });

  test('a clock to the millisecond', () {
    const epoch = 1794145828.031;
    expect(clockMs(epoch, 0), '13:50:28.031');
    expect(clockMs(epoch, _taipei), '21:50:28.031');
    expect(clockMs(1709164800 - 0.5, _taipei), '07:59:59.500');
    expect(clockMs(1709164800 + 16 * 3600 + 0.0004, _taipei), '00:00:00.000');
    expect(clockMs(0.9996, 0), '00:00:01.000');
    expect(clockMs(-0.25, 0), '23:59:59.750');
    expect(clockMs(null, 0), dash);
    expect(clockMs(epoch, double.nan), dash);
  });

  test('a dotted NSLC splits into station key, code and component', () {
    expect(stationKey('TW.NACB..BHZ'), 'TW.NACB');
    expect(stationKey('IU.TATO.00.BH1'), 'IU.TATO');
    expect(stationKey('TATO'), 'TATO');
    expect(stationCode('TW.NACB..BHZ'), 'NACB');
    expect(stationCode('TATO'), 'TATO');
    expect(componentLetter('TW.NACB..BHN'), 'N');
    expect(componentLetter('IU.TATO.00.BH1'), '1');
    expect(componentLetter('TW.NACB'), '');
  });

  test('a measured depth has the digits asked for, a held one its own', () {
    expect(depthKm(14.56, depthFixed: false, digits: 1), '14.6 km');
    expect(depthKm(14.56, depthFixed: false, digits: 0), '15 km');
    expect(depthKm(33, depthFixed: false, digits: 1), '33.0 km');
    expect(depthKm(33, depthFixed: true, digits: 1), '33 km');
    expect(depthKm(33, depthFixed: true, digits: 0), '33 km');
    expect(depthKm(7.5, depthFixed: true, digits: 1), '7.5 km');
    expect(depthKm(null, depthFixed: false, digits: 1), dash);
    expect(depthKm(double.nan, depthFixed: true, digits: 1), dash);
  });

  test('a held depth is marked in every language', () {
    const held = DepthSource.conventional;
    final marked = {
      for (final language in AppLanguage.values)
        language: depth(
          lookupAppLocalizations(language.locale),
          33,
          held,
          held: true,
        ),
    };
    expect(marked[AppLanguage.zhTW], '33 km（固定）');
    expect(marked[AppLanguage.zhCN], '33 km（固定）');
    expect(marked[AppLanguage.ja], '33 km（固定）');
    expect(marked[AppLanguage.en], '33 km (fixed)');
    expect(marked[AppLanguage.ko], isNot('33 km'));
    expect(depth(tw, 14.56, DepthSource.free), '14.6 km');
    expect(depth(en, null, held, held: true), dash);
    expect(markDepth(en, dash, depthFixed: true, source: held), dash);
  });

  test('a depth says where it came from', () {
    expect(
      depth(tw, 48.6, DepthSource.seismicityPrior, held: true),
      '48.6 km（區域歷史深度）',
    );
    expect(depth(tw, 20, DepthSource.user, held: true), '20 km（手動固定）');
    expect(depth(tw, 35, DepthSource.depthPhases), '35.0 km（深度相位）');
    expect(depth(tw, 33, DepthSource.free, held: true), '33 km（固定）');
    expect(depth(tw, 33, null, held: true), '33 km（固定）');
    expect(depth(tw, 14.6, DepthSource.conventional), '14.6 km');
    expect(
      depth(en, 48.6, DepthSource.seismicityPrior, held: true),
      '48.6 km (regional seismicity)',
    );
    expect(DepthMark.of(DepthSource.free, depthFixed: false), isNull);
    expect(DepthMark.of(DepthSource.user, depthFixed: true)!.short(tw), '手動固定');
  });

  test('and why, with what the depth phases said', () {
    String? hint(
      DepthSource source, {
      bool held = true,
      DepthPhasesSummary? summary,
    }) => depthHint(tw, depthFixed: held, source: source, summary: summary);
    const noPeak = DepthPhasesUndetermined(
      MessageView(key: 'event.depth_phases_no_peak'),
    );
    const tooFew = DepthPhasesUndetermined(
      MessageView(
        key: 'event.depth_phases_too_few',
        args: {'count': '7', 'min': '15'},
      ),
    );
    expect(hint(DepthSource.free, held: false), isNull);
    expect(hint(DepthSource.depthPhases, held: false), '由遠地測站的 pP、sP 深度相位測得深度');
    expect(
      hint(
        DepthSource.depthPhases,
        held: false,
        summary: const DepthPhasesMeasured(
          nStations: 20,
          depthKm: 151.2,
          uncertaintyKm: 11.4,
        ),
      ),
      '由 20 站遠地測站的 pP、sP 深度相位測得，±11 km',
    );
    expect(
      hint(DepthSource.seismicityPrior, summary: noPeak),
      '測站離震央太遠，到時無法解出深度；採用此處歷史地震的深度中位數（ISC 預設深度法）\n'
      '深度相位：無法判定（沒有清楚的峰值）',
    );
    expect(
      hint(DepthSource.conventional, summary: tooFew),
      '測站離震央太遠，無法解出深度，已固定深度\n'
      '深度相位：無法判定（可用測站不足（7/15））',
    );
    // A depth held by hand, or a solved one, takes no summary.
    expect(hint(DepthSource.user, summary: tooFew), tw.eventpanelDepthUserHint);
    expect(hint(DepthSource.free, held: false, summary: tooFew), isNull);
  });

  test('a held depth has no error', () {
    expect(depthErrorKm(2.6, depthFixed: false), 2.6);
    expect(depthErrorKm(0, depthFixed: true), isNull);
    expect(depthErrorKm(2.6, depthFixed: true), isNull);
    expect(depthErrorKm(null, depthFixed: false), isNull);
    expect(depthErrorKm(double.nan, depthFixed: false), isNull);
  });
}
