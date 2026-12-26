/// Channel keys as the page state holds them: the dotted `NET.STA.LOC.CHA`
/// text, an empty location giving two dots in a row.
///
/// The workspace keeps keys, never the engine's channel object: a key compares,
/// persists and goes on the wire as it is.
library;

/// The four parts of [key], or null when it does not name a channel.
///
/// A `--` location reads as empty. Exactly four parts, with a station and a
/// channel; nothing is trimmed or upper-cased.
({String net, String sta, String loc, String cha})? parseNslcKey(String key) {
  final parts = key.split('.');
  if (parts.length != 4) return null;
  final [net, sta, loc, cha] = parts;
  if (sta.isEmpty || cha.isEmpty) return null;
  return (net: net, sta: sta, loc: loc == '--' ? '' : loc, cha: cha);
}

/// The canonical key of user text: trimmed, a `--` location made empty, or
/// null when it does not parse.
String? canonicalNslcKey(String raw) {
  final nslc = parseNslcKey(raw.trim());
  if (nslc == null) return null;
  return '${nslc.net}.${nslc.sta}.${nslc.loc}.${nslc.cha}';
}

/// `NET.STA` of a channel key.
String stationOfKey(String key) {
  final parts = key.split('.');
  return '${parts.first}.${parts.length > 1 ? parts[1] : ''}';
}
