/// The words of the Backup section.
library;

import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/features/settings/domain/backup_plan.dart';
import 'package:quakeneko_pocket/features/settings/domain/monitor_form.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

/// A section by its name in the file: one this build does not know keeps it.
String backupSectionText(AppLocalizations l10n, String name) =>
    desktopText(l10n, 'backup.section.$name') ?? name;

/// What is wrong, by its code.
String backupProblemText(AppLocalizations l10n, BackupProblemCode code) =>
    desktopText(l10n, 'backup.problem.${code.wire}') ?? code.wire;

/// How a section is imported.
String importModeText(AppLocalizations l10n, ImportMode mode) => switch (mode) {
  ImportMode.merge => l10n.backupModeMerge,
  ImportMode.overwrite => l10n.backupModeOverwrite,
  ImportMode.skip => l10n.backupModeSkip,
};

/// A failed command: what is wrong, then the engine's words.
List<String> backupFailureLines(AppLocalizations l10n, BackupFailure failure) =>
    switch (failure) {
      (expired: true, code: _, detail: _) => [l10n.backupExpired],
      (:final code?, :final detail, expired: _) => [
        backupProblemText(l10n, code),
        detail,
      ],
      (:final detail, code: _, expired: _) => [
        l10n.backupFailed(detail: detail),
      ],
    };

/// What a section holds, in the page's words. Setting values use the names the
/// settings show them with.
String backupSummaryText(AppLocalizations l10n, BackupSummary summary) {
  // Only English has a form for one here.
  String counted(
    String kind,
    int count, [
    Map<String, Object> args = const {},
  ]) {
    final form = count == 1 && l10n.localeName == 'en' ? 'one' : 'other';
    return desktopText(l10n, 'backup.summary.${kind}_$form', {
          'count': count,
          ...args,
        }) ??
        '$count';
  }

  return switch (summary) {
    BackupSummaryGeneral(:final locale, :final timezone, :final theme) =>
      l10n.backupSummaryGeneral(
        locale: desktopText(l10n, 'lang.${locale.wire}') ?? locale.wire,
        timezone: switch (timezone) {
          TimezoneSetting.taipei => l10n.settingsTimezoneTaipei,
          TimezoneSetting.utc => l10n.settingsTimezoneUtc,
        },
        theme: switch (theme) {
          ThemeSetting.system => l10n.settingsThemeSystem,
          ThemeSetting.light => l10n.settingsThemeLight,
          ThemeSetting.dark => l10n.settingsThemeDark,
        },
      ),
    BackupSummaryNtpServer(:final host) => l10n.backupSummaryNtpServer(
      host: host,
    ),
    BackupSummaryNtpBuiltIn() => l10n.backupSummaryNtpBuiltIn,
    // A name is free text, and people paste addresses into it.
    BackupSummarySources(:final count, :final names) => counted(
      'sources',
      count,
      {'names': maskSecrets(names.join(l10n.backupSummarySeparator))},
    ),
    BackupSummarySubscriptions(:final pinned, :final unpinned) =>
      l10n.backupSummarySubscriptions(pinned: '$pinned', unpinned: '$unpinned'),
    BackupSummaryStations(:final historyStations, :final picker) => counted(
      'stations',
      historyStations,
      {
        'picker': switch (picker) {
          PickerMode.map => l10n.historyPickerMap,
          PickerMode.list => l10n.historyPickerList,
        },
      },
    ),
    BackupSummaryMonitor(
      :final stepS,
      :final windowS,
      :final notifyMagnitude,
    ) =>
      l10n.backupSummaryMonitor(
        step: numberText(stepS),
        window: numberText(windowS),
        magnitude: numberText(notifyMagnitude),
      ),
    BackupSummaryLocate(:final model, :final stationTerms) =>
      l10n.backupSummaryLocate(
        model: model,
        terms: stationTerms
            ? l10n.backupSummaryStationTermsOn
            : l10n.backupSummaryStationTermsOff,
      ),
    BackupSummaryDisplay(
      :final density,
      :final pickDisplay,
      :final palette,
      :final spectroWindowS,
    ) =>
      l10n.backupSummaryDisplay(
        density: switch (density) {
          Density.compact => l10n.settingsDensityCompact,
          Density.standard => l10n.settingsDensityStandard,
          Density.spacious => l10n.settingsDensitySpacious,
        },
        picks: switch (pickDisplay) {
          PickDisplay.current => l10n.wavePicksCurrent,
          PickDisplay.all => l10n.wavePicksAll,
        },
        palette:
            desktopText(l10n, 'settings.palette_${palette.wire}') ??
            palette.wire,
        window: numberText(spectroWindowS),
      ),
    BackupSummaryChannelPrefs(:final channels) => counted(
      'channel_prefs',
      channels,
    ),
    BackupSummaryMap(:final base) => l10n.backupSummaryMap(
      base_: desktopText(l10n, 'map.base_${base.wire}') ?? base.wire,
    ),
    BackupSummaryKeybindings(:final overrides) => counted(
      'keybindings',
      overrides,
    ),
    BackupSummaryWorkspace(:final rows) => counted('workspace', rows),
    BackupSummaryWindow(:final windows) => counted('window', windows),
    BackupSummaryResponses(
      :final epochs,
      :final imported,
      :final downloaded,
      :final stations,
    ) =>
      counted('responses', epochs, {
        'imported': imported,
        'downloaded': downloaded,
        'stations': stations,
      }),
    BackupSummaryNewerSchema(:final schema) => l10n.backupSummaryNewerSchema(
      schema: '$schema',
    ),
    BackupSummaryEmpty() => l10n.backupSummaryEmpty,
  };
}
