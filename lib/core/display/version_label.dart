/// How the engine's version is written for people.
library;

final RegExp _digits = RegExp(r'^\d+$');

/// The short name of [version]: `26.1.0` is `26.1`, `26.1.2` stays, and a
/// pre-release goes by its own name, so `26.1.0-26w50a` is `26w50a`. Build
/// metadata after `+` is left out. Anything else is shown as it is.
String versionLabel(String version) {
  final trimmed = version.trim();
  final core = trimmed.split('+').first;
  final dash = core.indexOf('-');
  final base = dash < 0 ? core : core.substring(0, dash);
  final pre = dash < 0 ? '' : core.substring(dash + 1);
  final parts = base.split('.');
  if (parts.length != 3 || !parts.every(_digits.hasMatch)) return trimmed;
  if (pre.isNotEmpty) return pre;
  return parts[2] == '0' ? '${parts[0]}.${parts[1]}' : base;
}
