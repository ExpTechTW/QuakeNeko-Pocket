/// How an event's numbers are written, everywhere they are written.
///
/// A value that was not determined is an em dash. Every number is the
/// engine's; nothing is computed here but its text.
library;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

export 'package:quakeneko_pocket/core/engine/model/magnitude.dart'
    show preferredMagnitude;
export 'package:quakeneko_pocket/core/engine/model/nslc.dart' show stationKey;

/// What stands for a number that was not determined.
const String dash = '\u2014';

const String _minus = '\u2212';

/// Fixed-point, or [dash].
String fixed(double? value, int digits) {
  if (value == null || !value.isFinite) return dash;
  // Dart writes a negative zero with its sign.
  return (value == 0 ? 0.0 : value).toStringAsFixed(digits);
}

/// Like [fixed], with a leading `+` or a real minus sign.
String signed(double? value, int digits) {
  if (value == null || !value.isFinite) return dash;
  final text = value.abs().toStringAsFixed(digits);
  return value < 0 ? '$_minus$text' : '+$text';
}

/// A depth with its unit: `14.6 km` to [digits] decimals. One the locator held
/// ([depthFixed]) has no trailing zeros (`33 km`): it is a convention and not a
/// measurement. [depthText] adds where it came from.
String depthKm(double? km, {required bool depthFixed, required int digits}) {
  if (km == null || !km.isFinite) return dash;
  final text = fixed(km, digits);
  return '${depthFixed ? _plain(text) : text} km';
}

String _plain(String text) {
  final value = double.parse(text);
  return value == value.truncateToDouble()
      ? '${value.truncate()}'
      : value.toString();
}

/// Where a depth came from, when it was not simply solved.
enum DepthMark {
  /// The median depth of past earthquakes there.
  prior,

  /// Held by hand.
  user,

  /// The conventional 33 km, or held for a reason nobody recorded.
  fixed,

  /// Measured from teleseismic pP and sP.
  phases;

  /// The mark of a depth, null for a solved one.
  static DepthMark? of(DepthSource? source, {required bool depthFixed}) {
    if (!depthFixed) return source == DepthSource.depthPhases ? phases : null;
    return switch (source) {
      DepthSource.seismicityPrior => prior,
      DepthSource.user => user,
      _ => fixed,
    };
  }

  /// `{depth}（區域歷史深度）` and the like.
  String mark(AppLocalizations l10n, String depth) => switch (this) {
    prior => l10n.eventpanelDepthPrior(depth: depth),
    user => l10n.eventpanelDepthUser(depth: depth),
    fixed => l10n.eventpanelDepthFixed(depth: depth),
    phases => l10n.eventpanelDepthPhases(depth: depth),
  };

  /// `區域歷史深度` and the like, where the depth is shown beside it.
  String short(AppLocalizations l10n) => switch (this) {
    prior => l10n.eventpanelDepthPriorShort,
    user => l10n.eventpanelDepthUserShort,
    fixed => l10n.eventpanelDepthFixedShort,
    phases => l10n.eventpanelDepthPhasesShort,
  };

  /// Why the depth is what it is.
  String hint(AppLocalizations l10n) => switch (this) {
    prior => l10n.eventpanelDepthPriorHint,
    user => l10n.eventpanelDepthUserHint,
    fixed => l10n.eventpanelDepthFixedHint,
    phases => l10n.eventpanelDepthPhasesHint,
  };
}

/// [text], a [depthKm], marked with where the depth came from: `33 km（固定）`,
/// `48.6 km（區域歷史深度）`. A solved depth and a [dash] stay as they are.
String markDepth(
  AppLocalizations l10n,
  String text, {
  required bool depthFixed,
  required DepthSource? source,
}) {
  final mark = DepthMark.of(source, depthFixed: depthFixed);
  return mark == null || text == dash ? text : mark.mark(l10n, text);
}

/// The one way an event's depth is written: [depthKm], then [markDepth].
String depthText(
  AppLocalizations l10n,
  double? km, {
  required bool depthFixed,
  required DepthSource? source,
  required int digits,
}) => markDepth(
  l10n,
  depthKm(km, depthFixed: depthFixed, digits: digits),
  depthFixed: depthFixed,
  source: source,
);

/// Explains a marked depth, or null for a solved one.
///
/// With the depth-phase step's [summary] a depth from depth phases says how
/// many stations measured it and its error, and a held one says on a second
/// line why the step could not measure it.
String? depthHint(
  AppLocalizations l10n, {
  required bool depthFixed,
  required DepthSource? source,
  DepthPhasesSummary? summary,
}) {
  final mark = DepthMark.of(source, depthFixed: depthFixed);
  if (mark == null) return null;
  return switch (summary) {
    DepthPhasesMeasured(:final nStations, :final uncertaintyKm)
        when source == DepthSource.depthPhases =>
      l10n.eventpanelDepthPhasesMeasuredHint(
        count: '$nStations',
        error: fixed(uncertaintyKm, 0),
      ),
    DepthPhasesUndetermined(:final reason)
        when depthFixed &&
            (source == DepthSource.seismicityPrior ||
                source == DepthSource.conventional) =>
      '${mark.hint(l10n)}\n'
          '${desktopText(l10n, reason.key, reason.args) ?? reason.key}',
    _ => mark.hint(l10n),
  };
}

