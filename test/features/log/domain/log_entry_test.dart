import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/log/domain/log_entry.dart';

LogEntry _entry(int seq, {LogLevel level = LogLevel.info, String? message}) =>
    LogEntry(
      seq: seq,
      time: '12:00:00.000',
      level: level,
      target: 'qn_engine::service::live',
      message: message ?? 'm$seq',
    );

List<int> _seqs(List<LogEntry> entries) => [for (final e in entries) e.seq];

void main() {
  group('appending a batch', () {
    test('is appending its lines one by one', () {
      final got = appendLogEntries(
        [_entry(1), _entry(2)],
        [
          for (final seq in [3, 3, 4, 2, 5, 5]) _entry(seq),
        ],
      );
      expect(_seqs(got), [1, 2, 3, 4, 2, 5]);
    });

    test('skips a line repeating the last one, also across batches', () {
      final start = [_entry(1), _entry(2)];
      expect(appendLogEntries(start, [_entry(2)]), same(start));
      expect(appendLogEntries(start, []), same(start));
      expect(_seqs(appendLogEntries(start, [_entry(2), _entry(3)])), [1, 2, 3]);
    });

    test('keeps only the newest past the cap', () {
      final start = [for (var i = 0; i < 5; i++) _entry(i)];
      final batch = [for (var i = 0; i < 4; i++) _entry(10 + i)];
      expect(_seqs(appendLogEntries(start, batch, max: 6)), [
        3,
        4,
        10,
        11,
        12,
        13,
      ]);
    });
  });

  test('reads a line of the engine, whatever it calls the level', () {
    LogLevel of(String level) => LogEntry.fromJson({'level': level}).level;
    expect(of('ERROR'), LogLevel.error);
    expect(of('warning'), LogLevel.warn);
    expect(of('trace'), LogLevel.trace);
    expect(of('notice'), LogLevel.info);
  });

  test('a line never holds a password or a webhook token', () {
    final entry = LogEntry.fromJson({
      'seq': 1,
      'time': '12:00:00.000',
      'level': 'warn',
      'target': 'qn_net::fdsn',
      'message':
          'GET https://someone:not-a-secret@example.org/query failed; '
          'POST https://discord.com/api/webhooks/1/not-a-real-token failed',
    });
    expect(entry.line, startsWith('12:00:00.000 [WARN] [qn_net::fdsn] GET '));
    expect(entry.line, isNot(contains('not-a-')));
    expect(entry.contains('not-a-'), isFalse);
  });

  test('a target is its crate and its last part', () {
    expect(_entry(1).shortTarget, 'qn_engine::live');
    expect(
      LogEntry.fromJson({'target': 'qn_net::sntp'}).shortTarget,
      'qn_net::sntp',
    );
  });

  test('counts and filters by level, trace with debug', () {
    final entries = [
      _entry(1, level: LogLevel.error),
      _entry(2, level: LogLevel.warn),
      _entry(3),
      _entry(4, level: LogLevel.debug),
      _entry(5, level: LogLevel.trace),
    ];
    expect(logCounts(entries), {
      LogFilter.all: 5,
      LogFilter.error: 1,
      LogFilter.warn: 1,
      LogFilter.info: 1,
      LogFilter.debug: 2,
    });
    expect(_seqs(filterLog(entries, LogFilter.debug, '')), [4, 5]);
    expect(_seqs(filterLog(entries, LogFilter.all, ' M3 ')), [3]);
    expect(_seqs(filterLog(entries, LogFilter.all, 'service')), [
      1,
      2,
      3,
      4,
      5,
    ]);
    expect(filterLog(entries, LogFilter.error, 'm3'), isEmpty);
  });
}
