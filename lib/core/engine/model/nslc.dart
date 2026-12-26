/// Channel codes: the one set of NSLC parse, format and key helpers.
///
/// A key is the dotted `NET.STA.LOC.CHA` text; an empty location gives two
/// dots in a row.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'nslc.freezed.dart';

/// One channel, in the shape `ViewportSpec` deserializes.
@wireModel
abstract class Nslc with _$Nslc {
  /// Codes as the engine sent them; [loc] is empty when the stream has none.
  const factory Nslc({
    required String net,
    required String sta,
    required String loc,
    required String cha,
  }) = _Nslc;

  const Nslc._();

  /// Reads the object form, or a dotted key. A code that is missing is empty.
  factory Nslc.fromJson(Object? json) {
    if (json is String) {
      return Nslc.tryParse(json) ??
          const Nslc(net: '', sta: '', loc: '', cha: '');
    }
    final wire = Wire(json);
    return Nslc(
      net: wire.text('net'),
      sta: wire.text('sta'),
      loc: wire.text('loc'),
      cha: wire.text('cha'),
    );
  }

  /// Inverse of [key]. A `--` location reads as empty. Needs exactly four
  /// parts with a station and a channel; nothing is trimmed or upper-cased.
  static Nslc? tryParse(String key) {
    final parts = key.split('.');
    if (parts.length != 4) return null;
    final [net, sta, loc, cha] = parts;
    if (sta.isEmpty || cha.isEmpty) return null;
    return Nslc(net: net, sta: sta, loc: loc == '--' ? '' : loc, cha: cha);
  }

  /// `NET.STA.LOC.CHA`.
  String get key => '$net.$sta.$loc.$cha';

  /// `NET.STA`.
  String get station => '$net.$sta';

  /// The key live channel sets use: every part trimmed and upper-cased, the
  /// location through [normLoc].
  String get liveKey =>
      '${net.trim().toUpperCase()}.${sta.trim().toUpperCase()}'
      '.${normLoc(loc)}.${cha.trim().toUpperCase()}';

  /// The object form.
  JsonMap toJson() => {'net': net, 'sta': sta, 'loc': loc, 'cha': cha};
}

/// The canonical key of user text: trimmed, a `--` location made empty, or
/// null when it does not parse.
String? normalizeNslcKey(String raw) => Nslc.tryParse(raw.trim())?.key;

/// A location for comparing live channels: trimmed, upper-cased, `--` and `??`
/// read as empty.
String normLoc(String raw) {
  final trimmed = raw.trim();
  return trimmed == '--' || trimmed == '??' ? '' : trimmed.toUpperCase();
}

/// An NSLC as the settings store keys it: upper-case, an empty location as
/// `--`. Null when [raw] does not parse.
String? storedNslcKey(String raw) {
  final nslc = Nslc.tryParse(raw.trim());
  if (nslc == null) return null;
  final loc = normLoc(nslc.loc);
  return [
    nslc.net,
    nslc.sta,
    if (loc.isEmpty) '--' else loc,
    nslc.cha,
  ].map((part) => part.trim().toUpperCase()).join('.');
}

/// `NET.STA` of a dotted NSLC, or the whole text when it has no dot.
String stationKey(String nslc) {
  final first = nslc.indexOf('.');
  if (first < 0) return nslc;
  final second = nslc.indexOf('.', first + 1);
  return second < 0 ? nslc : nslc.substring(0, second);
}

/// `NET.STA` of an NSLC key. Unlike [stationKey] it always has the dot: text
/// without one gives `TEXT.`.
String stationOf(String key) => key.contains('.') ? stationKey(key) : '$key.';

/// `NET.STA` of anything with a network and a station code.
String netStaKey(String net, String sta) => '$net.$sta';

final RegExp _stationCode = RegExp(
  r'^[A-Za-z0-9_-]{1,16}\.[A-Za-z0-9_-]{1,16}$',
);

/// Whether [text] is a `NET.STA` that a query can name.
bool isStationCode(String text) => _stationCode.hasMatch(text);
