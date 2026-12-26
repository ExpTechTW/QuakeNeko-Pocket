/// Reading and writing the times a person types.
///
/// Accepted:
/// - `2026-11-10 03:43`, `2026-11-10 03:43:20(.5)` (also with `T` or `/`), in
///   the display zone, or in the zone the text names: `Z`, `UTC`, `UTC+8`,
///   `UTC+5:30`, `+08:00`, `+0800`;
/// - `03:43`, `03:43:20`, on the display zone's day of the time being edited;
/// - `-10m`, `-2h`, `-30s`, `-1d`, back from now, and `now`.
///
/// Everything here takes the clock as an argument. Only the forms that depend
/// on it need one: a full date reads before the engine has told the time.
library;

/// The epoch [text] means, or null when it means none.
///
/// [now] is the calibrated clock (NaN before there is one), [offsetSeconds]
/// the display zone, and [day] the time whose day a bare clock time falls on
/// (today without one).
double? parseTimeInput(
  String text,
  double now,
  double offsetSeconds, [
  double? day,
]) {
  final input = text.trim().toLowerCase();
  if (input.isEmpty || !offsetSeconds.isFinite) return null;
  if (isNowInput(input)) return now.isFinite ? now : null;

  final relative = _relative.firstMatch(input);
  if (relative != null) {
    final amount = double.parse(relative[1]!);
    final unit = _unitSeconds[relative[2]!]!;
    return now.isFinite && amount.isFinite ? now - amount * unit : null;
  }

  final full = _full.firstMatch(input);
  if (full != null) {
    final zone = full[8];
    final offset = zone == null ? offsetSeconds : _zoneOffset(zone);
    final date = _civilDay(
      int.parse(full[1]!),
      int.parse(full[2]!),
      int.parse(full[3]!),
    );
    final seconds = _secondOfDay(full[4]!, full[5]!, full[6], full[7]);
    if (date == null || seconds == null || offset == null) return null;
    return date * 86400 + seconds - offset;
  }

  final clock = _clock.firstMatch(input);
  if (clock != null) {
    final seconds = _secondOfDay(clock[1]!, clock[2]!, clock[3], clock[4]);
    final on = day != null && day.isFinite ? day : now;
    if (seconds == null || !on.isFinite) return null;
    final today = ((on + offsetSeconds) / 86400).floor();
    return today * 86400 + seconds - offsetSeconds;
  }
  return null;
}

/// Whether [text] says `now`, which means "follow now" rather than the instant.
bool isNowInput(String text) => text.trim().toLowerCase() == 'now';

/// [epoch] as `(date: YYYY-MM-DD, time: HH:MM:SS)` in the zone, whole seconds.
///
/// Null outside the years 0 to 9999, and for a value that is not finite.
({String date, String time})? epochToDateTimeParts(
  double epoch,
  double offsetSeconds,
) {
  if (!epoch.isFinite || !offsetSeconds.isFinite) return null;
  final total = epoch.floor() + offsetSeconds.truncate();
  final days = (total / 86400).floor();
  final second = total - days * 86400;
  // Howard Hinnant's civil_from_days, the exact inverse of `_civilDay`.
  // `DateTime` would do for UTC, but not for a zone that is only an offset.
  final z = days + 719468;
  final era = (z / 146097).floor();
  final doe = z - era * 146097;
  final yoe = (doe - doe ~/ 1460 + doe ~/ 36524 - doe ~/ 146096) ~/ 365;
  final doy = doe - (365 * yoe + yoe ~/ 4 - yoe ~/ 100);
  final mp = (5 * doy + 2) ~/ 153;
  final day = doy - (153 * mp + 2) ~/ 5 + 1;
  final month = mp < 10 ? mp + 3 : mp - 9;
  final year = yoe + era * 400 + (month <= 2 ? 1 : 0);
  if (year < 0 || year > 9999) return null;
  return (
    date: '${_pad(year, 4)}-${_pad(month)}-${_pad(day)}',
    time:
        '${_pad(second ~/ 3600)}:${_pad(second % 3600 ~/ 60)}:'
        '${_pad(second % 60)}',
  );
}

/// The epoch of a `YYYY-MM-DD` [date] and an `HH:MM(:SS)` [time] in the zone.
double? dateTimePartsToEpoch(String date, String time, double offsetSeconds) {
  if (!offsetSeconds.isFinite) return null;
  final d = _isoDate.firstMatch(date.trim());
  final t = _isoTime.firstMatch(time.trim());
  if (d == null || t == null) return null;
  final day = _civilDay(int.parse(d[1]!), int.parse(d[2]!), int.parse(d[3]!));
  final seconds = _secondOfDay(t[1]!, t[2]!, t[3], t[4]);
  if (day == null || seconds == null) return null;
  return day * 86400 + seconds - offsetSeconds;
}

