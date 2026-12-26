import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/features/wave/domain/job_bar.dart';

void main() {
  const picked = MessageView(key: 'event.picked');
  ProgressView job(String stage, int done, int total) =>
      ProgressView(stage: stage, done: done, total: total);

  late JobBarMemory memory;
  setUp(() => memory = JobBarMemory());

  JobBarView at(int ms, {ProgressView? live, MessageView? message}) =>
      memory.at(
        Duration(milliseconds: ms),
        live: live,
        message: message,
      );

  test('nothing runs', () {
    expect(at(0), (progress: null, message: null, until: null));
    // A message of a job that ended before the bar was there is not news.
    expect(at(10, message: picked).message, isNull);
  });

  test('a job that ends at once can still be read', () {
    final picking = job('picking', 1, 8);
    expect(at(0, live: picking).progress, picking);
    final after = at(200);
    expect(after.progress, picking);
    expect(after.until, JobBarMemory.least);
    expect(at(700).progress, isNull);
  });

  test('the outcome stays for a moment', () {
    at(0, live: job('picking', 1, 8));
    final done = at(200, message: picked);
    expect(done.progress, isNull);
    expect(done.message, picked);
    expect(done.until, const Duration(milliseconds: 3200));
    expect(at(3199, message: picked).message, picked);
    expect(at(3200, message: picked).message, isNull);
    expect(at(9000, message: picked).message, isNull);
  });

  test('a stage is seen complete before the next one', () {
    at(0, live: job('loading', 8, 8));
    final next = job('picking', 0, 4);
    final held = at(100, live: next);
    expect(held.progress, job('loading', 8, 8));
    expect(held.until, const Duration(milliseconds: 400));
    expect(at(400, live: next).progress, next);
  });

  test('a new job takes the place of an old outcome', () {
    at(0, live: job('picking', 1, 8));
    at(200, message: picked);
    final locating = job('locating', 0, 0);
    final view = at(300, live: locating, message: picked);
    expect(view.progress, locating);
    expect(view.message, isNull);
  });
}
