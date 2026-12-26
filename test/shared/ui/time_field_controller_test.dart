import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/ui/time_field_controller.dart';

// 2026-11-10 03:43:20 UTC, 11:43:20 in Taipei.
const double t = 1794282200;
const double taipei = 8 * 3600;
const double nowEpoch = t + 3600;

TimeFieldEntry typed(String text, [double? value = t]) =>
    TimeFieldEntry(text: text, dirty: true, value: value);

TimeFieldContext context(
  double offset, {
  double now = nowEpoch,
  TimeLimits? limits,
}) => TimeFieldContext(now: now, offsetSeconds: offset, limits: limits);

const TimeFieldOutcome invalid = TimeFieldRefusal(TimeFieldError.invalid);
const TimeFieldOutcome range = TimeFieldRefusal(TimeFieldError.range);
const TimeFieldOutcome future = TimeFieldRefusal(TimeFieldError.future);

void main() {
  test('formatTimeField shows 24 h ISO in the zone, whole seconds', () {
    expect(formatTimeField(t, 0), '2026-11-10 03:43:20');
    expect(formatTimeField(t, taipei), '2026-11-10 11:43:20');
    expect(formatTimeField(t + 0.9, 0), '2026-11-10 03:43:20');
    // An afternoon time is 15:…, never 3 PM.
    expect(formatTimeField(t + 12 * 3600, 0), '2026-11-10 15:43:20');
    expect(formatTimeField(null, 0), '');
    expect(formatTimeField(double.nan, 0), '');
  });

  group('timeFieldOutcome', () {
    for (final (name, offset) in [('UTC', 0.0), ('Taipei', taipei)]) {
      test('reads every accepted format in $name', () {
        TimeFieldOutcome read(String text, [double? value = t]) =>
            timeFieldOutcome(
              typed(text, value),
              TimeFieldVia.enter,
              context(offset),
            );
        final stamp = formatTimeField(t, offset);
        final day = stamp.substring(0, 10);
        final clock = stamp.substring(11);
        expect(read(stamp), const TimeFieldCommit(t));
        expect(
          read('$day ${clock.substring(0, 5)}'),
          const TimeFieldCommit(t - 20),
        );
        expect(read('${day}T$clock.25'), const TimeFieldCommit(t + 0.25));
        expect(
          read('${day.replaceAll('-', '/')} $clock'),
          const TimeFieldCommit(t),
        );
        // The zone a stamp names wins over the display zone.
        for (final text in [
          '2026-11-10T03:43:20Z',
          '2026-11-10 03:43:20 UTC',
          '2026-11-10 11:43:20 UTC+8',
          '2026-11-10T11:43:20+08:00',
          '2026-11-10 11:43:20 +0800',
        ]) {
          expect(read(text), const TimeFieldCommit(t), reason: text);
        }
        // A clock time falls on the day of the value, or on today.
        expect(read(clock), const TimeFieldCommit(t));
        expect(read(clock.substring(0, 5)), const TimeFieldCommit(t - 20));
        expect(read(clock, t - 86400), const TimeFieldCommit(t - 86400));
        expect(read(clock, null), const TimeFieldCommit(t));
        expect(read('-10m'), const TimeFieldCommit(nowEpoch - 600));
        expect(read('-30s'), const TimeFieldCommit(nowEpoch - 30));
        expect(read('-2h'), const TimeFieldCommit(nowEpoch - 7200));
        expect(read('-1d'), const TimeFieldCommit(nowEpoch - 86400));
        expect(read('now'), const TimeFieldCommit(nowEpoch, now: true));
        expect(read(' NOW '), const TimeFieldCommit(nowEpoch, now: true));
      });
    }

    test('refuses what it cannot read, and 12 h forms', () {
      for (final text in [
        'yesterday',
        '10m',
        '-10x',
        '2026-13-01 00:00',
        '2026-02-29 00:00',
        '24:00',
        '12:60',
        '2026-11-10',
        '11/10/2026 03:43',
        '3:43 PM',
        '2026-11-10 03:43 PM',
      ]) {
        for (final offset in [0.0, taipei]) {
          expect(
            timeFieldOutcome(typed(text), TimeFieldVia.enter, context(offset)),
            invalid,
            reason: text,
          );
        }
      }
    });

    test('leaving an untouched field does nothing; enter takes its value', () {
      const untouched = TimeFieldEntry(
        text: '2026-11-10 03:43:20',
        dirty: false,
        value: t + 0.5,
      );
      expect(
        timeFieldOutcome(untouched, TimeFieldVia.blur, context(0)),
        isA<TimeFieldKeep>(),
      );
      for (final via in [TimeFieldVia.enter, TimeFieldVia.submit]) {
        expect(
          timeFieldOutcome(untouched, via, context(0)),
          const TimeFieldCommit(t + 0.5),
        );
      }
    });

    test('enter, leaving the field and a button commit typed text alike', () {
      for (final via in TimeFieldVia.values) {
        expect(
          timeFieldOutcome(typed('03:43:00'), via, context(0)),
          const TimeFieldCommit(t - 20),
        );
        expect(timeFieldOutcome(typed('nonsense'), via, context(0)), invalid);
      }
    });

    test('an emptied field goes back to its value', () {
      for (final via in [TimeFieldVia.enter, TimeFieldVia.blur]) {
        expect(
          timeFieldOutcome(typed('   '), via, context(0)),
          isA<TimeFieldRevert>(),
        );
      }
      // With no value and nothing typed, enter has nothing to commit.
      expect(
        timeFieldOutcome(
          const TimeFieldEntry(text: '', dirty: false),
          TimeFieldVia.enter,
          context(0),
        ),
        isA<TimeFieldRevert>(),
      );
    });

    test('refuses a time outside the loaded data, to the second', () {
      final loaded = context(
        0,
        limits: const TimeLimits(min: t - 300.5, max: t + 60.5),
      );
      TimeFieldOutcome at(String text) =>
          timeFieldOutcome(typed(text), TimeFieldVia.enter, loaded);
      expect(at('03:38:19'), isA<TimeFieldCommit>());
      expect(at('03:38:18'), range);
      expect(at('03:44:21'), isA<TimeFieldCommit>());
      expect(at('03:44:22'), range);
      // `now` is a time like any other there, and so is an untouched value.
      expect(at('now'), range);
      expect(
        timeFieldOutcome(
          const TimeFieldEntry(text: '', dirty: false, value: t + 3600),
          TimeFieldVia.enter,
          loaded,
        ),
        range,
      );
    });

    test('refuses a future time when asked; now itself is not one', () {
      const limits = TimeLimits(noFuture: true);
      final live = context(taipei, limits: limits);
      TimeFieldOutcome at(String text, TimeFieldContext context) =>
          timeFieldOutcome(typed(text), TimeFieldVia.enter, context);
      expect(at('-10m', live), const TimeFieldCommit(nowEpoch - 600));
      expect(at('now', live), const TimeFieldCommit(nowEpoch, now: true));
      expect(at(formatTimeField(nowEpoch + 1, taipei), live), future);
      // Without a clock nothing is in the future, and a full stamp reads.
      final noClock = context(0, now: double.nan, limits: limits);
      expect(at('2030-01-01 00:00:00', noClock), isA<TimeFieldCommit>());
      expect(at('now', noClock), invalid);
    });
  });

  group('snapTimeField', () {
    final loaded = context(
      0,
      limits: const TimeLimits(min: t - 300, max: t + 60),
    );

    test('moves the entry to the nearest edge', () {
      expect(snapTimeField(typed('03:30:00'), loaded), t - 300);
      expect(snapTimeField(typed('03:47:00'), loaded), t + 60);
      expect(snapTimeField(typed('03:43:00'), loaded), t - 20);
    });

    test('snaps the value when the text does not read', () {
      expect(snapTimeField(typed('nonsense', t + 999), loaded), t + 60);
      expect(snapTimeField(typed('nonsense', null), loaded), isNull);
    });
  });

  group('TimeFieldController', () {
    test('follows its value, keeps an edit, and hands over a commit', () {
      final commits = <(double, TimeFieldVia, bool)>[];
      final field = TimeFieldController(
        now: () => nowEpoch,
        value: t,
        onCommit: (epoch, {required via, required now}) =>
            commits.add((epoch, via, now)),
      );
      addTearDown(field.dispose);
      expect(field.text, '2026-11-10 03:43:20');
      field.follow(value: t + 1, offsetSeconds: taipei);
      expect(field.text, '2026-11-10 11:43:21');
      field.edit('11:00');
      field.follow(value: t + 2, offsetSeconds: taipei);
      expect(field.text, '11:00');
      expect(field.valid, isTrue);
      expect(field.commit(TimeFieldVia.enter), isTrue);
      expect(commits, [(t - 2600, TimeFieldVia.enter, false)]);
      // The value moved during the edit, so the field follows it at once.
      expect(field.text, '2026-11-10 11:43:22');
    });

    test('shows a refusal until the next edit, and offers a snap', () {
      final field = TimeFieldController(
        now: () => nowEpoch,
        value: t,
        limits: const TimeLimits(min: t - 60, max: t + 60),
        onCommit: (_, {required via, required now}) => fail('committed'),
      );
      addTearDown(field.dispose);
      field.edit('gibberish');
      expect(field.valid, isFalse);
      expect(field.commit(TimeFieldVia.blur), isFalse);
      expect(field.error, TimeFieldError.invalid);
      expect(field.canSnap, isFalse);
      field.edit('05:00');
      expect(field.error, isNull);
      expect(field.commit(TimeFieldVia.enter), isFalse);
      expect(field.canSnap, isTrue);
      field.snap();
      expect(field.text, '2026-11-10 03:44:20');
      expect(field.error, isNull);
      expect(field.dirty, isTrue);
      field.cancel();
      expect(field.text, '2026-11-10 03:43:20');
      expect(field.dirty, isFalse);
    });
  });
}