/// [epoch] as `YYYY-MM-DDTHH:MM:SS` in the zone, or an empty string.
String epochToDateTimeLocal(double epoch, double offsetSeconds) {
  final parts = epochToDateTimeParts(epoch, offsetSeconds);
  return parts == null ? '' : '${parts.date}T${parts.time}';
}

/// The epoch of a `YYYY-MM-DDTHH:MM(:SS)` [value] in the zone.
double? dateTimeLocalToEpoch(String value, double offsetSeconds) {
  final split = value.indexOf('T');
  if (split < 0) return null;
  return dateTimePartsToEpoch(
    value.substring(0, split),
    value.substring(split + 1),
    offsetSeconds,
  );
}

/// The display zone's name beside a time: `UTC`, `UTC+8`, `UTC+5:30`.
String zoneLabel(double offsetSeconds) {
  final whole = offsetSeconds.isFinite ? offsetSeconds.round() : 0;
  if (whole == 0) return 'UTC';
  final minutes = whole.abs() ~/ 60;
  final rest = minutes % 60;
  return 'UTC${whole < 0 ? '-' : '+'}${minutes ~/ 60}'
      '${rest == 0 ? '' : ':${_pad(rest)}'}';
}

final RegExp _relative = RegExp(r'^-\s*(\d+(?:\.\d+)?)\s*([smhd])$');

final RegExp _full = RegExp(
  r'^(\d{4})[-/](\d{1,2})[-/](\d{1,2})[ t]+(\d{1,2}):(\d{2})'
  r'(?::(\d{2})(\.\d+)?)?\s*'
  r'(z|utc(?:\s*[+-]\d{1,2}(?::?\d{2})?)?|[+-]\d{2}:?\d{2})?$',
);

final RegExp _clock = RegExp(r'^(\d{1,2}):(\d{2})(?::(\d{2})(\.\d+)?)?$');

final RegExp _isoDate = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

final RegExp _isoTime = RegExp(r'^(\d{2}):(\d{2})(?::(\d{2})(\.\d+)?)?$');

final RegExp _zone = RegExp(r'^(?:utc\s*)?([+-])(\d{1,2}):?(\d{2})?$');

const Map<String, int> _unitSeconds = {'s': 1, 'm': 60, 'h': 3600, 'd': 86400};

/// Seconds east of UTC of a lower-case zone suffix, or null past 14 h or
/// 59 min: no zone lies there, so the text means something else.
double? _zoneOffset(String zone) {
  if (zone == 'z' || zone == 'utc') return 0;
  final match = _zone.firstMatch(zone);
  if (match == null) return null;
  final hours = int.parse(match[2]!);
  final minutes = int.parse(match[3] ?? '0');
  if (hours > 14 || minutes > 59) return null;
  return (match[1] == '-' ? -1 : 1) * (hours * 3600.0 + minutes * 60);
}

double? _secondOfDay(String h, String m, String? s, String? fraction) {
  final hour = int.parse(h);
  final minute = int.parse(m);
  final second = int.parse(s ?? '0');
  if (hour > 23 || minute > 59 || second > 59) return null;
  return hour * 3600.0 +
      minute * 60 +
      second +
      (fraction == null ? 0 : double.parse('0$fraction'));
}

/// Days since 1970-01-01 of a proleptic Gregorian date, or null when there is
/// no such day (Howard Hinnant's days_from_civil).
int? _civilDay(int year, int month, int day) {
  if (month < 1 || month > 12 || day < 1 || day > _daysInMonth(year, month)) {
    return null;
  }
  final y = month <= 2 ? year - 1 : year;
  final era = (y / 400).floor();
  final yoe = y - era * 400;
  final mp = (month + 9) % 12;
  final doy = (153 * mp + 2) ~/ 5 + day - 1;
  final doe = yoe * 365 + yoe ~/ 4 - yoe ~/ 100 + doy;
  return era * 146097 + doe - 719468;
}

int _daysInMonth(int year, int month) {
  if (month == 2) {
    final leap = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
    return leap ? 29 : 28;
  }
  return const {4, 6, 9, 11}.contains(month) ? 30 : 31;
}

String _pad(int value, [int width = 2]) => value.toString().padLeft(width, '0');
