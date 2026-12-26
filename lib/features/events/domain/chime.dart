/// The two sounds of the monitor, made as the desktop makes them.
library;

import 'dart:math';
import 'dart:typed_data';

import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

const int _sampleRate = 48000;
const int _headerBytes = 44;

/// One struck note: its pitch, when it starts, how long it rings, how loud.
typedef _Note = ({double hz, double start, double length, double volume});

/// The sound of [tone] as a WAV file: 16-bit, one channel.
Uint8List chimeWav(AlertTone tone) {
  final (double seconds, List<_Note> notes) = switch (tone) {
    // A5 then E6, bright.
    AlertTone.alert => (
      0.46,
      const [
        (hz: 880, start: 0, length: 0.22, volume: 0.34),
        (hz: 1318.51, start: 0.14, length: 0.30, volume: 0.36),
      ],
    ),
    // E5 then A5, softer.
    AlertTone.detected => (
      0.34,
      const [
        (hz: 659.25, start: 0, length: 0.16, volume: 0.20),
        (hz: 880, start: 0.10, length: 0.22, volume: 0.22),
      ],
    ),
  };
  final pcm = Float64List((seconds * _sampleRate).round());
  for (final note in notes) {
    final first = (note.start * _sampleRate).round();
    final count = min((note.length * _sampleRate).round(), pcm.length - first);
    for (var k = 0; k < count; k++) {
      pcm[first + k] += _strike(note, k / _sampleRate);
    }
  }
  return _wav(pcm);
}

/// [note] at [t] seconds after it was struck. The second harmonic makes it a
/// bell; the short ends keep it from clicking.
double _strike(_Note note, double t) {
  final attack = min(t / 0.008, 1);
  final decay = exp(-t * 4.8 / note.length);
  final release = ((note.length - t) / 0.02).clamp(0, 1);
  final phase = 2 * pi * note.hz * t;
  final wave = sin(phase) + 0.18 * sin(2 * phase);
  return wave * note.volume * attack * decay * release;
}

Uint8List _wav(Float64List pcm) {
  final dataBytes = pcm.length * 2;
  final out = ByteData(_headerBytes + dataBytes);
  void tag(int at, String text) {
    for (var i = 0; i < text.length; i++) {
      out.setUint8(at + i, text.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  out.setUint32(4, _headerBytes - 8 + dataBytes, Endian.little);
  tag(8, 'WAVEfmt ');
  out
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little)
    ..setUint16(22, 1, Endian.little)
    ..setUint32(24, _sampleRate, Endian.little)
    ..setUint32(28, _sampleRate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  tag(36, 'data');
  out.setUint32(40, dataBytes, Endian.little);
  for (var i = 0; i < pcm.length; i++) {
    final sample = pcm[i].clamp(-0.95, 0.95);
    out.setInt16(
      _headerBytes + i * 2,
      (sample * 0x7fff).round(),
      Endian.little,
    );
  }
  return out.buffer.asUint8List();
}
