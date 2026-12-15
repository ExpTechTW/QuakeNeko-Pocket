import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/realtime/app_time.dart';

void main() {
  tearDown(() => AppTime.install(const ZeroOffsetTimeSource()));

  test('utc reflects the offset of a replaced time source', () {
    final wall = DateTime.utc(2026, 6, 1, 4);
    const offset = Duration(seconds: 90);
    AppTime.install(_FixedSource(wall, offset));

    expect(AppTime.utc, wall.add(offset));
    expect(AppTime.calibratedTimeOffset, offset);
    expect(AppTime.isSynced, isTrue);
    expect(AppTime.utc8, wall.add(offset).add(const Duration(hours: 8)));
  });
}

final class _FixedSource implements TimeSource {
  _FixedSource(this._utc, this.offset);

  final DateTime _utc;

  @override
  final Duration offset;

  @override
  bool get isSynced => true;

  @override
  DateTime utcNow() => _utc.add(offset);

  @override
  Future<void> sync() async {}
}
