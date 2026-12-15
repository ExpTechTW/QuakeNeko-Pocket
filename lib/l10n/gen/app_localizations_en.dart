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
  String engineVersion(String version) {
    return 'Engine $version';
  }

  @override
  String get settingsLabel => 'Settings';

  @override
  String get wavePhaseConnecting => 'Connecting…';

  @override
  String get wavePhaseConnected => 'Connected';

  @override
  String get wavePhaseReconnecting => 'Reconnecting…';

  @override
  String get wavePhaseError => 'Connection error';

  @override
  String get wavePhaseDisconnected => 'Disconnected';

  @override
  String get wavePhaseUnknown => 'Unknown';

  @override
  String waveLinkLatency(String seconds) {
    return 'Latency $seconds s';
  }

  @override
  String get waveClockNotSet => 'Clock not set';

  @override
  String get waveFilterNone => 'No filter';

  @override
  String waveFilterHighpass(int hz) {
    return 'High-pass $hz Hz';
  }

  @override
  String waveFilterBandpass(int low, int high) {
    return 'Band-pass $low–$high Hz';
  }

  @override
  String get waveFilterTooltip => 'Filter';

  @override
  String waveSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String waveMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String get waveLive => 'Live';

  @override
  String get waveGoLive => 'Back to live';

  @override
  String get waveLatencyUnknown => '—';

  @override
  String waveStaleBanner(String age) {
    return 'Data interrupted: showing data from $age ago';
  }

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
