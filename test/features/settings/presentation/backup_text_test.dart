import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/features/settings/presentation/backup_text.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// One summary of every kind, as the engine sends them.
const List<Map<String, Object?>> _every = [
  {'kind': 'general', 'locale': 'zh-TW', 'timezone': 'taipei', 'theme': 'dark'},
  {'kind': 'ntp_server', 'host': 'time.example.org'},
  {'kind': 'ntp_built_in'},
  {
    'kind': 'sources',
    'count': 2,
    'names': ['EarthScope', 'Private'],
  },
  {'kind': 'subscriptions', 'pinned': 1, 'unpinned': 2},
  {'kind': 'stations', 'history_stations': 3, 'picker': 'map'},
  {'kind': 'monitor', 'step_s': 30, 'window_s': 300, 'notify_magnitude': 3.5},
  {'kind': 'locate', 'model': 'taiwan_h14_1d', 'station_terms': true},
  {
    'kind': 'display',
    'density': 'compact',
    'pick_display': 'all',
    'palette': 'inferno',
    'spectro_window_s': 5,
  },
  {'kind': 'channel_prefs', 'channels': 4},
  {'kind': 'map', 'base': 'terrain'},
  {'kind': 'keybindings', 'overrides': 1},
  {'kind': 'workspace', 'rows': 8},
  {'kind': 'window', 'windows': 2},
  {
    'kind': 'responses',
    'epochs': 3,
    'imported': 2,
    'downloaded': 1,
    'stations': 2,
  },
  {'kind': 'newer_schema', 'schema': 99},
  {'kind': 'empty'},
];

final _englishWords = RegExp(r'\b[A-Za-z]{2,} [a-z]{2,}\b');

void main() {
  Future<String Function(Map<String, Object?>)> inLanguage(
    AppLanguage language,
  ) async {
    final l10n = await AppLocalizations.delegate.load(language.locale);
    return (json) => backupSummaryText(l10n, BackupSummary.fromJson(json));
  }

  test(
    'words every kind in English, with the noun following its count',
    () async {
      final text = await inLanguage(AppLanguage.en);
      expect(_every.map(text), [
        '繁體中文, UTC+8 (Taipei), Dark theme',
        'NTP server time.example.org',
        'Built-in NTP server',
        '2 sources: EarthScope, Private',
        'Channels: 1 pinned, 2 unpinned',
        '3 history stations, Map picker',
        'Every 30 s over 300 s, alert at M3.5',
        'taiwan_h14_1d, station terms on',
        'Compact density, picks: All, Inferno palette, 5 s spectrogram window',
        '4 channels',
        'Terrain base map',
        '1 shortcut changed',
        '8 channel rows',
        '2 windows',
        '3 response epochs (2 imported, 1 downloaded), stations: 2',
        'Saved by a newer QuakeNeko (schema 99)',
        '—',
      ]);
      expect(
        text({
          'kind': 'sources',
          'count': 1,
          'names': ['Local'],
        }),
        '1 source: Local',
      );
      expect(text({'kind': 'channel_prefs', 'channels': 1}), '1 channel');
      expect(text({'kind': 'window', 'windows': 0}), '0 windows');
    },
  );

  test(
    'words every kind in Taiwan Chinese, with the values\' own labels',
    () async {
      final text = await inLanguage(AppLanguage.zhTW);
      expect(_every.map(text), [
        '繁體中文、UTC+8（台北）、深色主題',
        'NTP 伺服器 time.example.org',
        '內建 NTP 伺服器',
        '2 個資料來源：EarthScope、Private',
        '手動訂閱 1 個頻道、取消訂閱 2 個頻道',
        '歷史資料 3 站，選站模式：地圖',
        '每 30 s 分析最近 300 s，規模 3.5 以上通知',
        'taiwan_h14_1d、使用測站校正',
        '密度：緊湊、挑選顯示：全部、配色：Inferno（熔岩）、頻譜圖窗長 5 s',
        '4 個頻道',
        '底圖：地形',
        '已變更 1 個快捷鍵',
        '8 列頻道',
        '2 個視窗',
        '3 個響應時段（匯入 2、下載 1），共 2 個測站',
        '由較新版本的 QuakeNeko 儲存（結構版本 99）',
        '—',
      ]);
    },
  );

  test('leaves no key and no English sentence in any other language', () async {
    for (final language in AppLanguage.values) {
      final text = await inLanguage(language);
      for (final summary in _every) {
        final words = text(summary);
        final what = '${language.tag} ${summary['kind']}';
        expect(words, isNot(contains('{')), reason: what);
        if (language != AppLanguage.en) {
          expect(words, isNot(matches(_englishWords)), reason: what);
        }
      }
    }
  });

  test('every section and every problem has a name', () async {
    final l10n = await AppLocalizations.delegate.load(AppLanguage.en.locale);
    for (final code in BackupProblemCode.values) {
      if (code == BackupProblemCode.unknown) continue;
      expect(backupProblemText(l10n, code), isNot(code.wire));
    }
    expect(backupSectionText(l10n, 'channel_prefs'), 'Per-channel display');
    // One this build does not know keeps the file's name for it.
    expect(backupSectionText(l10n, 'future'), 'future');
  });
}
