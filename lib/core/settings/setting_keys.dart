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

  /// Selected UI language, an `AppLanguage` tag (`en`, `zh-TW`).
  ///
  /// Absent means follow the system.
  static const SettingKey<String> locale = SettingKey<String>._('app.locale');

  /// Selected theme mode, a `ThemeSetting` name (`dark`, `light`, `system`).
  ///
  /// Absent means dark, the default.
  static const SettingKey<String> themeMode = SettingKey<String>._(
    'app.themeMode',
  );

  /// The look of the first frame, as JSON: theme, density, language, time zone
  /// and the page's layout, before the engine's settings are in.
  ///
  /// A copy of what the engine holds, never the settings themselves. Only
  /// `SettingsBootStorage` reads and writes it.
  static const SettingKey<String> bootCache = SettingKey<String>._(
    'app.bootCache',
  );
}
