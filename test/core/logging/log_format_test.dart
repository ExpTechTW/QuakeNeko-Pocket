import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:talker_flutter/talker_flutter.dart';

void main() {
  test('log lines match the colorizer clock and tag', () {
    final line = logLine(
      tag: 'WARN',
      time: DateTime(2026, 1, 1, 5, 32, 38),
      message: 'seedlink down',
    );
    expect(line, '[5:32:38][WARN]    : seedlink down');

    final tag = RegExp(
      r'^(\[[0-9]{1,2}:[0-9]{2}:[0-9]{2}\])'
      r'(\[(?:CRITICAL|ERROR|WARN|INFO|DEBUG|VERBOSE)\] *)',
    );
    for (final level in [
      'CRITICAL',
      'ERROR',
      'WARN',
      'INFO',
      'DEBUG',
      'VERBOSE',
    ]) {
      final sample = logLine(
        tag: level,
        time: DateTime(2026, 1, 1, 5, 32, 38),
        message: 'x',
      );
      expect(tag.hasMatch(sample), isTrue, reason: sample);
    }
  });

  test('Talker lines are rewritten into that shape', () {
    const formatter = TagFormatter();
    final settings = TalkerLoggerSettings(enableColors: false);
    final formatted = formatter.fmt(
      LogDetails(
        message: '[WARN] | 5:32:38 655ms | seedlink down',
        level: LogLevel.warning,
        pen: AnsiPen(),
      ),
      settings,
    );
    expect(formatted, '[5:32:38][WARN]    : seedlink down');
  });
}
