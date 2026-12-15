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
  String get connectionOffline => '未連線';

  @override
  String engineBridgeVersion(String version) {
    return '橋接 $version';
  }

  @override
  String get settingsLabel => '設定';

  @override
  String get channelListPlaceholder => '頻道列表';

  @override
  String get waveformPlaceholder => '波形';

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
  String get connectionOffline => '未連線';

  @override
  String engineBridgeVersion(String version) {
    return '橋接 $version';
  }

  @override
  String get settingsLabel => '設定';

  @override
  String get channelListPlaceholder => '頻道列表';

  @override
  String get waveformPlaceholder => '波形';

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
