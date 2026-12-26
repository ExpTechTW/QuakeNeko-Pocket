import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

/// The desktop's own list of the keys it builds from a value
/// (`src/i18n/parity.test.ts`), with every value.
///
/// Written out rather than read from the import, so that a family the importer
/// fails to find is a failure here and not a gap in both.
final Map<String, List<String>> _families = {
  'wave.status_': _channelStatuses,
  'wave.status_desc_': _channelStatuses,
  'wave.reason_': [
    'anomaly',
    'teleseismic',
    'no_location',
    'no_data',
    'incomplete_data',
    'missing_channels',
    'missing_response',
    'low_sample_rate',
    'vertical_only',
  ],
  'live.health.': ['ok', 'warn', 'danger', 'none'],
  'qc.reason_': ['dead_channel', 'clipped', 'baseline_drift', 'teleseismic'],
  'monitor.state_': ['stopped', 'running', 'no_data', 'error'],
  'source.': [
    'starting',
    'connecting',
    'connected',
    'reconnecting',
    'error',
    'disconnected',
  ],
  'sources.proto_': ['seedlink', 'fdsn', 'winston', 'earthworm'],
  'job.': [
    'loading',
    'model',
    'picking',
    'associating',
    'locating',
    'magnitudes',
    'global_query',
    'global_adding',
    'far_picking',
    'far_repicking',
    'depth_phases',
    'greens',
    'centroid',
  ],
  'review.shell.scope_': ['auto', 'catalog', 'saved'],
  'settings.palette_': [
    'inferno',
    'swarm',
    'viridis',
    'magma',
    'plasma',
    'turbo',
    'grayscale',
  ],
  'settings.theme_': ['system', 'light', 'dark'],
  'lang.': ['zh-TW', 'zh-CN', 'en', 'ja', 'ko'],
  'map.base_': ['standard', 'terrain', 'streets'],
  'cd.mode_': ['live', 'file', 'history'],
  'cd.resp_': ['matched_db', 'matched_metadata', 'out_of_range', 'missing'],
  'backup.section.': [
    'general',
    'time',
    'sources',
    'subscriptions',
    'stations',
    'monitor',
    'locate',
    'display',
    'channel_prefs',
    'map',
    'keybindings',
    'workspace',
    'window',
    'responses',
  ],
  'backup.problem.': [
    'not_gzip_or_json',
    'corrupt_gzip',
    'invalid_json',
    'not_an_archive',
    'unsupported_version',
    'too_large',
    'missing_field',
    'newer_schema',
    'invalid_section',
    'invalid_value',
    'duplicate_key',
    'unknown_section',
    'dropped_reference',
    'applies_on_restart',
  ],
  'backup.summary.': [
    for (final kind in [
      'sources',
      'stations',
      'channel_prefs',
      'keybindings',
      'workspace',
      'window',
      'responses',
    ]) ...['${kind}_one', '${kind}_other'],
  ],
  'velocity.model.': [
    'iasp91',
    'ak135',
    'ak135_depth_phases',
    'taiwan_1d',
    'taiwan_h14_1d',
    'tw_ps_h14',
    'jma2001',
    'jma2020a',
    'jma2020b',
    'jma2020c',
    'neic_wus',
    'neic_cus',
    'neic_ogs',
    'scsn_hk',
    'neic_cia',
    'ncs_india',
    'ncs_delhi',
    'ncs_chamoli',
    'swarm_default',
  ],
  'backup.mode_': ['overwrite', 'merge', 'skip'],
  // Built in the engine (`event.mag_warning.{}`), so the desktop's list does
  // not have it.
  'event.mag_warning.': [
    'short_window',
    'moment_mismatch',
    'below_lower_bound',
    'near_rupture',
    'scatter',
    'few_stations',
  ],
};

const List<String> _channelStatuses = [
  'anomaly',
  'teleseismic',
  'no_location',
  'no_data',
  'incomplete_data',
  'missing_channels',
  'missing_response',
  'low_sample_rate',
  'vertical_only',
  'ready',
];

void main() {
  final source = jsonDecode(
    File('tool/gen/l10n/desktop/source.json').readAsStringSync(),
  ) as Map<String, Object?>;

  test('the import found the families listed here, and no other', () {
    expect(
      (source['prefixes']! as List<Object?>).toSet(),
      _families.keys.toSet(),
    );
  });

  for (final language in AppLanguage.values) {
    test('every run-time key has a text in ${language.tag}', () async {
      final l10n = await AppLocalizations.delegate.load(language.locale);
      final keys = [
        for (final MapEntry(key: prefix, value: values) in _families.entries)
          for (final value in values) '$prefix$value',
        ...(source['messages']! as List<Object?>).cast<String>(),
      ];
      final missing = [
        for (final key in keys)
          if ((desktopText(l10n, key) ?? '').isEmpty) key,
      ];
      expect(missing, isEmpty);
    });
  }

  test('arguments use the desktop names, and a missing one is empty', () async {
    final l10n = await AppLocalizations.delegate.load(AppLanguage.en.locale);
    expect(
      desktopText(l10n, 'source.error', {'detail': 'socket lost'}),
      'Error: socket lost',
    );
    expect(desktopText(l10n, 'source.error'), 'Error: ');
    expect(
      desktopText(l10n, 'event.unknown_model', {'name': 'x'}),
      l10n.eventUnknownModel(name: 'x'),
    );
  });

  test('a key that is not looked up at run time is null', () async {
    final l10n = await AppLocalizations.delegate.load(AppLanguage.en.locale);
    expect(desktopText(l10n, 'action.close'), isNull);
    expect(desktopText(l10n, 'velocity.model.not_shipped'), isNull);
    expect(desktopText(l10n, 'P'), isNull);
  });
}
