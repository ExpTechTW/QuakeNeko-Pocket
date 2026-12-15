// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String engineVersion(String version) {
    return '引擎 $version';
  }

  @override
  String get settingsLabel => '設定';

  @override
  String get wavePhaseConnecting => '連線中…';

  @override
  String get wavePhaseConnected => '已連線';

  @override
  String get wavePhaseReconnecting => '重新連線…';

  @override
  String get wavePhaseError => '連線錯誤';

  @override
  String get wavePhaseDisconnected => '未連線';

  @override
  String get wavePhaseUnknown => '未知';

  @override
  String waveLinkLatency(String seconds) {
    return '延遲 $seconds s';
  }

  @override
  String get waveClockNotSet => '未校時';

  @override
  String get waveFilterNone => '無濾波';

  @override
  String waveFilterHighpass(int hz) {
    return '高通 $hz Hz';
  }

  @override
  String waveFilterBandpass(int low, int high) {
    return '帶通 $low–$high Hz';
  }

  @override
  String get waveFilterTooltip => '濾波';

  @override
  String waveSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String waveMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String get waveLive => '即時';

  @override
  String get waveGoLive => '回到即時';

  @override
  String get waveLatencyUnknown => '—';

  @override
  String waveStaleBanner(String age) {
    return '資料中斷：顯示的是 $age 前的資料';
  }

  @override
  String get languageSection => '語言';

  @override
  String get followSystem => '跟系統';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get themeSection => '主題';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get languageName => '繁體中文';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String engineVersion(String version) {
    return '引擎 $version';
  }

  @override
  String get settingsLabel => '設定';

  @override
  String get wavePhaseConnecting => '連線中…';

  @override
  String get wavePhaseConnected => '已連線';

  @override
  String get wavePhaseReconnecting => '重新連線…';

  @override
  String get wavePhaseError => '連線錯誤';

  @override
  String get wavePhaseDisconnected => '未連線';

  @override
  String get wavePhaseUnknown => '未知';

  @override
  String waveLinkLatency(String seconds) {
    return '延遲 $seconds s';
  }

  @override
  String get waveClockNotSet => '未校時';

  @override
  String get waveFilterNone => '無濾波';

  @override
  String waveFilterHighpass(int hz) {
    return '高通 $hz Hz';
  }

  @override
  String waveFilterBandpass(int low, int high) {
    return '帶通 $low–$high Hz';
  }

  @override
  String get waveFilterTooltip => '濾波';

  @override
  String waveSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String waveMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String get waveLive => '即時';

  @override
  String get waveGoLive => '回到即時';

  @override
  String get waveLatencyUnknown => '—';

  @override
  String waveStaleBanner(String age) {
    return '資料中斷：顯示的是 $age 前的資料';
  }

  @override
  String get languageSection => '語言';

  @override
  String get followSystem => '跟系統';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get themeSection => '主題';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get languageName => '繁體中文';
}
