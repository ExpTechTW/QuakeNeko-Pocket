import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';

void main() {
  test('offset_s is added as-is, and only a new value is stored', () async {
    final source = EngineTimeSource();
    expect(source.isSynced, isFalse);
    expect(source.offset, Duration.zero);
    await source.sync();

    // +0.25 s: server ahead, device behind. Same sign as TimeSource.offset.
    final behind = Duration(milliseconds: 250);
    source.update(offset: behind, synced: true);
    expect(source.offset, behind);
    expect(source.isSynced, isTrue);
    expect(identical(source.offset, behind), isTrue);

    source.update(offset: Duration(milliseconds: 250), synced: true);
    expect(identical(source.offset, behind), isTrue);

    // −0.125 s: server behind, device ahead. Still not negated.
    final ahead = Duration(microseconds: -125000);
    source.update(offset: ahead, synced: true);
    expect(source.offset, ahead);
    expect(identical(source.offset, behind), isFalse);

    final device = DateTime.now().toUtc();
    final reading = source.utcNow();
    // −125 ms, not −125 s: the duration is microseconds.
    expect(
      reading.difference(device).inMilliseconds,
      inInclusiveRange(-200, -50),
    );

    source.update(offset: ahead, synced: false);
    expect(source.isSynced, isFalse);
    expect(identical(source.offset, ahead), isTrue);
  });
}
