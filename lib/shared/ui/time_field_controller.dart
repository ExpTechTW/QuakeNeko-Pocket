/// What a time field holds and when it commits.
///
/// Enter or leaving the field commits; Escape cancels. An entry the field
/// cannot read, or one outside its limits, says why and commits nothing.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/shared/ui/followed_draft.dart';
import 'package:quakeneko_pocket/shared/ui/time_parse.dart';

/// Which times a field allows; nothing given allows every one.
@immutable
class TimeLimits {
  /// Limits for a field.
  const TimeLimits({this.min, this.max, this.noFuture = false});

  /// The earliest time, inclusive to the second below.
  final double? min;

  /// The latest time, inclusive to the second above.
  final double? max;

  /// Refuse a time later than now.
  final bool noFuture;
}

/// Why an entry did not commit.
enum TimeFieldError {
  /// The text means no time.
  invalid,

  /// The time is outside `min` to `max`.
  range,

  /// The time has not come yet.
  future,
}

/// What asked for a commit.
enum TimeFieldVia {
  /// The keyboard's enter or done key.
  enter,

  /// Leaving the field.
  blur,

  /// A button of the host.
  submit,
}

/// What a commit does with the field's text.
sealed class TimeFieldOutcome {
  const TimeFieldOutcome();
}

/// Leaving a field nobody touched: nothing happens.
final class TimeFieldKeep extends TimeFieldOutcome {
  /// Keeps the text.
  const TimeFieldKeep();
}

/// An emptied field shows its value again.
final class TimeFieldRevert extends TimeFieldOutcome {
  /// Goes back to the value.
  const TimeFieldRevert();
}

/// A time for the host.
@immutable
final class TimeFieldCommit extends TimeFieldOutcome {
  /// Commits [epoch].
  const TimeFieldCommit(this.epoch, {this.now = false});

  /// The time.
  final double epoch;

  /// True for the text `now`: follow now, not this instant.
  final bool now;

  @override
  bool operator ==(Object other) =>
      other is TimeFieldCommit && other.epoch == epoch && other.now == now;

  @override
  int get hashCode => Object.hash(epoch, now);

  @override
  String toString() => 'TimeFieldCommit($epoch, now: $now)';
}

/// An entry the field refuses: it keeps the text and shows why.
@immutable
final class TimeFieldRefusal extends TimeFieldOutcome {
  /// Refuses because of [error].
  const TimeFieldRefusal(this.error);

  /// The reason.
  final TimeFieldError error;

  @override
  bool operator ==(Object other) =>
      other is TimeFieldRefusal && other.error == error;

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'TimeFieldRefusal(${error.name})';
}

/// A field's text, as it decides a commit.
@immutable
class TimeFieldEntry {
  /// [text] over [value]; [dirty] once the user has typed.
  const TimeFieldEntry({required this.text, required this.dirty, this.value});

  /// What the input shows.
  final String text;

  /// Whether the user has typed since the text last followed [value].
  final bool dirty;

  /// The time the field follows, or null for none.
  final double? value;

  double? get _value => value != null && value!.isFinite ? value : null;
}

/// What an entry is read against.
@immutable
class TimeFieldContext {
  /// The clock, the display zone and the limits.
  const TimeFieldContext({
    required this.now,
    required this.offsetSeconds,
    this.limits,
  });

  /// The calibrated clock; NaN before there is one.
  final double now;

  /// The display zone.
  final double offsetSeconds;

  /// The limits, if any.
  final TimeLimits? limits;
}

/// [epoch] as the field shows it, `YYYY-MM-DD HH:MM:SS` in the zone, or an
/// empty string.
String formatTimeField(double? epoch, double offsetSeconds) {
  final parts = epoch == null
      ? null
      : epochToDateTimeParts(epoch, offsetSeconds);
  return parts == null ? '' : '${parts.date} ${parts.time}';
}

/// The commit rules.
///
/// Leaving an untouched field does nothing, while enter or a button takes its
/// value as it is, sub-second part included. Typed text is read, a bare clock
/// time on the day of the value; an emptied field goes back to the value.
TimeFieldOutcome timeFieldOutcome(
  TimeFieldEntry entry,
  TimeFieldVia via,
  TimeFieldContext context,
) {
  final value = entry._value;
  if (!entry.dirty) {
    if (via == TimeFieldVia.blur) return const TimeFieldKeep();
    if (value != null) return _withinLimits(value, false, context);
  }
  final text = entry.text.trim();
  if (text.isEmpty) return const TimeFieldRevert();
  final epoch = parseTimeInput(text, context.now, context.offsetSeconds, value);
  if (epoch == null) return const TimeFieldRefusal(TimeFieldError.invalid);
  return _withinLimits(epoch, isNowInput(text), context);
}

