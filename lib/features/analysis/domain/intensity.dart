/// The map's intensity mode: which mark each station gets on the chosen scale,
/// the legend's steps, where the map goes, and when the engine is asked again.
///
/// The engine reads the intensities. This only decides how they are shown.
library;

import 'package:quakeneko_pocket/core/display/channels.dart' show LatLon;
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart'
    show clockText;
import 'package:quakeneko_pocket/core/display/significant.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The name of [scale].
String intensityScaleName(IntensityScaleId scale, AppLocalizations l10n) =>
    switch (scale) {
      IntensityScaleId.cwa => l10n.mapScaleCwa,
      IntensityScaleId.cwaOld => l10n.mapScaleCwaOld,
      IntensityScaleId.jma => l10n.mapScaleJma,
      IntensityScaleId.lpgm => l10n.mapScaleLpgm,
      IntensityScaleId.mmi => l10n.mapScaleMmi,
      IntensityScaleId.csis => l10n.mapScaleCsis,
    };

/// What was read at [station] on [scale], or null.
///
/// Null too for a station without an instrument response, whatever else the
/// engine may have sent: counts are not ground motion, and a mark would say
/// they were.
ScaleReading? stationReading(
  StationIntensity station,
  IntensityScaleId scale,
) => station.status == IntensityStatus.ok ? station.scales?.on(scale) : null;

/// A class label as a mark shows it: `5-` `5+` `6-` `6+` with raised signs.
String badgeLabel(String label) => switch (label) {
  '5-' => '5⁻',
  '5+' => '5⁺',
  '6-' => '6⁻',
  '6+' => '6⁺',
  _ => label,
};

/// What a station gets on the map: a ball with its level inside, or without a
/// [label] a dot, for a station that measured something below the scale's
/// first step. A higher [rank] is drawn over a lower one.
typedef IntensityMark = ({String? label, ScaleStyle style, int rank});

const IntensityMark _dot = (label: null, style: belowScaleStyle, rank: -1);

/// The mark of [reading] on [scale]. Null when nothing was measured: a class of
/// 0 with a value of 0, or a label the scale does not have.
IntensityMark? intensityMark(ScaleReading? reading, IntensityScaleId scale) {
  if (reading == null || !reading.value.isFinite) return null;
  final below = reading.value > 0 ? _dot : null;
  switch (scale) {
    case IntensityScaleId.cwa || IntensityScaleId.jma:
      final step = intensityStepIndex(reading.label);
      return switch (step) {
        null => null,
        0 => below,
        _ => (
          label: badgeLabel(reading.label),
          style: intensityStepStyle(reading.label),
          rank: step,
        ),
      };
    case IntensityScaleId.cwaOld:
      final text = reading.label.trim();
      final level = RegExp(r'^[0-7]$').hasMatch(text) ? int.parse(text) : null;
      return switch (level) {
        null => null,
        0 => below,
        _ => (label: '$level', style: cwaOldStyle(level), rank: level),
      };
    case IntensityScaleId.lpgm:
      final level = reading.level;
      return level <= 0
          ? below
          : (
              label: '${level > 4 ? 4 : level}',
              style: lpgmClassStyle(level),
              rank: level,
            );
    case IntensityScaleId.mmi || IntensityScaleId.csis:
      final level = reading.level;
      return switch (level) {
        < 1 => null,
        1 => _dot,
        _ => (label: reading.label, style: romanLevelStyle(level), rank: level),
      };
  }
}

/// A station with its mark.
typedef IntensityPoint = ({String code, LatLon at, IntensityMark mark});

/// The stations of [view] that get a mark on [scale], the lowest first, so the
/// highest is drawn on top.
List<IntensityPoint> intensityPoints(
  IntensityMapView? view,
  IntensityScaleId scale,
) {
  final points = <(int, IntensityPoint)>[];
  for (final station in view?.stations ?? const <StationIntensity>[]) {
    final at = _placeOf(station);
    final mark = intensityMark(stationReading(station, scale), scale);
    if (at == null || mark == null) continue;
    points.add((points.length, (code: station.station, at: at, mark: mark)));
  }
  // The engine's order among equals: a sort here is not stable.
  points.sort((a, b) {
    final byRank = a.$2.mark.rank.compareTo(b.$2.mark.rank);
    return byRank != 0 ? byRank : a.$1.compareTo(b.$1);
  });
  return [for (final (_, point) in points) point];
}

