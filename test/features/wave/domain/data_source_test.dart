import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/data_source.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

void main() {
  test('the eight vertical channels follow the desktop order', () {
    expect(defaultChannels.map((nslc) => nslc.code), [
      'TW.KMNB..BHZ',
      'TW.NACB..BHZ',
      'TW.SSLB..BHZ',
      'TW.TPUB..BHZ',
      'TW.TWGB..BHZ',
      'TW.YHNB..BHZ',
      'TW.YULB..BHZ',
      'IU.TATO.00.BHZ',
    ]);
    expect(defaultLiveSpanS, 300);
    expect(defaultWaveFilter, const NoFilter());
    expect(defaultViewportId, 'main');
  });

  test('the default source matches the fixture', () {
    expect(
      [defaultDataSource.toJson()],
      jsonDecode(
        File('test/fixtures/viewport/default_source.json').readAsStringSync(),
      ),
    );
    expect(defaultDataSource.streams, defaultChannels);
    expect(defaultDataSource.useFdsn, isFalse);
    expect(defaultDataSource.discoverTaiwan, isFalse);
    expect(defaultDataSource, defaultDataSource);
  });
}
