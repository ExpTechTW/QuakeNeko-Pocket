/// The single registry of every setting the app persists.
///
/// A key is a typed [SettingKey], not a bare [String]. Its constructor is
/// private, so a key can only be minted in this library. The settings store
/// takes a [SettingKey] and has no `String` overload, so an ad-hoc key cannot
/// reach storage.
///
/// Never change an existing string without a migration: it is the storage
/// address of already-saved user data.
library;

/// A typed handle to one persisted setting.
///
/// `T` is the value type stored under it. The private constructor is the
/// closure: no code outside this library can construct a [SettingKey].
final class SettingKey<T> {
  const SettingKey._(this.name);

  /// The on-disk storage address. Public so the settings store can read it; no
  /// store method accepts a raw [String], so a name cannot be fed back in.
  final String name;
}

/// The typed key registry — the only source of [SettingKey]s.
abstract final class SettingKeys {
  const SettingKeys._();

  /// `chosen` once the user picked a language; absent while the app follows
  /// the system's.
  ///
  /// The language itself is the engine's `general.locale`, which also decides
  /// the language of a share image and of a Discord message. Only following
  /// the system is Pocket's own: the desktop has no such choice.
  static const SettingKey<String> language = SettingKey<String>._(
    'app.language',
  );

  /// The look of the first frame, as JSON: theme, density, language, time zone
  /// and the page's layout, before the engine's settings are in.
  ///
  /// A copy of what the engine holds, never the settings themselves. Only
  /// `SettingsBootStorage` reads and writes it.
  static const SettingKey<String> bootCache = SettingKey<String>._(
    'app.bootCache',
  );

  /// The automatic events whose notification was tapped, the latest first, as
  /// JSON.
  ///
  /// Android hands the intent that started the activity to every activity made
  /// for the task again, also in another process, so only what is stored can
  /// tell an old tap from a new one.
  static const SettingKey<String> tappedNotifications = SettingKey<String>._(
    'events.tappedNotifications',
  );

  /// Whether the desk builds the 3-D travel-time tables of the picked stations
  /// by itself. Off until the user turns it on.
  ///
  /// Pocket's own: the desktop always builds them, for every station it knows.
  static const SettingKey<bool> autoTables3d = SettingKey<bool>._(
    'inspector.autoTables3d',
  );

  /// Whether the monitor goes on while the app is out of sight; absent is no.
  ///
  /// Pocket's own: the desktop's `run_in_background` is about closing its
  /// window, is on in a new store, and comes with a settings archive. None of
  /// that may decide what a phone's battery is used for.
  static const SettingKey<bool> keepMonitoring = SettingKey<bool>._(
    'monitor.keepInBackground',
  );
}
