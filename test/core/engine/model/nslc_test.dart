import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

const _nacb = Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ');
const _tato = Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BH1');

void main() {
  test('a key has two dots for an empty location', () {
    expect(_nacb.key, 'TW.NACB..BHZ');
    expect(_tato.key, 'IU.TATO.00.BH1');
  });

  test('keys and NSLCs round-trip', () {
    for (final nslc in [_nacb, _tato]) {
      expect(Nslc.tryParse(nslc.key), nslc);
      expect(Nslc.fromJson(nslc.toJson()), nslc);
      expect(Nslc.fromJson(nslc.key), nslc);
    }
    for (final key in ['TW.NACB..BHZ', 'IU.TATO.00.BH1', '.STA..CHA']) {
      expect(Nslc.tryParse(key)?.key, key);
    }
  });

  test('a -- location reads as empty', () {
    expect(Nslc.tryParse('TW.NACB.--.BHZ'), _nacb);
    expect(normalizeNslcKey('TW.NACB.--.BHZ'), 'TW.NACB..BHZ');
    expect(normLoc('--'), '');
    expect(normLoc(' -- '), '');
    expect(_nacb.copyWith(loc: '--').liveKey, 'TW.NACB..BHZ');
  });

  test('text that is not four parts with a station and a channel fails', () {
    for (final text in [
      '',
      'TW.NACB.BHZ',
      'TW.NACB..BHZ.X',
      'TW..00.BHZ',
      'TW.NACB.00.',
    ]) {
      expect(Nslc.tryParse(text), isNull, reason: text);
      expect(normalizeNslcKey(text), isNull, reason: text);
      expect(storedNslcKey(text), isNull, reason: text);
    }
  });

  test('parses as written: no trimming, no upper-casing, ?? kept', () {
    expect(
      Nslc.tryParse(' tw.nacb..bhz'),
      const Nslc(net: ' tw', sta: 'nacb', loc: '', cha: 'bhz'),
    );
    expect(Nslc.tryParse('TW.NACB.??.BHZ')?.loc, '??');
  });

  test('user text is normalised by trimming the whole text only', () {
    expect(normalizeNslcKey('  TW.NACB..BHZ  '), 'TW.NACB..BHZ');
    expect(normalizeNslcKey('tw.nacb.00.bhz'), 'tw.nacb.00.bhz');
    expect(normalizeNslcKey('TW. NACB..BHZ'), 'TW. NACB..BHZ');
    expect(normalizeNslcKey('TW.NACB.??.BHZ'), 'TW.NACB.??.BHZ');
    expect(normalizeNslcKey('   '), isNull);
  });

  test('a live key trims and upper-cases every part; ?? is empty', () {
    expect(
      const Nslc(net: ' tw ', sta: 'nacb ', loc: ' 0a ', cha: 'bhz').liveKey,
      'TW.NACB.0A.BHZ',
    );
    expect(_tato.liveKey, 'IU.TATO.00.BH1');
    expect(_nacb.copyWith(loc: ' ?? ', cha: 'bhz').liveKey, 'TW.NACB..BHZ');
    expect(normLoc(' 0a '), '0A');
    expect(normLoc(''), '');
    expect(normLoc('??'), '');
    expect(normLoc('?'), '?');
    expect(normLoc('???'), '???');
  });

  test('the settings store keys an empty location as --', () {
    expect(storedNslcKey(' tw.nacb..bhz '), 'TW.NACB.--.BHZ');
    expect(storedNslcKey('IU.TATO.00.BH1'), 'IU.TATO.00.BH1');
  });

  test('NET.STA of a key, with or without a dot in the text', () {
    for (final key in ['TW.NACB..BHZ', 'IU.TATO.00.BH1', 'TW.NACB']) {
      final want = key.split('.').take(2).join('.');
      expect(stationKey(key), want);
      expect(stationOf(key), want);
    }
    expect(stationKey('TATO'), 'TATO');
    expect(stationOf('TATO'), 'TATO.');
    expect(stationKey(''), '');
    expect(stationOf(''), '.');
  });

  test('a station gives its own code and its channels in order', () {
    final station = Station.fromJson({
      'id': {'net': 'TW', 'sta': 'YHNB'},
      'name': 'Yuanshan',
      'channels': [
        {'loc': '', 'cha': 'BH1'},
        {'loc': '00', 'cha': 'HHZ'},
        {'loc': '', 'cha': 'BH1'},
      ],
    });
    expect(netStaKey('TW', 'NACB'), 'TW.NACB');
    expect(station.code, 'TW.YHNB');
    expect(station.nslcKeys, [
      'TW.YHNB..BH1',
      'TW.YHNB.00.HHZ',
      'TW.YHNB..BH1',
    ]);
    expect(station.copyWith(channels: const []).nslcKeys, isEmpty);
  });
}
