/// The lines of the runtime log, and what the page does with them.
library;

import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

/// How bad a line is.
enum LogLevel {
  /// Something failed.
  error('ERR'),

  /// Something is off.
  warn('WRN'),

  /// What the app does.
  info('INF'),

  /// Detail for whoever looks for a fault.
  debug('DBG'),

  /// More of it.
  trace('TRC');

  const LogLevel(this.short);

  /// Its code on a line, the same in every language.
  final String short;

  /// The level the engine calls [name]; one it does not know is [info].
  static LogLevel of(String name) => switch (name.toLowerCase()) {
    'error' => error,
    'warn' || 'warning' => warn,
    'debug' => debug,
    'trace' => trace,
    _ => info,
  };
}

/// One line.
final class LogEntry {
  /// The line [seq].
  LogEntry({
    required this.seq,
    required this.time,
    required this.level,
    required this.target,
    required this.message,
  });

  /// Reads a line of the engine. Passwords and tokens are masked here, so no
  /// view, copy or search ever holds one.
  factory LogEntry.fromJson(Object? json) {
    final wire = Wire(json);
    return LogEntry(
      seq: wire.integer('seq'),
      time: wire.text('time'),
      level: LogLevel.of(wire.text('level')),
      target: wire.text('target'),
      message: maskSecrets(wire.text('message')),
    );
  }

  /// Counts up from the start of the process.
  final int seq;

  /// `HH:MM:SS.mmm`, the device's clock.
  final String time;

  /// How bad it is.
  final LogLevel level;

  /// The module that wrote it, such as `qn_engine::service::live`.
  final String target;

  /// The words.
  final String message;

  /// [target] by its crate and its last part.
  String get shortTarget {
    final parts = target.split('::');
    return parts.length <= 2 ? target : '${parts.first}::${parts.last}';
  }

  /// The line as it is copied.
  String get line => '$time [${level.name.toUpperCase()}] [$target] $message';

  /// Whether [needle], in lower case, is in the line.
  bool contains(String needle) =>
      message.toLowerCase().contains(needle) ||
      target.toLowerCase().contains(needle) ||
      time.toLowerCase().contains(needle);
}

/// The most lines the page holds.
const int maxLogEntries = 2500;

/// [entries] with [batch] after them, as appending one by one would: a line
/// that repeats the last one's number is left out, and only the newest [max]
/// stay. The same list when nothing is added.
List<LogEntry> appendLogEntries(
  List<LogEntry> entries,
  List<LogEntry> batch, {
  int max = maxLogEntries,
}) {
  var last = entries.lastOrNull?.seq;
  final added = <LogEntry>[];
  for (final entry in batch) {
    if (entry.seq == last) continue;
    added.add(entry);
    last = entry.seq;
  }
  if (added.isEmpty) return entries;
  final next = [...entries, ...added];
  return next.length > max ? next.sublist(next.length - max) : next;
}

/// Which lines are shown.
enum LogFilter {
  /// Every one.
  all(null),

  /// Errors.
  error('ERROR', {LogLevel.error}),

  /// Warnings.
  warn('WARN', {LogLevel.warn}),

  /// Info.
  info('INFO', {LogLevel.info}),

  /// Debug, and the trace under it.
  debug('DEBUG', {LogLevel.debug, LogLevel.trace});

  const LogFilter(this.code, [this.levels = const {}]);

  /// Its name, a code like the levels'; [all] has a word for one.
  final String? code;

  /// The levels it lets through; none for [all].
  final Set<LogLevel> levels;

  /// Whether a line of [level] is shown.
  bool accepts(LogLevel level) => this == all || levels.contains(level);
}

/// How many of [entries] each filter shows.
Map<LogFilter, int> logCounts(List<LogEntry> entries) {
  final counts = {for (final filter in LogFilter.values) filter: 0};
  for (final entry in entries) {
    for (final filter in LogFilter.values) {
      if (filter.accepts(entry.level)) counts[filter] = counts[filter]! + 1;
    }
  }
  return counts;
}

/// The lines [filter] lets through that hold [query].
List<LogEntry> filterLog(
  List<LogEntry> entries,
  LogFilter filter,
  String query,
) {
  final needle = query.trim().toLowerCase();
  return [
    for (final entry in entries)
      if (filter.accepts(entry.level))
        if (needle.isEmpty || entry.contains(needle)) entry,
  ];
}
