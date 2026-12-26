/// The auto monitor's settings form.
///
/// The engine owns the settings and their ranges; what is typed is checked
/// against those ranges here, so the form can say why before anything is
/// sent. The engine checks again and stores only what passes.
library;

import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';

/// The association window must hold at least this many cycles.
const int windowSteps = 2;

/// Why a typed value cannot be used.
sealed class MonitorProblem {
  const MonitorProblem();
}

/// It is no number at all.
final class NotANumber extends MonitorProblem {
  /// The problem.
  const NotANumber();
}

/// It has a fraction, and seconds here are whole.
final class NotWhole extends MonitorProblem {
  /// The problem.
  const NotWhole();
}

/// It is outside the engine's range.
final class OutOfRange extends MonitorProblem {
  /// Outside [min] to [max], as text.
  const OutOfRange(this.min, this.max);

  /// The least it may be.
  final String min;

  /// The most it may be.
  final String max;
}

/// The window is shorter than [windowSteps] cycles.
final class WindowTooShort extends MonitorProblem {
  /// Shorter than [min] seconds.
  const WindowTooShort(this.min);

  /// The least it may be with the cycle beside it.
  final String min;
}

/// A code that is not `NET.STA`.
final class NotAStation extends MonitorProblem {
  /// [code] as it was typed.
  const NotAStation(this.code);

  /// The code.
  final String code;
}

/// What a field gives: a value, or the reason it has none.
typedef Checked<T> = ({T? value, MonitorProblem? problem});

Checked<T> _good<T>(T value) => (value: value, problem: null);
Checked<T> _bad<T>(MonitorProblem problem) => (value: null, problem: problem);

/// [value] as it is typed: `30`, not `30.0`.
String numberText(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toString();

double? _number(String text) {
  final value = double.tryParse(text.trim());
  return value != null && value.isFinite ? value : null;
}

MonitorProblem? _outside(double value, (double, double) range) {
  final (min, max) = range;
  return value >= min && value <= max
      ? null
      : OutOfRange(numberText(min), numberText(max));
}

Checked<double> _whole(String text, (double, double) range) {
  final value = _number(text);
  if (value == null) return _bad(const NotANumber());
  if (value != value.roundToDouble()) return _bad(const NotWhole());
  final outside = _outside(value, range);
  return outside == null ? _good(value) : _bad(outside);
}

/// The cycle: whole seconds in the engine's range.
Checked<double> checkStep(String text, MonitorLimits limits) =>
    _whole(text, limits.stepS);

/// The association window: whole seconds in the engine's range, and at least
/// [windowSteps] cycles of [step].
Checked<double> checkWindow(String text, double step, MonitorLimits limits) {
  final checked = _whole(text, limits.windowS);
  final value = checked.value;
  if (value == null || value >= step * windowSteps) return checked;
  return _bad(WindowTooShort(numberText(step * windowSteps)));
}

/// The alert threshold: a magnitude in the engine's range, to one decimal.
Checked<double> checkThreshold(String text, MonitorLimits limits) {
  final value = _number(text);
  if (value == null) return _bad(const NotANumber());
  final outside = _outside(value, limits.notifyMagnitude);
  // Half up, as the desktop rounds: a negative threshold is allowed.
  return outside == null
      ? _good((value * 10 + 0.5).floor() / 10)
      : _bad(outside);
}

final RegExp _stationCode = RegExp(r'^[A-Z0-9]{1,2}\.[A-Z0-9]{1,5}$');

// U+FF0C and U+3001: the commas of a Chinese and a Japanese keyboard.
final RegExp _separators = RegExp('[\\s,\uFF0C\u3001]+');

/// The excluded stations: `NET.STA` codes parted by commas, spaces or lines.
/// In capitals and without repeats, in the order they were typed.
Checked<List<String>> checkExclude(String text) {
  final codes = <String>{};
  for (final part in text.split(_separators)) {
    if (part.isEmpty) continue;
    final code = part.toUpperCase();
    if (!_stationCode.hasMatch(code)) return _bad(NotAStation(part));
    codes.add(code);
  }
  return _good(codes.toList());
}

/// The text of an exclusion list.
String excludeText(List<String> codes) => codes.join(', ');

/// The form's text fields.
typedef MonitorTexts = ({
  String threshold,
  String step,
  String window,
  String exclude,
});

/// What the fields show for [settings].
MonitorTexts monitorTexts(MonitorSettings settings) => (
  threshold: numberText(settings.notifyMagnitude),
  step: numberText(settings.stepS),
  window: numberText(settings.windowS),
  exclude: excludeText(settings.exclude),
);

/// The fields checked together. [next] is the settings they make on top of
/// the stored ones, null while any of them is wrong.
typedef MonitorDraft = ({
  MonitorProblem? threshold,
  MonitorProblem? step,
  MonitorProblem? window,
  MonitorProblem? exclude,
  MonitorSettings? next,
});

/// Checks [texts] against [limits], over the stored [settings].
MonitorDraft monitorDraft(
  MonitorTexts texts,
  MonitorSettings settings,
  MonitorLimits limits,
) {
  final threshold = checkThreshold(texts.threshold, limits);
  final step = checkStep(texts.step, limits);
  final window = checkWindow(
    texts.window,
    step.value ?? settings.stepS,
    limits,
  );
  final exclude = checkExclude(texts.exclude);
  final valid = [
    threshold.problem,
    step.problem,
    window.problem,
    exclude.problem,
  ].every((problem) => problem == null);
  return (
    threshold: threshold.problem,
    step: step.problem,
    window: window.problem,
    exclude: exclude.problem,
    next: valid
        ? settings.copyWith(
            notifyMagnitude: threshold.value!,
            stepS: step.value!,
            windowS: window.value!,
            exclude: exclude.value!,
          )
        : null,
  );
}