TimeFieldOutcome _withinLimits(
  double epoch,
  bool now,
  TimeFieldContext context,
) {
  final limits = context.limits;
  if (limits != null) {
    final min = limits.min;
    final max = limits.max;
    // The text shows whole seconds, so the limits are compared to whole
    // seconds: the first second on the screen must be one a person can type.
    if ((min != null && epoch < min.floorToDouble()) ||
        (max != null && epoch > max.ceilToDouble())) {
      return const TimeFieldRefusal(TimeFieldError.range);
    }
    if (limits.noFuture && context.now.isFinite && epoch > context.now) {
      return const TimeFieldRefusal(TimeFieldError.future);
    }
  }
  return TimeFieldCommit(epoch, now: now);
}

/// The nearest allowed time to what the text means (the value, when it means
/// nothing), or null with neither.
double? snapTimeField(TimeFieldEntry entry, TimeFieldContext context) {
  final value = entry._value;
  final epoch =
      parseTimeInput(entry.text, context.now, context.offsetSeconds, value) ??
      value;
  if (epoch == null) return null;
  final min = context.limits?.min;
  final max = context.limits?.max;
  var snapped = epoch;
  if (min != null && snapped < min) snapped = min;
  if (max != null && snapped > max) snapped = max;
  return snapped;
}

/// The state of a time field. The host owns it, so that an apply button beside
/// the field can commit it too; `TimeField` draws it.
class TimeFieldController extends ChangeNotifier {
  /// A field over [value], shown in the zone [offsetSeconds].
  TimeFieldController({
    required this.now,
    required this.onCommit,
    this._value,
    this._offsetSeconds = 0,
    this._limits,
  }) : _draft = initialDraft(_shown(_value, _offsetSeconds), () => '');

  /// The calibrated clock, for `now`, `-10m` and a time of today.
  final double Function() now;

  /// Called with every committed time.
  final void Function(
    double epoch, {
    required TimeFieldVia via,
    required bool now,
  })
  onCommit;

  double? _value;
  double _offsetSeconds;
  TimeLimits? _limits;
  DraftState<String> _draft;
  TimeFieldError? _error;

  static String? _shown(double? value, double offsetSeconds) {
    final text = formatTimeField(value, offsetSeconds);
    return text.isEmpty ? null : text;
  }

  /// What the input shows.
  String get text => _draft.draft;

  /// Whether the user has typed since the text last followed the value.
  bool get dirty => _draft.dirty;

  /// Why the last commit was refused, until the next edit.
  TimeFieldError? get error => _error;

  /// Whether [snap] could fix the error.
  bool get canSnap => _error == TimeFieldError.range;

  /// The display zone.
  double get offsetSeconds => _offsetSeconds;

  /// Whether a commit now would succeed, for an apply button.
  bool get valid =>
      timeFieldOutcome(_entry, TimeFieldVia.submit, _context)
          is TimeFieldCommit;

  TimeFieldEntry get _entry =>
      TimeFieldEntry(text: text, dirty: dirty, value: _value);

  TimeFieldContext get _context => TimeFieldContext(
    now: now(),
    offsetSeconds: _offsetSeconds,
    limits: _limits,
  );

  /// The outside changed: the field follows [value] unless it is being edited.
  ///
  /// Call it from `didUpdateWidget` or from a listener of the state that holds
  /// the value.
  void follow({
    required double? value,
    required double offsetSeconds,
    TimeLimits? limits,
  }) {
    _value = value;
    _offsetSeconds = offsetSeconds;
    _limits = limits;
    _draft = seeDraft(_draft, _shown(value, offsetSeconds));
    notifyListeners();
  }

  /// The user typed [text].
  void edit(String text) {
    _error = null;
    _draft = editDraft(_draft, text);
    notifyListeners();
  }

  /// Commits the text, or shows why not. True when it committed.
  bool commit(TimeFieldVia via) {
    final outcome = timeFieldOutcome(_entry, via, _context);
    switch (outcome) {
      case TimeFieldKeep():
        return false;
      case TimeFieldRevert():
        cancel();
        return false;
      case TimeFieldRefusal(:final error):
        _error = error;
        notifyListeners();
        return false;
      case TimeFieldCommit(:final epoch, now: final followNow):
        _error = null;
        _draft = commitDraft(_draft);
        notifyListeners();
        onCommit(epoch, via: via, now: followNow);
        return true;
    }
  }

  /// Drops the edit and the error: the field shows its value.
  void cancel() {
    _error = null;
    _draft = cancelDraft(_draft);
    notifyListeners();
  }

  /// Moves the entry into the limits, as typed text still to commit.
  void snap() {
    final snapped = snapTimeField(_entry, _context);
    if (snapped != null) edit(formatTimeField(snapped, _offsetSeconds));
  }
}
