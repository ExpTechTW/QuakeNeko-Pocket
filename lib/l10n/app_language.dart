/// The languages the app has, and which one a device's preferences mean.
library;

import 'dart:ui' show Locale;

import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The desktop's five languages, in the desktop's order.
///
/// [tag] is the stored value. It is spelled as the engine's `general.locale`
/// spells it.
enum AppLanguage {
  /// Traditional Chinese (Taiwan).
  zhTW('zh-TW', Locale('zh', 'TW')),

  /// Simplified Chinese. The strings are the base `zh` file; the region is
  /// what a date or number formatter reads.
  zhCN('zh-CN', Locale('zh', 'CN')),

  /// English.
  en('en', Locale('en')),

  /// Japanese.
  ja('ja', Locale('ja')),

  /// Korean.
  ko('ko', Locale('ko'));

  const AppLanguage(this.tag, this.locale);

  /// BCP 47 tag, as stored.
  final String tag;

  /// What `MaterialApp` is given. Material's own strings follow it: `zh_TW` is
  /// Traditional there, and any other `zh` is Simplified.
  final Locale locale;

  /// The language's own name, the same in every language.
  String label(AppLocalizations l10n) => switch (this) {
    zhTW => l10n.langZhTW,
    zhCN => l10n.langZhCN,
    en => l10n.langEn,
    ja => l10n.langJa,
    ko => l10n.langKo,
  };

  /// The language stored as [tag], or null when there is none.
  static AppLanguage? fromTag(String? tag) {
    for (final language in values) {
      if (language.tag == tag) return language;
    }
    return null;
  }

  /// Every locale `MaterialApp.supportedLocales` gets.
  ///
  /// Not `AppLocalizations.supportedLocales`, which has a bare `zh` for the
  /// base file.
  static List<Locale> get locales => [
    for (final language in values) language.locale,
  ];

  /// The locale for the device's [preferred] ones, most wanted first.
  ///
  /// Flutter's own resolution compares language and region only, so a Hong Kong
  /// phone (`zh_Hant_HK`) would get whichever Chinese is listed first. Here the
  /// script decides, then the region, and a bare `zh` is Simplified — the CLDR
  /// default, and what Material does. English when nothing matches.
  static Locale resolve(List<Locale>? preferred, [Iterable<Locale>? _]) {
    for (final locale in preferred ?? const <Locale>[]) {
      final language = switch (locale.languageCode) {
        'zh' => _isTraditional(locale) ? zhTW : zhCN,
        final code => fromTag(code),
      };
      if (language != null) return language.locale;
    }
    return en.locale;
  }

  static bool _isTraditional(Locale locale) => switch (locale.scriptCode) {
    'Hant' => true,
    'Hans' => false,
    _ => const {'TW', 'HK', 'MO'}.contains(locale.countryCode),
  };
}