LatLon? _placeOf(StationIntensity station) =>
    station.lat.isFinite && station.lon.isFinite
    ? (lat: station.lat, lon: station.lon)
    : null;

/// A step of the legend.
typedef LegendStep = ({String label, ScaleStyle style});

const List<String> _roman = [
  '', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', 'XI',
  'XII', //
];

/// The felt steps of [scale], the lowest first. MMI ends at X, where its
/// reading does. What is below the first is the dot's and not a step.
List<LegendStep> legendSteps(IntensityScaleId scale) => switch (scale) {
  IntensityScaleId.cwa || IntensityScaleId.jma => [
    for (final step in intensitySteps.skip(1))
      (label: badgeLabel(step), style: intensityStepStyle(step)),
  ],
  IntensityScaleId.cwaOld => [
    for (var level = 1; level <= 7; level++)
      (label: '$level', style: cwaOldStyle(level)),
  ],
  IntensityScaleId.lpgm => [
    for (var level = 1; level <= 4; level++)
      (label: '$level', style: lpgmClassStyle(level)),
  ],
  IntensityScaleId.mmi || IntensityScaleId.csis => [
    for (
      var level = 2;
      level <= (scale == IntensityScaleId.mmi ? 10 : 12);
      level++
    )
      (label: _roman[level], style: romanLevelStyle(level)),
  ],
};

/// The stations the map shows when the mode comes on, and a [key] that names
/// the set. The map goes there once for each set, so a new reading of the same
/// stations or another scale leaves it where the user moved it.
typedef IntensityFrame = ({String key, List<LatLon> places});

/// The frame of [view]: every station that was read. Null without any.
IntensityFrame? intensityFrame(IntensityMapView? view) {
  final read = [
    for (final station in view?.stations ?? const <StationIntensity>[])
      if (station.status == IntensityStatus.ok)
        if (_placeOf(station) case final at?) (station.station, at),
  ];
  if (read.isEmpty) return null;
  return (
    key: ([for (final (code, _) in read) code]..sort()).join(','),
    places: [for (final (_, at) in read) at],
  );
}

/// What the tip of a station says.
typedef IntensityTipView = ({
  String code,
  String name,
  String? reading,
  String? peaks,
  String instrument,
});

/// The tip of [station] on [scale]: its class and value, and the peaks they
/// were read from.
IntensityTipView intensityTip(
  StationIntensity station,
  IntensityScaleId scale,
  AppLocalizations l10n,
) {
  final reading = stationReading(station, scale);
  final scales = station.status == IntensityStatus.ok ? station.scales : null;
  return (
    code: station.station,
    name: station.name,
    reading: reading == null
        ? null
        : l10n.mapTipIntensity(
            scale: intensityScaleName(scale, l10n),
            class_: reading.label,
            value: scale == IntensityScaleId.lpgm
                ? l10n.mapTipSva(value: formatSignificant(reading.value))
                : fixed(reading.value, 1),
          ),
    peaks: scales == null
        ? null
        : scale == IntensityScaleId.cwaOld
        ? l10n.mapTipPeaksSingleAxis(
            pga: formatSignificant(scales.pgaAxisGal),
            pgv: formatSignificant(scales.pgvCmS),
          )
        : l10n.mapTipPeaks(
            pga: formatSignificant(scales.pgaGal),
            pgv: formatSignificant(scales.pgvCmS),
          ),
    instrument: station.instrument,
  );
}

/// What the map shows: the window that was read, and how many of its stations.
String intensityCaption(
  IntensityMapView view,
  num offsetSeconds,
  AppLocalizations l10n,
) {
  // Rounded down, as the clocks beside the waves are.
  String clock(double epoch) =>
      clockText((epoch + offsetSeconds).floorToDouble(), 0);
  return l10n.mapIntensityCaption(
    start: clock(view.t0),
    end: clock(view.t1),
    measured: view.measured,
    total: view.total,
  );
}

