/// Text that may hold a password, made fit to be shown.
///
/// A source's address can carry `user:password@`, and the engine repeats an
/// address in its status, its errors and its log. A webhook URL is a secret as
/// a whole.
library;

/// What stands in the place of a secret.
const String secretMark = '****';

// Whatever the host: a mistyped one is still the user's token.
final RegExp _webhook = RegExp(
  r'''(\bwebhooks/[^/\s"'<>]+/)[^\s/?#"'<>)\],:]+''',
  caseSensitive: false,
);

// Up to the last `@` of the word: a password typed raw may hold `@` or `/`
// itself, and masking too much is the harmless mistake.
final RegExp _userInfo = RegExp(
  r'''(\b[a-z][a-z0-9+.\-]*://)[^\s"'<>]*@''',
  caseSensitive: false,
);

// SeedLink addresses are often written without a scheme.
final RegExp _bareUserInfo = RegExp(
  r'''(^|[\s"'(=,])[^\s/@:"'(=,]+:(?!//)[^\s@"']*@(?=[\w\[])''',
  multiLine: true,
);

/// [text] without the user names, passwords and webhook tokens in it.
///
/// For everything on a page, in a log line, on the clipboard and in a share.
/// Only the field that edits an address holds it as it is.
String maskSecrets(String text) => text
    .replaceAllMapped(_webhook, (match) => '${match[1]}$secretMark')
    .replaceAllMapped(_userInfo, (match) => '${match[1]}$secretMark@')
    .replaceAllMapped(_bareUserInfo, (match) => '${match[1]}$secretMark@');

/// Whether [text] holds anything [maskSecrets] would hide.
bool hasSecret(String text) => maskSecrets(text) != text;
