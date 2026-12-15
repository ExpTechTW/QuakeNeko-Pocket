import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';

void main() {
  test('dotted code with an empty location', () {
    final nslc = Nslc.parse('TW.KMNB..BHZ')!;
    expect(nslc, const Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ'));
    expect(nslc.code, 'TW.KMNB..BHZ');
    expect(nslc.stationLabel, 'KMNB');
    expect(nslc.channelLabel, 'BHZ');
    expect(nslc.toJson(), {
      'net': 'TW',
      'sta': 'KMNB',
      'loc': '',
      'cha': 'BHZ',
    });
    expect(nslc.hashCode, nslc.hashCode);
  });

  test('location dashes, case, and surrounding space', () {
    expect(
      Nslc.parse('  TW.NACB.--.HHZ  '),
      const Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'HHZ'),
    );
    expect(
      Nslc.parse('iu.tato.00.bhz'),
      const Nslc(net: 'iu', sta: 'tato', loc: '00', cha: 'bhz'),
    );
  });

  test('underscore and swarm spacing', () {
    const anmo = Nslc(net: 'IU', sta: 'ANMO', loc: '00', cha: 'BHZ');
    expect(Nslc.parse('IU_ANMO_00_BHZ'), anmo);
    expect(Nslc.parse('ANMO BHZ IU 00'), anmo);
    expect(
      Nslc.parse('ANMO   BHZ   IU'),
      const Nslc(net: 'IU', sta: 'ANMO', loc: '', cha: 'BHZ'),
    );
  });

  test('a bad code is null', () {
    for (final raw in const [
      '',
      '   ',
      'IU.ANMO',
      'IU..00.BHZ',
      'not-a-code',
      'TW.KMNB..BHZ.extra',
      'TW.KMNB.',
    ]) {
      expect(Nslc.parse(raw), isNull, reason: raw);
    }
  });

  test('equal codes share a hash', () {
    final parsed = Nslc.parse('IU.TATO.00.BHZ')!;
    const built = Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ');
    expect(parsed, built);
    expect(parsed.hashCode, built.hashCode);
    expect(
      parsed == const Nslc(net: 'IU', sta: 'TATO', loc: '', cha: 'BHZ'),
      isFalse,
    );
  });
}
