/// A SEED stream code: network, station, location, channel.
///
/// The wire shape is the object `ViewportSpec` deserializes (`net`, `sta`,
/// `loc`, `cha`). [parse] accepts the same spellings as `qn_core::Nslc::parse`.
library;

/// One stream. Location may be empty; `"--"` is only produced by [parse],
/// which rewrites it to `''`.
final class Nslc {
  /// Stores the four codes as given. [parse] is what trims and rewrites `"--"`.
  const Nslc({
    required this.net,
    required this.sta,
    required this.loc,
    required this.cha,
  });

  /// Network code, such as `TW`.
  final String net;

  /// Station code, such as `KMNB`.
  final String sta;

  /// Location code. Empty when the stream has none.
  final String loc;

  /// Channel code, such as `BHZ`.
  final String cha;

  /// `NET.STA.LOC.CHA`. An empty location is two dots in a row.
  String get code => '$net.$sta.$loc.$cha';

  /// Station code, the label a channel row shows for the site.
  String get stationLabel => sta;

  /// Channel code, the label a channel row shows for the component.
  String get channelLabel => cha;

  /// Parses [raw], or returns null when it is not a stream code.
  ///
  /// Accepts `NET.STA.LOC.CHA`, `NET_STA_LOC_CHA`, and the Swarm spacing
  /// `STA CHA NET LOC` (three words omit the location). `"--"` becomes `''`.
  static Nslc? parse(String raw) {
    final text = raw.trim();
    for (final separator in const ['.', '_']) {
      final parts = text.split(separator);
      if (parts.length == 4 && parts[1].isNotEmpty && parts[3].isNotEmpty) {
        return Nslc(
          net: parts[0].trim(),
          sta: parts[1].trim(),
          loc: _location(parts[2]),
          cha: parts[3].trim(),
        );
      }
    }
    final words = [
      for (final word in text.split(RegExp(r'\s+')))
        if (word.isNotEmpty) word,
    ];
    if (words.length == 3) {
      return Nslc(
        net: words[2].trim(),
        sta: words[0].trim(),
        loc: '',
        cha: words[1].trim(),
      );
    }
    if (words.length == 4) {
      return Nslc(
        net: words[2].trim(),
        sta: words[0].trim(),
        loc: _location(words[3]),
        cha: words[1].trim(),
      );
    }
    return null;
  }

  /// Object form of this stream.
  Map<String, Object?> toJson() => {
    'net': net,
    'sta': sta,
    'loc': loc,
    'cha': cha,
  };

  @override
  bool operator ==(Object other) =>
      other is Nslc &&
      other.net == net &&
      other.sta == sta &&
      other.loc == loc &&
      other.cha == cha;

  @override
  int get hashCode => Object.hash(Nslc, net, sta, loc, cha);

  @override
  String toString() => code;
}

String _location(String loc) {
  final trimmed = loc.trim();
  if (trimmed == '--') return '';
  return trimmed;
}
