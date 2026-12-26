/// The licences of what is compiled into the Rust library: its crates, and the
/// engine's data and fonts.
library;

import 'dart:convert';
import 'dart:io' show zlib;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// Written by `tool/gen/rust_licenses.sh`, which has its format.
///
/// Its name does not end in `.gz`: Android's asset merger unpacks such a file
/// and drops the ending.
const String rustLicensesAsset = 'assets/licenses/rust.json.zlib';

/// Adds them to the licence page, which has those of the Dart packages only.
///
/// Nothing is read until that page opens. A crate is named with its version
/// and `(Rust)`, because some share their name with a Dart package.
void registerRustLicenses() => LicenseRegistry.addLicense(() async* {
  final List<_License> licenses;
  try {
    final asset = await rootBundle.load(rustLicensesAsset);
    licenses = await compute(_read, Uint8List.sublistView(asset));
  } catch (error, stackTrace) {
    // The other licences are still shown.
    Log.handle(error, stackTrace, 'reading $rustLicensesAsset');
    return;
  }
  for (final (:packages, :text) in licenses) {
    yield LicenseEntryWithLineBreaks(packages, text);
  }
});

typedef _License = ({List<String> packages, String text});

List<_License> _read(Uint8List asset) {
  final json = jsonDecode(utf8.decode(zlib.decode(asset))) as Map;
  return [
    for (final entry
        in (json['licenses'] as List).cast<Map<Object?, Object?>>())
      (
        packages: (entry['packages']! as List).cast<String>(),
        text: entry['text']! as String,
      ),
  ];
}
