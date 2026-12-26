import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// A version-1 `QNFR` frame of [meta] and [samples], 4-byte aligned.
Uint8List encodeQnfr(Map<String, Object?> meta, List<double> samples) {
  final json = utf8.encode(jsonEncode(meta));
  final start = 12 + json.length + (4 - json.length % 4) % 4;
  final out = Uint8List(start + samples.length * 4)
    ..setAll(0, ascii.encode('QNFR'))
    ..setAll(12, json);
  final data = ByteData.sublistView(out)
    ..setUint16(4, 1, Endian.little)
    ..setUint32(8, json.length, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    data.setFloat32(start + i * 4, samples[i], Endian.little);
  }
  return out;
}

/// A file of `test/fixtures/engine/`; its README says where it came from.
Uint8List engineFixture(String name) =>
    File('test/fixtures/engine/$name').readAsBytesSync();