/// Why the last reading failed, for [error] of the engine.
String intensityErrorText(String error, AppLocalizations l10n) =>
    error == intensityWindowTooLong
    ? l10n.mapIntensityWindowTooLong
    : l10n.mapIntensityError(error: error);

/// How long a live window waits between two readings.
const Duration liveRefresh = Duration(seconds: 5);

/// How long a fixed window has to stay as it is before it is read.
const Duration settleTime = Duration(milliseconds: 300);

/// A window to read. A [live] one moves with the clock.
typedef MeasuredWindow = ({double t0, double t1, bool live});

/// The window that the waves show, or null without any.
MeasuredWindow? measuredWindow(TimeWindow window, double now) =>
    switch (window) {
      FixedWindow(:final t0, :final t1) when t1 > t0 => (
        t0: t0,
        t1: t1,
        live: false,
      ),
      LiveWindow(:final spanS) when now.isFinite && spanS > 0 => (
        t0: now - spanS,
        t1: now,
        live: true,
      ),
      _ => null,
    };

/// What the schedule remembers from one check to the next.
///
/// [asked] is the window last asked for and [askedAt] when, by a monotonic
/// clock. [seen] is a fixed window that is settling, and since when.
typedef IntensitySchedule = ({
  ({double t0, double t1})? asked,
  Duration? askedAt,
  bool pending,
  ({double t0, double t1, Duration at})? seen,
});

/// Nothing was asked for yet.
const IntensitySchedule scheduleStart = (
  asked: null,
  askedAt: null,
  pending: false,
  seen: null,
);

/// Whether to ask for [wanted] at [now], and what to remember.
///
/// A live window is read every [liveRefresh] at most, and never while a reading
/// still runs: each request replaces the last, so none would ever finish. A
/// fixed window is read once it has settled, in the place of a reading of an
/// older one, and again every [liveRefresh] for data that came since.
({bool ask, IntensitySchedule schedule}) scheduleRequest(
  IntensitySchedule schedule,
  MeasuredWindow? wanted,
  Duration now,
) {
  final (:asked, :askedAt, :pending, :seen) = schedule;
  IntensitySchedule settling(({double t0, double t1, Duration at})? seen) =>
      (asked: asked, askedAt: askedAt, pending: pending, seen: seen);
  if (wanted == null) return (ask: false, schedule: settling(null));
  final window = (t0: wanted.t0, t1: wanted.t1);
  final due = !pending && (askedAt == null || now - askedAt >= liveRefresh);
  final ask = (
    ask: true,
    schedule: (asked: window, askedAt: now, pending: true, seen: null),
  );
  if (wanted.live) return due ? ask : (ask: false, schedule: schedule);
  if (asked == window) {
    return due ? ask : (ask: false, schedule: settling(null));
  }
  if (seen == null || seen.t0 != window.t0 || seen.t1 != window.t1) {
    return (
      ask: false,
      schedule: settling((t0: window.t0, t1: window.t1, at: now)),
    );
  }
  return now - seen.at >= settleTime ? ask : (ask: false, schedule: schedule);
}

/// Whether the map that is shown can be shared as an image.
enum IntensityShareState {
  /// It has a station.
  ready,

  /// The first stations are still being read.
  reading,

  /// Nothing was measured.
  empty,
}

/// The state for the reading that [measured] so many stations, null before any.
IntensityShareState intensityShareState({
  required int? measured,
  required bool pending,
  required String? error,
}) {
  if (measured != null && measured > 0) return IntensityShareState.ready;
  return pending || (measured == null && error == null)
      ? IntensityShareState.reading
      : IntensityShareState.empty;
}

/// The name of the shared image: the end of its window in the display zone,
/// which is the time the map is as of.
String intensityFileName(double t1, num offsetSeconds) {
  final stamp = RegExp(r'^(\d{4})-(\d\d)-(\d\d) (\d\d):(\d\d):(\d\d)$')
      .firstMatch(localStamp((t1 + offsetSeconds).floorToDouble(), 0));
  if (stamp == null) return 'quakeneko-intensity.png';
  final parts = stamp.groups([1, 2, 3, 4, 5, 6]);
  return 'quakeneko-intensity-${parts.take(3).join()}'
      '-${parts.skip(3).join()}.png';
}
