// coverage:ignore-file
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// Application name in the status bar and the task switcher
  ///
  /// In en, this message translates to:
  /// **'QuakeNeko Pocket'**
  String get appName;

  /// qn-engine version shown in the home status bar
  ///
  /// In en, this message translates to:
  /// **'Engine {version}'**
  String engineVersion(String version);

  /// Settings button tooltip and the settings page title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsLabel;

  /// Connection phase while the socket is opening, also the empty-plot message
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get wavePhaseConnecting;

  /// Connection phase when samples can arrive
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get wavePhaseConnected;

  /// Connection phase while the link is trying again
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get wavePhaseReconnecting;

  /// Connection phase and the empty-plot title when the engine reported an error
  ///
  /// In en, this message translates to:
  /// **'Connection error'**
  String get wavePhaseError;

  /// Connection phase when no source is connected
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get wavePhaseDisconnected;

  /// Connection phase when the status is not one of the named phases
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get wavePhaseUnknown;

  /// Median link delay shown next to a connected status
  ///
  /// In en, this message translates to:
  /// **'Latency {seconds} s'**
  String waveLinkLatency(String seconds);

  /// Shown when the engine reports that NTP is not synced
  ///
  /// In en, this message translates to:
  /// **'Clock not set'**
  String get waveClockNotSet;

  /// Filter menu item for raw samples
  ///
  /// In en, this message translates to:
  /// **'No filter'**
  String get waveFilterNone;

  /// Filter menu item for a high-pass corner
  ///
  /// In en, this message translates to:
  /// **'High-pass {hz} Hz'**
  String waveFilterHighpass(int hz);

  /// Filter menu item for a band-pass range
  ///
  /// In en, this message translates to:
  /// **'Band-pass {low}–{high} Hz'**
  String waveFilterBandpass(int low, int high);

  /// Tooltip for the filter menu button
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get waveFilterTooltip;

  /// A duration in seconds, used for span, channel delay, and stale age
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String waveSeconds(String seconds);

  /// A duration in minutes, used when a span or a stale age is at least a minute
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String waveMinutes(String minutes);

  /// Badge shown while the plot is following now with fresh data
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get waveLive;

  /// Button that returns a panned plot to now
  ///
  /// In en, this message translates to:
  /// **'Back to live'**
  String get waveGoLive;

  /// Channel delay when the engine has no number for that stream
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get waveLatencyUnknown;

  /// Banner when a frame is on screen but the feed is no longer live
  ///
  /// In en, this message translates to:
  /// **'Data interrupted: showing data from {age} ago'**
  String waveStaleBanner(String age);

  /// Settings section heading for the UI language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// Option that clears a locale or theme override
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get followSystem;

  /// Language option for English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Language option for Traditional Chinese
  ///
  /// In en, this message translates to:
  /// **'Traditional Chinese'**
  String get languageTraditionalChinese;

  /// Settings section heading for the theme
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSection;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// This locale's own name
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
