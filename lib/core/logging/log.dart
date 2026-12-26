/// Application-wide logging facade.
///
/// Always log through [Log] — never `print` or `debugPrint`. Console lines are
/// plain text in the shape `tool/internal/colorize_logs.sh` colours:
///
///     [5:32:38][WARN]    : message
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Application-wide logging facade.
///
/// Uncaught Flutter and async errors are captured by [installErrorHandlers].
/// There is no crash reporter: a line lives in memory and on the console.
/// Warnings and errors also go to the engine's log once it runs ([forwardTo]),
/// which is the one on disk and on the log page.
abstract final class Log {
  /// Monotonic stopwatch for "how long after launch" markers.
  ///
  /// A `static final` initialises lazily, on first read. [startClock] is that
  /// read, so zero is bootstrap rather than whoever happened to look first.
  static final Stopwatch sinceStart = Stopwatch()..start();

  /// Starts the launch clock. Must be the first statement of `bootstrap`.
  static void startClock() => sinceStart
    ..reset()
    ..start();

  /// Milliseconds since [startClock].
  static int get sinceStartMs => sinceStart.elapsedMilliseconds;

  static final TalkerSettings _settings = TalkerSettings(
    useConsoleLogs: kDebugMode,
    // `WARN` rather than `WARNING` so the tag matches colorize_logs.sh.
    titles: {
      TalkerKey.verbose: 'VERBOSE',
      TalkerKey.debug: 'DEBUG',
      TalkerKey.info: 'INFO',
      TalkerKey.warning: 'WARN',
      TalkerKey.error: 'ERROR',
      TalkerKey.critical: 'CRITICAL',
      TalkerKey.exception: 'EXCEPTION',
    },
  );

  /// Whether to colour the level tag in console output.
  ///
  /// Off unless `--dart-define=QNP_LOG_COLOR=true`, and never on iOS: the
  /// platform log path escapes the escape character (flutter/flutter#20663).
  /// `tool/internal/colorize_logs.sh` colours a plain tag; ANSI in the app would
  /// hide it.
  static final bool enableConsoleColor =
      const bool.fromEnvironment('QNP_LOG_COLOR') && !Platform.isIOS;

  static final TalkerLogger _logger = TalkerLogger(
    settings: TalkerLoggerSettings(enableColors: enableConsoleColor),
    formatter: const TagFormatter(),
  );

  /// The underlying Talker instance.
  static final Talker talker = Talker(settings: _settings, logger: _logger);

  /// Verbose / diagnostic message.
  static void debug(String message) => talker.debug(message);

  /// Informational message.
  static void info(String message) => talker.info(message);

  /// Warning.
  static void warning(String message) => talker.warning(message);

  /// Error, with an optional [error] object and [stackTrace].
  static void error(String message, [Object? error, StackTrace? stackTrace]) =>
      talker.error(message, error, stackTrace);

  /// Records a caught exception.
  static void handle(Object error, [StackTrace? stackTrace, String? message]) {
    talker.handle(error, stackTrace, message);
  }

  /// Sends every warning and error to [sink] as well, from the first one of
  /// this run on.
  ///
  /// [sink] gets `warn` or `error` and one line of text. It must not log: that
  /// line would come back to it.
  static StreamSubscription<void> forwardTo(
    void Function(String level, String message) sink,
  ) {
    void forward(TalkerData data) {
      final level = switch (data.logLevel) {
        LogLevel.warning => 'warn',
        LogLevel.error || LogLevel.critical => 'error',
        // An exception that was caught carries no level.
        null when (data.exception ?? data.error) != null => 'error',
        _ => null,
      };
      if (level != null) sink(level, _oneLine(data));
    }

    talker.history.toList().forEach(forward);
    return talker.stream.listen(forward);
  }

  /// The message, the error, and where it was thrown.
  static String _oneLine(TalkerData data) {
    final where = '${data.stackTrace ?? ''}'
        .split('\n')
        .where((frame) => frame.contains('package:quakeneko_pocket/'))
        .map((frame) => frame.replaceFirst(RegExp(r'^#\d+\s+'), '').trim())
        .firstOrNull;
    return [
      [
        if (data.message case final message? when message.isNotEmpty) message,
        if (data.exception ?? data.error case final error?) '$error',
      ].join(': ').replaceAll(RegExp(r'\s+'), ' '),
      if (where != null) 'at $where',
    ].join(' ');
  }

  static const _repeatLimit = 8;
  static const _repeatWindow = Duration(seconds: 5);

  /// Signature -> (times seen, when the window opened).
  static final Map<String, (int, Duration)> _repeats = {};

  /// Drops a repeat of the same error so a layout fault cannot flood the log.
  static bool _admitError(String signature) {
    final now = sinceStart.elapsed;
    final prior = _repeats[signature];
    if (prior == null || now - prior.$2 > _repeatWindow) {
      if (_repeats.length > 64) _repeats.clear();
      _repeats[signature] = (1, now);
      return true;
    }
    final seen = prior.$1 + 1;
    _repeats[signature] = (seen, prior.$2);
    if (seen == _repeatLimit + 1) {
      talker.info(
        'error repeated $_repeatLimit times, suppressing: $signature',
      );
    }
    return seen <= _repeatLimit;
  }

  /// Routes uncaught Flutter and async errors into the log.
  ///
  /// Call once during start-up (see `bootstrap`).
  static void installErrorHandlers() {
    FlutterError.onError = (details) {
      if (!_admitError('${details.library}/${details.summary}')) return;
      if (kDebugMode) FlutterError.presentError(details);
      talker.handle(
        details.exception,
        details.stack,
        details.summary.toString(),
      );
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      if (!_admitError(error.runtimeType.toString())) return true;
      talker.handle(error, stack);
      return true;
    };
  }
}

/// The widest tag written here, so every colon lands in the same column.
const int _tagWidth = 10; // `[CRITICAL]`

/// One log line, in the shape the console and `tool/internal/colorize_logs.sh`
/// share.
///
///     [5:32:38][INFO]    : message
String logLine({
  required String tag,
  required DateTime time,
  required String message,
}) {
  final clock =
      '${time.hour}:${time.minute.toString().padLeft(2, '0')}'
      ':${time.second.toString().padLeft(2, '0')}';
  return '[$clock]${'[$tag]'.padRight(_tagWidth)}: $message';
}

/// Rewrites Talker's own line into [logLine]'s shape.
///
/// Talker hands a formatter the finished string `[TITLE] | TIME | message`.
class TagFormatter implements LoggerFormatter {
  /// Creates a formatter that emits [logLine].
  const TagFormatter();

  /// `[INFO] | 5:32:38 655ms | message`
  static final RegExp _talkerLine = RegExp(
    r'^\[([^\]]+)\] \| (\d{1,2}):(\d{2}):(\d{2})[^|]*\| ',
  );

  @override
  String fmt(LogDetails details, TalkerLoggerSettings settings) {
    final raw = details.message?.toString() ?? '';
    final match = _talkerLine.firstMatch(raw);
    if (match == null) return raw;

    final tag = match.group(1)!;
    final clock = '${match.group(2)}:${match.group(3)}:${match.group(4)}';
    final message = raw.substring(match.end);
    final head = '[$clock]${'[$tag]'.padRight(_tagWidth)}';
    if (!settings.enableColors) return '$head: $message';
    return '[$clock]${details.pen.write('[$tag]'.padRight(_tagWidth))}'
        ': $message';
  }
}
