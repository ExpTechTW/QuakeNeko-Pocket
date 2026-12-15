// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String get connectionOffline => 'Not connected';

  @override
  String engineBridgeVersion(String version) {
    return 'Bridge $version';
  }

  @override
  String get settingsLabel => 'Settings';

  @override
  String get channelListPlaceholder => 'Channels';

  @override
  String get waveformPlaceholder => 'Waveform';

  @override
  String get languageSection => 'Language';

  @override
  String get followSystem => 'Follow system';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTraditionalChinese => 'Traditional Chinese';

  @override
  String get themeSection => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageName => 'English';
}
