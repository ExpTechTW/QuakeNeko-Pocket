/// Ported from `monitor/format.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

const int _taipei = 8 * 3600;

/// 2026-11-10 03:43:20 in Taipei.
final double _at =
    DateTime.utc(2026, 11, 9, 19, 43, 20).millisecondsSinceEpoch / 1000;

AutoOrigin _origin({double depthKm = 12.3}) => AutoOrigin(
  time: _at,
  lat: 23.85,
  lon: 121.6,
  depthKm: depthKm,
  depthFixed: false,
  depthSource: DepthSource.free,
  rms: 0.2,
  quality: 'B',
);

AutoEventItem _item({
  AutoEventStatus status = AutoEventStatus.open,
  AutoOrigin? origin,
  HeadlineMagnitude? magnitude = const HeadlineMagnitude(
    value: 3.4,
    type: 'ML',
  ),
  String? place,
}) => AutoEventItem(
  id: 'a',
  status: status,
  revision: 3,
  createdAt: _at + 30,
  updatedAt: _at + 60,
  origin: origin ?? _origin(),
  magnitude: magnitude,
  picks: 14,
  stations: 8,
  place: place,
  path: null,
);

void main() {
  final tw = lookupAppLocalizations(AppLanguage.zhTW.locale);
  final en = lookupAppLocalizations(AppLanguage.en.locale);

  test('each state has its tone, word and button', () {
    expect(monitorTone(MonitorState.running), MonitorTone.ok);
    expect(monitorTone(MonitorState.stopped), MonitorTone.off);
    expect(monitorTone(MonitorState.noData), MonitorTone.warn);
    expect(monitorTone(MonitorState.error), MonitorTone.danger);
    expect(monitorTone(null), MonitorTone.off);
    expect(
      [for (final state in MonitorState.values) monitorStateText(tw, state)],
      ['已停止', '運作中', '測站不足', '錯誤'],
    );
    expect(monitorStateText(tw, null), isNull);
    expect(
      [for (final state in MonitorState.values) monitorActive(state)],
      [false, true, true, true],
    );
    expect(monitorActive(null), isFalse);
  });

  test('measured values, with a dash for a missing one', () {
    expect(clockText(_at, _taipei), '03:43:20');
    expect(clockText(_at, 0), '19:43:20');
    expect(clockText(null, _taipei), '—');
    expect(stationsText(12, 18), '12 / 18');
    expect(msText(820.4), '820 ms');
    expect(msText(null), '—');
    expect(secondsText(3.25), '3.3 s');
    expect(secondsText(null), '—');
    expect(countText(14), '14');
    expect(countText(null), '—');
    expect(windowText(_at - 600, _at, _taipei), '03:33:20–03:43:20');
  });

  test('a row: magnitude, time, place or coordinates, depth, picks', () {
    expect(magnitudeBadge(_item().magnitude), 'ML 3.4');
    expect(
      magnitudeBadge(const HeadlineMagnitude(value: 2.96, type: 'Mw')),
      'Mw 3.0',
    );
    expect(magnitudeBadge(null), '—');
    expect(originStamp(_at, _taipei), '11-10 03:43:20');
    expect(originStamp(null, _taipei), '—');
    expect(placeText(_item()), '23.85°N 121.60°E');
    expect(placeText(_item(place: '  花蓮縣秀林鄉  ')), '花蓮縣秀林鄉');
    expect(placeText(_item(place: '')), '23.85°N 121.60°E');
    expect(latLonText(-23.851, -121.6), '23.85°S 121.60°W');
    expect(latLonText(null, 121), '—');
    expect(autoDepthText(12.34), '12.3 km');
    expect(autoDepthText(null), '—');
    expect(picksText(_item()), '14/8');
  });

  test('only an open event has its revision', () {
    String text(AutoEventStatus status) =>
        autoStatusText(tw, _item(status: status));
    expect(text(AutoEventStatus.open), '更新中 r3');
    expect(text(AutoEventStatus.finished), '定案');
    expect(text(AutoEventStatus.withdrawn), '撤銷');
  });

  test('a magnitude is type, space, one decimal', () {
    expect(magnitudeLabel(3.4, 'ML'), 'ML 3.4');
    expect(magnitudeLabel(3.449, 'ML'), 'ML 3.4');
    expect(magnitudeLabel(2.96, 'Mw'), 'Mw 3.0');
    expect(magnitudeLabel(5, '  ML  '), 'ML 5.0');
    // A blank or missing type is plain M.
    expect(magnitudeLabel(3.4, ''), 'M 3.4');
    expect(magnitudeLabel(3.4, '   '), 'M 3.4');
    expect(magnitudeLabel(3.4, null), 'M 3.4');
    // Small events can be negative; one that rounds to zero has no sign.
    expect(magnitudeLabel(-0.3, 'ML'), 'ML -0.3');
    expect(magnitudeLabel(-0.04, 'ML'), 'ML 0.0');
    expect(magnitudeLabel(0, 'ML'), 'ML 0.0');
    // No value is a dash, whatever the type.
    expect(magnitudeLabel(null, 'ML'), '—');
    expect(magnitudeLabel(double.nan, 'ML'), '—');
    expect(magnitudeLabel(double.infinity, 'ML'), '—');
  });

  test('a lower bound has its mark glued to the number', () {
    expect(magnitudeLabel(6.58, 'Mw', lowerBound: true), 'Mw ≥6.6');
    expect(magnitudeLabel(6.6, null, lowerBound: true), 'M ≥6.6');
    expect(magnitudeLabel(-0.04, 'ML', lowerBound: true), 'ML ≥0.0');
    expect(magnitudeLabel(null, 'Mw', lowerBound: true), '—');
    const saturated = HeadlineMagnitude(
      value: 6.58,
      type: 'Mw',
      lowerBound: true,
    );
    expect(magnitudeBadge(saturated), 'Mw ≥6.6');
    expect(alertTitle(tw, _item(magnitude: saturated)), 'Mw ≥6.6 自動定位');
  });

  test('the alert says what, where, how deep and when', () {
    expect(alertTitle(tw, _item()), 'ML 3.4 自動定位');
    expect(alertTitle(tw, _item(magnitude: null)), '— 自動定位');
    expect(alertDepth(tw, _item()), '深 12 km');
    expect(alertDepth(tw, _item(origin: _origin(depthKm: 21.6))), '深 22 km');
    expect(
      alertDepth(tw, _item(origin: _origin(depthKm: double.nan))),
      '深 — km',
    );
    expect(
      alertBody(tw, _item(), _taipei),
      '23.85°N 121.60°E · 深 12 km · 03:43:20',
    );
    expect(
      alertBody(tw, _item(place: '花蓮縣秀林鄉'), 0),
      '花蓮縣秀林鄉 · 深 12 km · 19:43:20',
    );
    expect(alertTitle(en, _item()), 'ML 3.4 automatic location');
    expect(
      alertBody(en, _item(), _taipei),
      '23.85°N 121.60°E · depth 12 km · 03:43:20',
    );
  });
}
