/// Text and tones of the auto monitor and its automatic events.
///
/// Every number is the engine's; a missing one is an em dash.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart' as event;
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The tone of the monitor's light.
enum MonitorTone {
  /// Watching.
  ok,

  /// Stopped, or not reported yet.
  off,

  /// On, without enough stations.
  warn,

  /// Failed.
  danger,
}

/// The tone of [state]; null, before the first notice, is off.
MonitorTone monitorTone(MonitorState? state) => switch (state) {
  MonitorState.running => MonitorTone.ok,
  MonitorState.noData => MonitorTone.warn,
  MonitorState.error => MonitorTone.danger,
  MonitorState.stopped || null => MonitorTone.off,
};

/// The word for [state], null before the engine reported one.
String? monitorStateText(AppLocalizations l10n, MonitorState? state) =>
    switch (state) {
      MonitorState.running => l10n.monitorStateRunning,
      MonitorState.noData => l10n.monitorStateNoData,
      MonitorState.error => l10n.monitorStateError,
      MonitorState.stopped => l10n.monitorStateStopped,
      null => null,
    };

/// Whether the monitor is on, so that its button stops it.
bool monitorActive(MonitorState? state) =>
    state != null && state != MonitorState.stopped;

/// `HH:MM:SS` in the display zone, or a dash.
String clockText(double? epoch, num offsetSeconds) {
  final stamp = event.localStamp(epoch, offsetSeconds);
  return stamp == event.dash ? stamp : stamp.split(' ').last;
}

/// `12 / 18`: live of total.
String stationsText(int live, int total) => '$live / $total';

/// `820 ms`, or a dash.
String msText(double? ms) =>
    ms == null || !ms.isFinite ? event.dash : '${ms.round()} ms';

/// `3.2 s`, or a dash.
String secondsText(double? seconds) => seconds == null || !seconds.isFinite
    ? event.dash
    : '${event.fixed(seconds, 1)} s';

/// A count, or a dash before the engine sent one.
String countText(int? value) => value == null ? event.dash : '$value';

/// `03:40:00–03:50:00`: a replay's window in the display zone.
String windowText(double? t0, double? t1, num offsetSeconds) =>
    '${clockText(t0, offsetSeconds)}\u2013${clockText(t1, offsetSeconds)}';

/// Glued to the number of a magnitude that is only a lower bound.
const String lowerBoundMark = '\u2265';

/// The one way the app writes a magnitude: type, a space, one decimal
/// (`ML 3.4`). A lower bound, where the method saturates and the true value may
/// be larger, is `Mw ≥6.6`. Without a type it is `M`; without a value a dash.
String magnitudeLabel(double? value, String? type, {bool lowerBound = false}) {
  if (value == null || !value.isFinite) return event.dash;
  final trimmed = type?.trim() ?? '';
  final text = value.toStringAsFixed(1);
  return '${trimmed.isEmpty ? 'M' : trimmed} ${lowerBound ? lowerBoundMark : ''}'
      '${text == '-0.0' ? '0.0' : text}';
}

/// [magnitudeLabel] of a headline, a dash without one.
String magnitudeBadge(HeadlineMagnitude? magnitude) => magnitudeLabel(
  magnitude?.value,
  magnitude?.type,
  lowerBound: magnitude?.lowerBound ?? false,
);

/// `23.85°N 121.60°E`, or a dash.
String latLonText(double? lat, double? lon) {
  if (lat == null || lon == null || !lat.isFinite || !lon.isFinite) {
    return event.dash;
  }
  return '${lat.abs().toStringAsFixed(2)}°${lat < 0 ? 'S' : 'N'} '
      '${lon.abs().toStringAsFixed(2)}°${lon < 0 ? 'W' : 'E'}';
}

/// The engine's place name, else the epicentre.
String placeText(AutoEventItem item) {
  final place = item.place?.trim() ?? '';
  return place.isEmpty ? latLonText(item.origin.lat, item.origin.lon) : place;
}

/// `12.0 km`: an automatic event's depth. The monitor never holds one; an
/// event's own origin is written with `depthText` of `event_format.dart`.
String autoDepthText(double? km) =>
    event.depthKm(km, depthFixed: false, digits: 1);

/// `MM-DD HH:MM:SS` in the display zone, or a dash.
String originStamp(double? epoch, num offsetSeconds) {
  final stamp = event.localStamp(epoch, offsetSeconds);
  return stamp == event.dash ? stamp : stamp.substring(stamp.indexOf('-') + 1);
}

/// `14/8`: picks and stations.
String picksText(AutoEventItem item) => '${item.picks}/${item.stations}';

/// `更新中 r3`, `定案` or `撤銷`.
String autoStatusText(AppLocalizations l10n, AutoEventItem item) =>
    switch (item.status) {
      AutoEventStatus.open => l10n.monitorStatusOpen(
        revision: '${item.revision}',
      ),
      AutoEventStatus.finished => l10n.monitorStatusFinal,
      AutoEventStatus.withdrawn => l10n.monitorStatusWithdrawn,
    };

/// `ML 3.4 自動定位`.
String alertTitle(AppLocalizations l10n, AutoEventItem item) =>
    l10n.monitorAlertTitle(mag: magnitudeBadge(item.magnitude));

/// `深 12 km`, in whole kilometres.
String alertDepth(AppLocalizations l10n, AutoEventItem item) =>
    l10n.monitorAlertDepth(km: event.fixed(item.origin.depthKm, 0));

/// `23.85°N 121.60°E · 深 12 km · 03:43:20`, with the place when it is known.
String alertBody(
  AppLocalizations l10n,
  AutoEventItem item,
  num offsetSeconds,
) => [
  placeText(item),
  alertDepth(l10n, item),
  clockText(item.origin.time, offsetSeconds),
].join(' · ');
