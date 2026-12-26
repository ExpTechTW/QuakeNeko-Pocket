/// The sections of the settings page.
library;

/// One section, in the order of the list.
enum SettingsSection {
  /// Theme, language and where files are kept.
  general,

  /// Density, startup span and the spectrogram.
  display,

  /// Time zone and NTP server.
  time,
}
