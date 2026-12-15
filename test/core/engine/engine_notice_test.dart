import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

void main() {
  test('fromJson keeps the type and the other fields', () {
    final notice = EngineNotice.fromJson(
      '{"type":"status","source":"earthscope","phase":"connected","detail":""}',
    );
    expect(notice, isNotNull);
    expect(notice!.type, 'status');
    expect(notice.data['source'], 'earthscope');
    expect(notice.data['phase'], 'connected');
    expect(notice.data.containsKey('type'), isFalse);
  });

  test('fromJson drops an object with no type', () {
    expect(EngineNotice.fromJson('{"source":"earthscope"}'), isNull);
    expect(EngineNotice.fromJson('{"type":""}'), isNull);
    expect(EngineNotice.fromJson('[]'), isNull);
  });

  test('fromJson drops text that is not json', () {
    expect(EngineNotice.fromJson('{'), isNull);
    expect(EngineNotice.fromJson(''), isNull);
  });
}
