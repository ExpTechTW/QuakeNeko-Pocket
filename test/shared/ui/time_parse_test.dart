import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/ui/time_parse.dart';

// 2026-11-10 03:43:20 UTC.
const double t = 1794282200;
const double taipei = 8 * 3600;

double utc(int y, int m, int d, [int h = 0, int min = 0]) =>
    DateTime.utc(y, m, d, h, min).millisecondsSinceEpoch / 1000;

void main() {
  group('parseTimeInput', () {
    test('reads full dates in the display zone', () {
      expect(parseTimeInput('2026-11-10 03:43:20', t + 3600, 0), t);
      expect(parseTimeInput('2026-11-10 03:43', t + 3600, 0), t - 20);
      expect(parseTimeInput('2026-11-10 11:43:20', t + 3600, taipei), t);
      expect(parseTimeInput('2026/11/10T03:43:20.25', t + 3600, 0), t + 0.25);
      expect(parseTimeInput(' 2026-1-5 00:00 ', t, 0), utc(2026, 1, 5));
    });

    test('reads a clock time as today in the display zone', () {
      // 01:00 in Taipei on 11-11 is 17:00 UTC on 11-10.
      const now = t + 13.25 * 3600;
      expect(parseTimeInput('03:43:20', now, 0), t);
      expect(parseTimeInput('03:43', now, 0), t - 20);
      // In Taipei it is already 11-11.
      expect(parseTimeInput('00:30', now, taipei), utc(2026, 11, 10, 16, 30));
    });

    test('reads offsets back from now, and now itself', () {
      expect(parseTimeInput('-10m', t, 0), t - 600);
      expect(parseTimeInput('-2h', t, taipei), t - 7200);
      expect(parseTimeInput('-30s', t, 0), t - 30);
      expect(parseTimeInput('- 1.5 d', t, 0), t - 1.5 * 86400);
      expect(parseTimeInput('now', t, taipei), t);
      expect(parseTimeInput(' NOW ', t, 0), t);
    });

    test('rejects anything else', () {
      for (final text in [
        '',
        'yesterday',
        '10m',
        '-10x',
        '2026-13-01 00:00',
        '2026-02-29 00:00',
        '2026-11-31 00:00',
        '24:00',
        '12:60',
        '12:00:61',
        '2026-11-10',
      ]) {
        expect(parseTimeInput(text, t, 0), isNull, reason: text);
      }
      expect(parseTimeInput('now', double.nan, 0), isNull);
    });

    test('reads a full date in the zone it names', () {
      for (final text in [
        '2026-11-10T03:43:20Z',
        '2026-11-10 03:43:20 z',
        '2026-11-10 03:43:20 UTC',
        '2026-11-10T11:43:20+08:00',
        '2026-11-10 11:43:20 +0800',
        '2026-11-10 11:43:20 UTC+8',
        '2026-11-10 11:43:20 utc+08:00',
        '2026-11-09T22:43:20-05:00',
        '2026-11-10 09:13:20 UTC+5:30',
      ]) {
        expect(parseTimeInput(text, t + 3600, taipei), t, reason: text);
        expect(parseTimeInput(text, t + 3600, 0), t, reason: text);
      }
      expect(parseTimeInput('2026-11-10T03:43:20.5Z', t, taipei), t + 0.5);
      for (final text in [
        '2026-11-10 03:43:20 +15:00',
        '2026-11-10 03:43:20 +08:60',
        '2026-11-10 03:43:20 +8',
        '2026-11-10 03:43:20 GMT',
        '03:43:20Z',
      ]) {
        expect(parseTimeInput(text, t, 0), isNull, reason: text);
      }
    });

    test(
      'reads a full date without a clock; the forms that need it do not',
      () {
        expect(parseTimeInput('2026-11-10 03:43:20', double.nan, 0), t);
        expect(parseTimeInput('2026-11-10T03:43:20Z', double.nan, taipei), t);
        expect(parseTimeInput('-10m', double.nan, 0), isNull);
        expect(parseTimeInput('03:43', double.nan, 0), isNull);
        expect(parseTimeInput('2026-11-10 03:43:20', t, double.nan), isNull);
      },
    );

    test('reads a clock time on the day it is given', () {
      const day = t - 2 * 86400 + 600;
      expect(parseTimeInput('03:43:20', t + 3600, 0, day), t - 2 * 86400);
      // The day is the display zone's: 00:30 in Taipei on 11-10 is 16:30 UTC
      // on 11-09.
      expect(
        parseTimeInput('00:30', t + 86400, taipei, t),
        utc(2026, 11, 9, 16, 30),
      );
      // Without a usable day, today.
      expect(parseTimeInput('03:43:20', t + 3600, 0, double.nan), t);
      expect(parseTimeInput('03:43:20', double.nan, 0, t), t);
      // The day changes nothing else.
      expect(parseTimeInput('-10m', t, 0, t - 86400), t - 600);
      expect(parseTimeInput('now', t, 0, t - 86400), t);
    });

    test('accepts leap days', () {
      expect(parseTimeInput('2028-02-29 12:00', t, 0), utc(2028, 2, 29, 12));
    });

    test('knows the text that means follow now', () {
      expect(isNowInput(' Now'), isTrue);
      expect(isNowInput('-0s'), isFalse);
    });
  });

  group('date and time parts', () {
    test('round-trip in UTC and Taipei', () {
      expect(epochToDateTimeParts(t, 0), (
        date: '2026-11-10',
        time: '03:43:20',
      ));
      expect(epochToDateTimeParts(t, taipei), (
        date: '2026-11-10',
        time: '11:43:20',
      ));
      expect(dateTimePartsToEpoch('2026-11-10', '03:43:20', 0), t);
      expect(dateTimePartsToEpoch('2026-11-10', '11:43:20', taipei), t);
      expect(dateTimePartsToEpoch('2026-11-10', '03:43', 0), t - 20);
    });

    test('round-trip as one string', () {
      expect(epochToDateTimeLocal(t, 0), '2026-11-10T03:43:20');
      expect(epochToDateTimeLocal(t, taipei), '2026-11-10T11:43:20');
      expect(dateTimeLocalToEpoch('2026-11-10T03:43:20', 0), t);
      expect(dateTimeLocalToEpoch('2026-11-10T11:43:20', taipei), t);
      expect(dateTimeLocalToEpoch('2026-11-10T03:43', 0), t - 20);
    });

    test('refuse an invalid or empty string', () {
      expect(epochToDateTimeParts(double.nan, 0), isNull);
      expect(epochToDateTimeLocal(double.infinity, 0), '');
      expect(dateTimePartsToEpoch('', '12:00:00', 0), isNull);
      expect(dateTimePartsToEpoch('2026-02-29', '12:00:00', 0), isNull);
      expect(dateTimePartsToEpoch('2026-11-10', '25:00:00', 0), isNull);
      expect(dateTimeLocalToEpoch('', 0), isNull);
      expect(dateTimeLocalToEpoch('2026-11-10 12:00:00', 0), isNull);
    });

    test('agree with the platform calendar around every month and era', () {
      for (final date in [
        DateTime.utc(0, 3),
        DateTime.utc(1899, 12, 31, 23, 59, 59),
        DateTime.utc(1969, 12, 31, 23, 59, 59),
        DateTime.utc(1970),
        DateTime.utc(2000, 2, 29, 6),
        DateTime.utc(2100, 2, 28),
        DateTime.utc(9999, 12, 31, 23, 59, 59),
        for (var month = 1; month <= 12; month++) DateTime.utc(2026, month, 28),
      ]) {
        final epoch = date.millisecondsSinceEpoch / 1000;
        final iso = date.toIso8601String();
        expect(epochToDateTimeLocal(epoch, 0), iso.substring(0, 19));
        expect(dateTimeLocalToEpoch(iso.substring(0, 19), 0), epoch);
      }
    });
  });

  test('names a zone by its offset', () {
    expect(zoneLabel(0), 'UTC');
    expect(zoneLabel(-0.0), 'UTC');
    expect(zoneLabel(taipei), 'UTC+8');
    expect(zoneLabel(taipei + 0.4), 'UTC+8');
    expect(zoneLabel(9 * 3600), 'UTC+9');
    expect(zoneLabel(-5 * 3600), 'UTC-5');
    expect(zoneLabel(5.5 * 3600), 'UTC+5:30');
    expect(zoneLabel(-3.5 * 3600), 'UTC-3:30');
  });
}