/// The depth error (ERZ), km, or null when there is none to show: not
/// determined, or the depth was held and the locator's 0 means nothing.
double? depthErrorKm(double? erzKm, {required bool depthFixed}) =>
    depthFixed || erzKm == null || !erzKm.isFinite ? null : erzKm;

/// `HH:MM:SS.ss` at a fixed offset from UTC, or [dash].
String localClock(double? epoch, num offsetSeconds) =>
    _Civil.at(epoch, offsetSeconds, 100)?.clock(2) ?? dash;

/// `HH:MM:SS.sss` at a fixed offset from UTC, or [dash].
String clockMs(double? epoch, num offsetSeconds) =>
    _Civil.at(epoch, offsetSeconds, 1000)?.clock(3) ?? dash;

/// `YYYY-MM-DD HH:MM:SS` at a fixed offset from UTC, or [dash].
String localStamp(double? epoch, num offsetSeconds) {
  final at = _Civil.at(epoch, offsetSeconds, 1);
  return at == null ? dash : '${at.date} ${at.clock(0)}';
}

/// `YYYY-MM-DD HH:MM:SS.sss UTC+8` at a fixed offset from UTC, or [dash].
String originTime(double? epoch, num offsetSeconds) {
  final at = _Civil.at(epoch, offsetSeconds, 1000);
  return at == null
      ? dash
      : '${at.date} ${at.clock(3)} ${zoneLabel(offsetSeconds)}';
}

/// `YYYY-MM-DD HH:MM:SS.sss UTC`, or [dash].
String utcStamp(double? epoch) => originTime(epoch, 0);

/// The display zone's name beside a time: `UTC`, `UTC+8`, `UTC+5:30`.
String zoneLabel(num offsetSeconds) {
  final whole = offsetSeconds.isFinite ? offsetSeconds.round() : 0;
  if (whole == 0) return 'UTC';
  final minutes = whole.abs() ~/ 60;
  final rest = minutes % 60;
  return 'UTC${whole < 0 ? '-' : '+'}${minutes ~/ 60}'
      '${rest == 0 ? '' : ':${_pad(rest, 2)}'}';
}

/// The station code of a dotted NSLC.
String stationCode(String nslc) {
  final parts = nslc.split('.');
  return parts.length > 1 && parts[1].isNotEmpty ? parts[1] : nslc;
}

/// The last character of the channel code of a dotted NSLC, or empty.
String componentLetter(String nslc) {
  final parts = nslc.split('.');
  final cha = parts.length == 4 ? parts[3] : '';
  return cha.isEmpty ? '' : cha[cha.length - 1];
}

/// The quality letter, with `(fit geometry)` when both are A to D.
String qualityText({
  required String quality,
  required String fit,
  required String geometry,
}) =>
    _isGrade(fit) && _isGrade(geometry) ? '$quality ($fit$geometry)' : quality;

bool _isGrade(String letter) => const {'A', 'B', 'C', 'D'}.contains(letter);

/// The proleptic Gregorian date of [days] since 1970-01-01 (Howard Hinnant's
/// civil_from_days). `DateTime` has no zone that is only an offset.
({int y, int m, int d}) civilFromDays(int days) {
  final z = days + 719468;
  final era = (z / 146097).floor();
  final doe = z - era * 146097;
  final yoe = (doe - doe ~/ 1460 + doe ~/ 36524 - doe ~/ 146096) ~/ 365;
  final doy = doe - (365 * yoe + yoe ~/ 4 - yoe ~/ 100);
  final mp = (5 * doy + 2) ~/ 153;
  final m = mp < 10 ? mp + 3 : mp - 9;
  return (
    y: yoe + era * 400 + (m <= 2 ? 1 : 0),
    m: m,
    d: doy - (153 * mp + 2) ~/ 5 + 1,
  );
}

/// An instant split into a day and a clock, rounded to `1 / scale` second
/// first: rounding the parts would write `23:59:60`.
final class _Civil {
  const _Civil._(this._days, this._second, this._fraction);

  static _Civil? at(double? epoch, num offsetSeconds, int scale) {
    if (epoch == null || !epoch.isFinite || !offsetSeconds.isFinite) {
      return null;
    }
    final total = ((epoch + offsetSeconds) * scale + 0.5).floor();
    final second = (total / scale).floor();
    final days = (second / 86400).floor();
    return _Civil._(days, second - days * 86400, total - second * scale);
  }

  final int _days;
  final int _second;
  final int _fraction;

  String get date {
    final (:y, :m, :d) = civilFromDays(_days);
    return '${_pad(y, 4)}-${_pad(m, 2)}-${_pad(d, 2)}';
  }

  String clock(int digits) =>
      '${_pad(_second ~/ 3600, 2)}:${_pad(_second ~/ 60 % 60, 2)}:'
      '${_pad(_second % 60, 2)}'
      '${digits == 0 ? '' : '.${_pad(_fraction, digits)}'}';
}

String _pad(int value, int width) => value.toString().padLeft(width, '0');
