import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/features/settings/domain/response_text.dart';

void main() {
  test('an epoch is named by its channel and its days', () {
    const row = ResponseEpochEntry(
      net: 'TW',
      sta: 'NACB',
      loc: '',
      cha: 'HHZ',
      startMs: 1577836800000,
      start: 1577836800,
      end: null,
      format: 'RESP',
      sourceFile: 'RESP.TW.NACB..HHZ',
      stageCount: 3,
      sensitivity: null,
      inputUnits: 'M/S',
      temporary: false,
    );
    expect(epochChannel(row), 'TW.NACB.--.HHZ');
    expect(epochChannel(row.copyWith(loc: '10')), 'TW.NACB.10.HHZ');
    expect(epochDays(row, open: 'present'), '2020-01-01 ~ present');
    expect(
      epochDays(row.copyWith(end: 1609459199), open: 'present'),
      '2020-01-01 ~ 2020-12-31',
    );
  });
}
