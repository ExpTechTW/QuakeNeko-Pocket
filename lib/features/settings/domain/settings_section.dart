/// The sections of the settings page.
library;

/// One section, in the order of the list.
enum SettingsSection {
  /// Theme, language and where files are kept.
  general,

  /// Where waveforms come from.
  sources(wide: true),

  /// The instrument response library.
  responses(wide: true),

  /// Density, startup span and the spectrogram.
  display,

  /// The auto monitor and its alerts.
  monitor,

  /// Webhooks.
  discord,

  /// Time zone and NTP server.
  time,

  /// The keys of a hardware keyboard.
  shortcuts(wide: true),

  /// Export and import.
  backup(wide: true),

  /// Version, licences and whose data it uses.
  about;

  const SettingsSection({this.wide = false});

  /// Lists and tables take the pane's full width. A form stops at a readable
  /// one instead of stretching its fields across a tablet.
  final bool wide;
}
