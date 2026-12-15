import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

void main() {
  test('live single matches the fixture', () {
    expect(
      _request(
        rows: const [Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ')],
        window: const LiveWindow(60),
        filter: const NoFilter(),
      ).toJson(),
      _fixture('live_single.json'),
    );
  });

  test('live multi bandpass matches the fixture', () {
    final request = _request(
      rows: const [
        Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ'),
        Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ'),
      ],
      window: const LiveWindow(60),
      filter: const BandpassFilter(1, 10),
    );
    expect(request.toJson(), _fixture('live_multi_bandpass.json'));
    expect(request.rows, isNot(same(request.rows.toList())));
    expect(() => request.rows.add(request.rows.first), throwsUnsupportedError);
  });

  test('fixed highpass matches the fixture', () {
    expect(
      _request(
        rows: const [Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ')],
        window: const FixedWindow(1765000000, 1765000060),
        filter: const HighpassFilter(1, zeroPhase: true),
      ).toJson(),
      _fixture('fixed_highpass_zero_phase.json'),
    );
  });

  test('equality includes the rows and the window', () {
    final left = _request(
      rows: const [Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ')],
      window: const LiveWindow(60),
      filter: const NoFilter(),
    );
    final right = _request(
      rows: const [Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ')],
      window: const LiveWindow(60),
      filter: const NoFilter(),
    );
    expect(left, right);
    expect(left.hashCode, right.hashCode);
    expect(
      left ==
          _request(
            rows: const [Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ')],
            window: const LiveWindow(60),
            filter: const NoFilter(),
          ),
      isFalse,
    );
  });
}

ViewportRequest _request({
  required List<Nslc> rows,
  required TimeWindow window,
  required WaveFilter filter,
}) {
  return ViewportRequest(
    id: 'main',
    rows: rows,
    window: window,
    pxWidth: 900,
    axisPxWidth: 450,
    utcOffsetSecs: 28800,
    filter: filter,
  );
}

Object? _fixture(String name) {
  return jsonDecode(File('test/fixtures/viewport/$name').readAsStringSync());
}
