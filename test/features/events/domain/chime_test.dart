import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/events/domain/chime.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

void main() {
  List<int> samples(Uint8List wav) {
    final data = ByteData.sublistView(wav, 44);
    return [
      for (var i = 0; i < data.lengthInBytes; i += 2)
        data.getInt16(i, Endian.little),
    ];
  }

  test('a chime is a WAV file of its own length', () {
    final wav = chimeWav(AlertTone.alert);
    final head = ByteData.sublistView(wav);
    expect(String.fromCharCodes(wav.take(4)), 'RIFF');
    expect(head.getUint32(4, Endian.little), wav.length - 8);
    expect(head.getUint32(24, Endian.little), 48000);
    expect(head.getUint32(40, Endian.little), wav.length - 44);
    // 0.46 s and 0.34 s, as on the desktop.
    expect(samples(wav), hasLength(22080));
    expect(samples(chimeWav(AlertTone.detected)), hasLength(16320));
  });

  test('it starts and ends in silence and never clips', () {
    int peak(Iterable<int> samples) =>
        samples.fold(0, (max, s) => s.abs() > max ? s.abs() : max);

    final alert = samples(chimeWav(AlertTone.alert));
    final detected = samples(chimeWav(AlertTone.detected));
    for (final sound in [alert, detected]) {
      expect(sound.first, 0);
      expect(peak(sound.skip(sound.length - 20)), lessThan(40));
      expect(peak(sound), lessThan(0x7fff * 0.95));
    }
    expect(peak(alert), greaterThan(peak(detected)));
  });
}
