import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/domain/desk_chips.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// `deskChips.test.ts` of the desktop.
void main() {
  final tw = lookupAppLocalizations(AppLanguage.zhTW.locale);
  final en = lookupAppLocalizations(AppLanguage.en.locale);

  // 2026-12-16 03:42:50 in Taipei.
  final t0 =
      DateTime.utc(2026, 12, 15, 19, 42, 50).millisecondsSinceEpoch / 1e3;
  final t1 = t0 + 180;
  const few = MessageView(
    key: 'event.mag_warning.few_stations',
    args: {'n': '2'},
  );

  EventView event({
    Map<String, Object?>? row,
    List<Map<String, Object?>> magnitudes = const [],
  }) => EventView.fromJson({
    'current_id': 'e1',
    'magnitudes': magnitudes,
    'events': [
      if (row != null) {'id': 'e1', 'number': 1, 'magnitude': row},
    ],
  });

  test('reads the number of the desk from its label', () {
    expect(windowNumber('manual-1'), 1);
    expect(windowNumber('manual-12'), 12);
    for (final label in ['main', 'helicorder-2', 'manual-0', null]) {
      expect(windowNumber(label), isNull, reason: '$label');
    }
  });

  group('the magnitude', () {
    const ml = {
      'mag_type': 'ML',
      'value': 3.42,
      'n_used': 7,
      'preferred': true,
    };
    const mw = {
      'mag_type': 'Mw',
      'value': 3.6,
      'n_used': 4,
      'preferred': false,
    };

    test("is the current event's row's, else the marked headline", () {
      const own = HeadlineMagnitude(value: 3.42, type: 'ML');
      expect(
        currentMagnitude(
          event(row: const {'value': 3.42, 'type': 'ML'}, magnitudes: [mw]),
        ),
        own,
      );
      expect(currentMagnitude(event(magnitudes: [mw, ml])), own);
      expect(currentMagnitude(event(row: null)), isNull);
      expect(currentMagnitude(null), isNull);
    });

    test('carries a lower bound and the warnings from either', () {
      const bound = HeadlineMagnitude(
        value: 6.58,
        type: 'Mw',
        lowerBound: true,
        warnings: [few],
      );
      const more = {
        'lower_bound': true,
        'warnings': [
          {
            'key': 'event.mag_warning.few_stations',
            'args': {'n': '2'},
          },
        ],
      };
      expect(
        currentMagnitude(event(row: {'value': 6.58, 'type': 'Mw', ...more})),
        bound,
      );
      expect(
        currentMagnitude(
          event(
            magnitudes: [
              {'mag_type': 'Mw', 'value': 6.58, 'n_used': 2, ...more},
            ],
          ),
        ),
        bound,
      );
    });
  });

  group('the role chip', () {
    RoleChipView chip({
      AppLocalizations? l10n,
      int? number = 1,
      HeadlineMagnitude? magnitude,
      ({double? value, String? type})? reference,
      bool dirty = false,
    }) => RoleChipView.of(
      l10n ?? tw,
      number: number,
      magnitude: magnitude,
      reference: reference,
      dirty: dirty,
    );
    const ml = HeadlineMagnitude(value: 3.42, type: 'ML');

    test('writes the number, the magnitude and the unsaved state', () {
      final view = chip(magnitude: ml, dirty: true);
      expect(view.text, '審閱 #1 ML 3.4 ● 未儲存');
      expect(
        (view.role, view.magnitude, view.unsaved),
        ('審閱 #1', 'ML 3.4', '未儲存'),
      );
    });

    test('shows only what exists', () {
      expect(chip(number: 2).text, '審閱 #2');
      expect(
        chip(l10n: en, number: null, dirty: true).text,
        'Review ● Unsaved',
      );
      expect(
        chip(
          magnitude: const HeadlineMagnitude(value: double.nan, type: 'ML'),
        ).magnitude,
        isNull,
      );
    });

    test("shows the catalogue's magnitude while the desk has none", () {
      final view = chip(reference: (value: 5.62, type: 'mww'));
      expect(view.text, '審閱 #1 mww 5.6');
      expect(view.fromReference, isTrue);
      expect(
        chip(l10n: en, reference: (value: 4.1, type: null)).text,
        'Review #1 M 4.1',
      );
      final none = chip(l10n: en, reference: (value: null, type: 'ML'));
      expect((none.text, none.fromReference), ('Review #1', false));
    });

    test("prefers the desk's own", () {
      final view = chip(
        magnitude: ml,
        reference: (value: 5.62, type: 'mww'),
        dirty: true,
      );
      expect(view.text, '審閱 #1 ML 3.4 ● 未儲存');
      expect(view.fromReference, isFalse);
    });

    test("marks a lower bound and a doubt, never the catalogue's", () {
      final view = chip(
        magnitude: const HeadlineMagnitude(
          value: 6.58,
          type: 'Mw',
          lowerBound: true,
          warnings: [few],
        ),
      );
      expect(view.text, '審閱 #1 Mw ≥6.6');
      expect(view.lowerBound, isTrue);
      expect(view.warnings, [few]);
      final reference = chip(l10n: en, reference: (value: 7.1, type: 'mww'));
      expect(reference.magnitude, 'mww 7.1');
      expect(reference.lowerBound, isFalse);
      expect(reference.warnings, isEmpty);
    });
  });

  group('the data chip', () {
    DeskEventScope scope({
      ReviewKind kind = ReviewKind.auto,
      String id = 'qn-a',
      int stations = 8,
    }) =>
        DeskEventScope(kind: kind, id: id, t0: t0, t1: t1, stations: stations);

    HistoryView history(
      String state, {
      double shift = 0,
      Map<String, Object?> more = const {},
    }) => HistoryView.fromJson({
      'state': state,
      't0': t0 + shift,
      't1': t1 + shift,
      'channels': <Object?>[],
      ...more,
    });

    final channels = [
      for (final sta in ['NACB', 'SSLB'])
        for (final cha in ['BHZ', 'BHN', 'BHE'])
          {'net': 'TW', 'sta': sta, 'loc': '', 'cha': cha},
    ];

    MseedLoadedView files() => MseedLoadedView.fromJson({
      'files': ['a.mseed', 'b.mseed'],
      'channels': channels,
      't0': t0,
      't1': t1,
    });

    ScopeChipView chip({
      DeskScope? scope,
      HistoryView? history,
      MseedLoadedView? mseed,
      AppLocalizations? l10n,
    }) => ScopeChipView.of(
      l10n ?? tw,
      scope: scope,
      history: history,
      mseed: mseed,
      offsetSeconds: 8 * 3600,
    );

    test('names an automatic event, its stations and its window', () {
      final view = chip(scope: scope());
      expect(view.text, '自動事件 qn-a · 8 站 · 03:42:50–03:45:50');
      // Asked for and not reported yet: no progress.
      expect(view.state, ScopeState.requested);
      expect((view.status, view.fraction), (null, null));
    });

    test('shows the real progress of the fetch', () {
      final counted = chip(
        scope: scope(),
        history: history(
          'loading',
          more: {
            'progress': {'stage': 'waveforms', 'done': 3, 'total': 8},
          },
        ),
      );
      expect(counted.state, ScopeState.loading);
      expect(counted.status, '撈取中 3 / 8 · 38%');
      expect(counted.fraction, 3 / 8);
      expect(
        counted.text,
        '自動事件 qn-a · 8 站 · 03:42:50–03:45:50 · 撈取中 3 / 8 · 38%',
      );
      final unknown = chip(scope: scope(), history: history('loading'));
      expect((unknown.status, unknown.fraction), ('撈取中…', null));
    });

    test('counts the stations that loaded, and says a failure', () {
      final ready = chip(
        scope: scope(),
        history: history('ready', more: {'channels': channels}),
      );
      expect(ready.text, '自動事件 qn-a · 2 站 · 03:42:50–03:45:50');
      expect(ready.state, ScopeState.ready);
      final failed = chip(scope: scope(), history: history('error'));
      expect(failed.text, '自動事件 qn-a · 8 站 · 03:42:50–03:45:50 · 撈取失敗');
      expect(failed.state, ScopeState.error);
    });

    test('names the other kinds the same way', () {
      expect(
        chip(
          scope: scope(kind: ReviewKind.catalog, id: 'us7000abcd'),
        ).text,
        '目錄地震 us7000abcd · 8 站 · 03:42:50–03:45:50',
      );
      expect(
        chip(
          scope: scope(kind: ReviewKind.saved, id: 'early.json', stations: 1),
        ).text,
        '已存事件 early.json · 1 站 · 03:42:50–03:45:50',
      );
      expect(
        chip(
          l10n: en,
          scope: DeskQueryScope(t0: t0, t1: t1, stations: 3),
        ).text,
        'History query · 3 stations · 03:42:50–03:45:50',
      );
    });

    test('shows a fetch over another window as a query', () {
      expect(
        chip(scope: scope(), history: history('loading', shift: 3600)).text,
        '歷史查詢 · 04:42:50–04:45:50 · 撈取中…',
      );
      expect(
        chip(history: history('ready', more: {'channels': channels})).text,
        '歷史查詢 · 2 站 · 03:42:50–03:45:50',
      );
    });

    test('names loaded files, and nothing before anything loads', () {
      const text = '已載入 2 檔 · 6 頻道 · 03:42:50–03:45:50';
      expect(chip(scope: const DeskFileScope(), mseed: files()).text, text);
      // The files are what loaded last.
      expect(
        chip(
          scope: const DeskFileScope(),
          mseed: files(),
          history: history('ready'),
        ).text,
        text,
      );
      final none = chip();
      expect((none.state, none.text), (ScopeState.none, '尚未載入資料'));
      expect(chip(l10n: en).text, 'No data loaded');
    });
  });
}
