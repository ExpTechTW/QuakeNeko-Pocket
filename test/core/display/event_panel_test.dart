/// Ported from `event/panel.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart' show dash;
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart'
    show EventSection, WaveRow;
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

final AppLocalizations _tw = lookupAppLocalizations(AppLanguage.zhTW.locale);
final AppLocalizations _en = lookupAppLocalizations(AppLanguage.en.locale);
final AppLocalizations _ja = lookupAppLocalizations(AppLanguage.ja.locale);

/// Every language the app has.
final Map<AppLanguage, AppLocalizations> _all = {
  for (final language in AppLanguage.values)
    language: lookupAppLocalizations(language.locale),
};

MessageView _message(String key, [Map<String, String> args = const {}]) =>
    MessageView(key: key, args: args);

PickItem _pick(
  String nslc,
  String phase,
  double time, {
  String? id,
  int weight = 0,
  Polarity polarity = Polarity.unknown,
}) => PickItem(
  id: id ?? '$nslc|$phase|$time',
  eventId: 'e1',
  nslc: nslc,
  phase: phase,
  time: time,
  uncertainty: null,
  weight: weight,
  polarity: polarity,
  source: 'Manual',
  method: 'manual',
  probability: null,
);

ArrivalView _arrival(
  String nslc,
  String phase, {
  double? distanceKm,
  double? residual,
  bool used = true,
}) => ArrivalView(
  nslc: nslc,
  phase: phase,
  distanceKm: distanceKm,
  azimuth: null,
  residual: residual,
  weight: null,
  used: used,
);

OriginView _origin([List<ArrivalView> arrivals = const []]) =>
    OriginView.fromJson(const {
      'time': 1000,
      'lat': 23.952,
      'lon': 121.604,
      'velocity_model': 'taiwan_h14_1d',
    }).copyWith(arrivals: arrivals);

MagnitudeView _mag(
  String type, {
  double? value = 6.58,
  bool bound = false,
  MagnitudeBoundReason? reason,
  bool outside = false,
  bool deep = false,
  List<MessageView> warnings = const [],
}) => MagnitudeView(
  magType: type,
  value: value,
  uncertainty: null,
  nUsed: 9,
  lowerBound: bound,
  boundReason: reason,
  outOfRegion: outside,
  deepSource: deep,
  warnings: warnings,
);

MagnitudeDiagnosticView _diag(
  String type,
  String reason, [
  String? detail,
  int n = 0,
  int min = 2,
]) => MagnitudeDiagnosticView(
  magType: type,
  reason: reason,
  detail: detail,
  nValid: n,
  minStations: min,
);

void main() {
  test('the pending job belongs to a section', () {
    expect(runningSection(null), isNull);
    for (final job in ['loading', 'picking', 'far_picking', 'far_repicking']) {
      expect(runningSection(job), EventSection.picks, reason: job);
    }
    expect(runningSection('locating'), EventSection.locate);
    expect(runningSection('depth_phases'), EventSection.locate);
    expect(runningSection('model'), isNull);
  });

  test('the state chip says empty, unsaved, saved, or none of them', () {
    const event = EventView.empty;
    final picked = event.copyWith(picks: [_pick('TW.A..BHZ', 'P', 1)]);
    expect(headerChip(null), (state: ChipState.empty, name: null));
    expect(headerChip(event), (state: ChipState.empty, name: null));
    expect(headerChip(event.copyWith(dirty: true)), (
      state: ChipState.dirty,
      name: null,
    ));
    expect(headerChip(picked.copyWith(dirty: true, path: 'a.json')), (
      state: ChipState.dirty,
      name: 'a.json',
    ));
    expect(headerChip(event.copyWith(path: 'a.json')), (
      state: ChipState.saved,
      name: 'a.json',
    ));
    expect(headerChip(picked), (state: ChipState.clean, name: null));
  });

  test('picks and stations are counted', () {
    expect(
      pickSummary(_en, [
        _pick('TW.NACB..BHZ', 'P', 1),
        _pick('TW.NACB..BHN', 'S', 2),
        _pick('IU.TATO.00.BHZ', 'P', 3),
      ]),
      _en.inspectorResultPicks(picks: 3, stations: 2),
    );
    expect(
      pickSummary(_en, const []),
      _en.inspectorResultPicks(picks: 0, stations: 0),
    );
  });

  test('only a result that is there can be out of date', () {
    const stale = EventView.empty;
    final marked = stale.copyWith(originStale: true, magnitudesStale: true);
    expect(staleBanners(marked), (origin: false, magnitudes: false));
    expect(staleBanners(marked.copyWith(origin: _origin())), (
      origin: true,
      magnitudes: false,
    ));
    expect(staleBanners(marked.copyWith(magnitudes: [_mag('ML')])), (
      origin: false,
      magnitudes: true,
    ));
  });

  group('a magnitude', () {
    test('that is a lower bound has its sign glued to two decimals', () {
      expect(magnitudeValueText(_mag('Mw', bound: true)), '≥6.58');
      expect(magnitudeValueText(_mag('Mw')), '6.58');
      expect(magnitudeValueText(_mag('Mw', value: null, bound: true)), dash);
    });

    test('explains a lower bound by its reason, in general without one', () {
      String? tip(MagnitudeBoundReason? reason) =>
          magnitudeValueTip(_tw, _mag('Mw', bound: true, reason: reason));
      expect(
        tip(MagnitudeBoundReason.spectralSaturation),
        '下限值：Brune 頻譜 Mw 在 6.0 以上會飽和',
      );
      expect(
        tip(MagnitudeBoundReason.stressDropImplausible),
        '下限值：擬合角頻率隱含的應力降超過 100 MPa，此角頻率並非震源的，頻譜平台落在頻帶以下',
      );
      expect(
        tip(MagnitudeBoundReason.pdSaturation),
        '下限值：3 秒 P 波最大位移（Pd）在 Mpd 6.0 以上會飽和',
      );
      expect(tip(null), _tw.eventMagLowerBound);
      expect(tip(MagnitudeBoundReason.unknown), _tw.eventMagLowerBound);
      expect({
        for (final reason in MagnitudeBoundReason.values) tip(reason),
      }, hasLength(MagnitudeBoundReason.values.length));
      expect(magnitudeValueTip(_tw, _mag('Mw')), isNull);
    });

    test('is marked outside the region of its scale, ML, ML* and Mj only', () {
      expect(magnitudeOutOfRegion(_mag('ML', outside: true)), isTrue);
      expect(magnitudeOutOfRegion(_mag('ML*', outside: true)), isTrue);
      expect(magnitudeOutOfRegion(_mag('Mj', outside: true)), isTrue);
      expect(magnitudeOutOfRegion(_mag('Mw', outside: true)), isFalse);
      expect(magnitudeOutOfRegion(_mag('ML')), isFalse);
      expect(
        magnitudeValueTip(
          _en,
          _mag(
            'ML',
            bound: true,
            reason: MagnitudeBoundReason.mlSaturation,
            outside: true,
          ),
        ),
        '${_en.eventMagBoundMlSaturation}\n${_en.eventMagOutOfRegion}',
      );
    });

    test('of Mj says it is outside Japan and too deep in its own lines', () {
      expect(magnitudeDeepSource(_mag('Mj', deep: true)), isTrue);
      expect(magnitudeDeepSource(_mag('Mw', deep: true)), isFalse);
      expect(
        magnitudeValueTip(
          _en,
          _mag(
            'Mj',
            bound: true,
            reason: MagnitudeBoundReason.mjSaturation,
            outside: true,
            deep: true,
          ),
        ),
        [
          _en.eventMagBoundMjSaturation,
          _en.eventMagOutOfRegionMj,
          _en.eventMagDeepSource,
        ].join('\n'),
      );
    });

    test('adds a note under the table only for a value it shows', () {
      const none = (
        lowerBound: false,
        warning: false,
        outOfRegion: false,
        mjOutOfRegion: false,
        deepSource: false,
      );
      final few = _message('event.mag_warning.few_stations', {'n': '2'});
      expect(magnitudeNotes(const []), none);
      expect(
        magnitudeNotes([
          _mag('Mw', value: null, bound: true, warnings: [few]),
          _mag('ML', value: null, outside: true),
          _mag('Mpd'),
        ]),
        none,
      );
      expect(
        magnitudeNotes([_mag('Mw', bound: true), _mag('ML', outside: true)]),
        (
          lowerBound: true,
          warning: false,
          outOfRegion: true,
          mjOutOfRegion: false,
          deepSource: false,
        ),
      );
      expect(
        magnitudeNotes([
          _mag('Mj', outside: true, warnings: [few]),
          _mag('Mj', deep: true),
        ]),
        (
          lowerBound: false,
          warning: true,
          outOfRegion: false,
          mjOutOfRegion: true,
          deepSource: true,
        ),
      );
    });
  });

  group('a missing magnitude says', () {
    String tw(MagnitudeDiagnosticView? diag, [num offset = 0]) =>
        magnitudeDiagnosticText(_tw, diag, offsetSeconds: offset);
    String en(MagnitudeDiagnosticView? diag, [num offset = 0]) =>
        magnitudeDiagnosticText(_en, diag, offsetSeconds: offset);

    test('the distance range, the Green functions one for Mw*', () {
      expect(
        tw(_diag('ML', 'out_of_range', '≤150 km')),
        '測站超出公式適用距離（需 ≤150 km）',
      );
      expect(
        en(_diag('Md', 'out_of_range')),
        "Stations beyond the formula's distance range",
      );
      expect(
        tw(_diag('Mw*', 'out_of_range', '≤300 km')),
        '寬頻測站不在適用距離內（需 ≤300 km）',
      );
      expect(tw(_diag('Mw*', 'out_of_range')), _tw.eventCmtReasonOutOfRange);
    });

    test('why it saturated', () {
      expect(tw(_diag('Md', 'saturated', 'above_limit')), '已飽和（Md 超過 4.5，不採用）');
      expect(
        tw(_diag('Md', 'saturated', 'record_limited')),
        '受記錄長度限制（尾波長於記錄，不採用）',
      );
      expect(
        en(_diag('Md', 'saturated', 'other')),
        'Saturated or limited by record length',
      );
    });

    test('that a record starts too late or ends too early', () {
      expect(
        tw(_diag('ML', 'record_starts_late', '22 s')),
        '記錄起點太晚（觸發式記錄）：需在 P 波前 22 s 開始',
      );
      expect(tw(_diag('Mj', 'record_starts_late')), '記錄起點太晚（觸發式記錄）');
      expect(tw(_diag('Md', 'record_ends_early', 'coda')), '記錄太短：尾波結束前就截止');
      expect(tw(_diag('Mj', 'record_ends_early', 'peak')), '記錄太短：振幅尚未達到峰值就截止');
      expect(
        en(_diag('ML', 'record_ends_early')),
        'Records end before the signal does',
      );
      expect(tw(_diag('Mw', 'no_broadband')), '缺少寬頻三分量');
    });

    test('why a teleseismic scale failed', () {
      expect(
        tw(_diag('Ms_BB', 'too_deep', '≤60 km')),
        '震源太深，不適用表面波規模（需 ≤60 km）',
      );
      expect(tw(_diag('Ms_20', 'wrong_band')), '沒有可用的垂直向地震儀（頻帶或儀器類型不符）');
      expect(
        en(_diag('Ms_20', 'period_out_of_range', '18–22 s')),
        "Period outside the scale's range (18–22 s)",
      );
      // Seconds after the origin, rounded up to minutes.
      expect(
        tw(_diag('Ms_BB', 'no_data_in_window', '1455')),
        '記錄在量測時間窗之前就結束：需涵蓋到地震發生後 25 分鐘',
      );
      expect(
        en(_diag('Ms_BB', 'no_data_in_window', '1440')),
        'Records end before the measurement window: '
        'they must reach 24 min after the origin time',
      );
      for (final detail in [null, 'soon', '0']) {
        expect(
          en(_diag('mb', 'no_data_in_window', detail)),
          'Records end before the measurement window',
        );
      }
    });

    test('from when Mww has data enough, in the display zone', () {
      // 2016-04-15T16:58:20Z.
      const until = '1460739500';
      expect(tw(_diag('Mww', 'record_too_short', until)), '資料到 16:58:20 才足夠');
      expect(
        en(_diag('Mww', 'record_too_short', until), 9 * 3600),
        'Enough data at 01:58:20',
      );
      for (final detail in [null, 'soon']) {
        expect(
          tw(_diag('Mww', 'record_too_short', detail)),
          _tw.eventMagReasonInsufficientWaveform,
        );
      }
      expect(tw(_diag('Mww', 'poor_fit', '0.93')), 'W 相位擬合不佳（誤差 0.93）');
      expect(en(_diag('Mww', 'poor_fit')), _en.eventMagReasonQualityFailed);
      expect(tw(_diag('Mww', 'greens_failed', 'x')), '無法取得格林函數（IRIS Syngine）');
    });

    test('which stations Mww left out', () {
      expect(
        tw(_diag('Mww', 'no_response', 'no_poles_zeros=25', 0, 5)),
        '缺少儀器響應：25 站的響應沒有極零點（僅有靈敏度）',
      );
      expect(
        tw(
          _diag(
            'Mww',
            'too_few_stations',
            'gaps=4;no_response=1;clipped=1',
            3,
            5,
          ),
        ),
        '合格站不足（3/5）：4 站記錄有缺口、1 站缺少儀器響應、1 站削波',
      );
      expect(
        en(
          _diag(
            'Mww',
            'too_few_stations',
            'record_too_short=6;no_p_time=2',
            0,
            5,
          ),
        ),
        'Too few stations (0/5): 6 stations with records too short; '
        '2 stations without a P time',
      );
      // Unknown codes are left out; with none known, the reason alone.
      for (final detail in [null, '', 'something_new=3', 'gaps=x', 'gaps=0']) {
        expect(tw(_diag('Mww', 'no_response', detail)), '缺少儀器響應');
      }
      expect(
        tw(_diag('Mww', 'no_response', 'something_new=3;no_response=2')),
        '缺少儀器響應：2 站缺少儀器響應',
      );
      expect(tw(_diag('ML', 'no_response', 'gaps=2')), '缺少儀器響應');
      const codes = {
        'wrong_band': '2 站不是寬頻地震儀',
        'record_starts_late': '2 站記錄起點太晚',
        'greens_failed': '2 站無法取得格林函數',
        'median_screen': '2 站振幅偏離中位數過多',
        'misfit_screen': '2 站擬合不佳',
        'out_of_range': '2 站超出 5°–90°',
      };
      for (final MapEntry(key: code, value: text) in codes.entries) {
        expect(
          tw(_diag('Mww', 'too_few_stations', '$code=2', 1, 5)),
          '合格站不足（1/5）：$text',
        );
      }
    });

    test('that it was not computed when nothing says why', () {
      expect(tw(null), '未計算');
      expect(tw(_diag('ML', 'too_few_stations')), '合格站不足（0/2）');
      expect(en(_diag('ML', 'something_new')), 'Not computed');
    });
  });

  group('a warning', () {
    final reasons = [
      _message('event.mag_warning.short_window', {
        'short': '3',
        'n': '5',
        'duration': '12.4',
      }),
      _message('event.mag_warning.moment_mismatch', {
        'median': '6.68',
        'diff': '0.38',
        'count': '2',
      }),
      _message('event.mag_warning.below_lower_bound', {
        'scale': 'Mpd',
        'bound': '6.55',
        'diff': '0.21',
      }),
      _message('event.mag_warning.near_rupture', {
        'near': '4',
        'n': '9',
        'length': '48',
        'magnitude': '7.0',
      }),
      _message('event.mag_warning.scatter', {'sigma': '0.62', 'n': '7'}),
      _message('event.mag_warning.few_stations', {'n': '2'}),
    ];

    test('is worded with the numbers of the engine, a line for each', () {
      expect(magnitudeWarningLines(_tw, reasons), [
        '近場 Mw：5 站中有 3 站的 S 波時窗短於震源持續時間（12.4 秒）',
        '與其他矩規模中位數 6.68 相差 0.38（2 個矩規模）',
        '比 Mpd 的下限值 6.55 低 0.21',
        '9 站中有 4 站距震央不到一個破裂長度（規模 7.0 約 48 km）',
        '測站間離散度大：σ 0.62（7 站）',
        '測站數少：僅 2 站',
      ]);
      for (final MapEntry(key: language, value: l10n) in _all.entries) {
        final lines = magnitudeWarningLines(l10n, reasons);
        expect(lines, hasLength(6), reason: language.tag);
        for (final line in lines) {
          expect(line, isNot(matches(RegExp(r'[{}]|event\.'))));
        }
      }
    });

    test('without words reads as the general line, once', () {
      expect(
        magnitudeWarningLines(_tw, [
          _message('event.mag_warning.future'),
          reasons.last,
          _message('event.mag_warning.other_future', {'n': '3'}),
          _message('event.busy'),
        ]),
        ['此值可能不準確', '測站數少：僅 2 站'],
      );
      expect(magnitudeWarningLines(_tw, const []), isEmpty);
    });

    test('has a label with every reason', () {
      final lines = magnitudeWarningLines(_tw, [reasons[1], reasons.last]);
      expect(
        magnitudeWarningLabel(_tw, lines),
        '可能不準確：與其他矩規模中位數 6.68 相差 0.38（2 個矩規模）；測站數少：僅 2 站',
      );
      expect(magnitudeWarningLabel(_tw, const []), isNull);
    });

    test('is taken only from a value that is shown', () {
      expect(magnitudeWarnings(_mag('Mw', warnings: reasons)), reasons);
      expect(
        magnitudeWarnings(_mag('Mw', value: null, warnings: reasons)),
        isEmpty,
      );
      expect(magnitudeWarnings(null), isEmpty);
    });
  });

  group('messages', () {
    test('that report a failure are known', () {
      for (final key in [
        'event.error',
        'event.save_failed',
        'event.no_magnitude',
        'event.no_such_event',
        'event.no_such_pick',
        'event.global_stations_failed',
        'event.global_stations_fetch_failed',
        'event.global_stations_none',
        'event.global_stations_no_data',
      ]) {
        expect(isFailure(key), isTrue, reason: key);
      }
      for (final key in [
        'event.auto_result',
        'event.saved',
        'event.global_stations_added',
        'event.global_stations_added_missing',
        'event.global_stations_all_in_scope',
      ]) {
        expect(isFailure(key), isFalse, reason: key);
      }
    });

    test('that name a model use its name in the language of the page', () {
      const chosen = 'Taiwan H14 1-D + station terms';
      final better = _message('event.other_model', {
        'model': 'JMA2001',
        'misfit': '0.43',
        'chosen_model': chosen,
        'chosen_misfit': '3.21',
      });
      expect(
        messageText(_en, better),
        "Located in JMA2001, another region's model, which fits the picks "
        'better: misfit 0.43 s (Taiwan H14 1-D + station terms 3.21 s)',
      );
      expect(
        messageText(_tw, better, models: bundledVelocityModels),
        '改以其他地區的模型 JMA2001 定位，它更符合這些挑選：誤差 0.43 s（台灣 H14 1-D + 測站校正 3.21 s）',
      );
      expect(
        messageText(
          _ja,
          _message('event.other_model', {...better.args, 'model': 'JMA2020C'}),
          models: bundledVelocityModels,
        ),
        contains('JMA2020C 南海トラフ'),
      );
      // Another message keeps its arguments.
      expect(
        messageText(
          _tw,
          _message('event.unknown_model', {'name': 'Taiwan 1-D'}),
          models: bundledVelocityModels,
        ),
        contains('Taiwan 1-D'),
      );
      expect(messageText(_en, null), isNull);
      expect(
        messageText(_en, _message('event.from_later')),
        'event.from_later',
      );
    });

    test('name the global table that timed the distant arrivals', () {
      final far = _message('event.located_far', {
        'model': 'JMA2001',
        'far_model': 'AK135',
        'far': '8',
        'misfit': '0.64',
        'chosen_model': 'JMA2001',
      });
      expect(
        messageText(_en, far),
        'Located in JMA2001 (beyond 1000 km: AK135) with 8 arrivals beyond '
        '1000 km, each weighted by its pick alone (misfit 0.64 s)',
      );
      final added = _message('event.global_stations_relocated_missing', {
        'count': '25',
        'min': '26',
        'max': '88',
        'bins': '12',
        'of': '12',
        'missing': '5',
        'picked': '25',
        'model': 'Taiwan H14 1-D + station terms',
        'far_model': 'AK135',
      });
      expect(
        messageText(_tw, added, models: bundledVelocityModels),
        '已加入 25 個全球測站（26°–88°），方位涵蓋 12/12；5 站沒有資料；25 站讀到 P 波，已重新定位（台灣 H14 1-D + 測站校正（1000 km 外用 AK135））',
      );
      expect(
        messageText(
          _en,
          _message('event.far_picks_relocated', {
            'picked': '3',
            'model': 'AK135',
          }),
        ),
        '3 distant stations read a P; relocated in AK135',
      );
    });

    test('have every placeholder filled in every language', () {
      const args = {
        'model': 'JMA2001',
        'far_model': 'AK135',
        'misfit': '0.43',
        'chosen_model': 'Taiwan 1-D',
        'chosen_misfit': '3.21',
        'regional': 'JMA2001',
        'regional_misfit': '1.20',
        'far': '8',
        'count': '25',
        'min': '26',
        'max': '88',
        'bins': '12',
        'of': '12',
        'missing': '5',
        'picked': '25',
        'again': '4',
      };
      for (final MapEntry(key: language, value: l10n) in _all.entries) {
        for (final key in [
          'event.other_model',
          'event.other_model_only',
          'event.other_model_outside',
          'event.global_model',
          'event.global_model_only',
          'event.global_model_outside',
          'event.located_far',
          'event.far_picks_relocated',
          'event.far_picks_relocated_again',
          'event.global_stations_relocated',
          'event.global_stations_relocated_missing',
          'event.global_stations_relocated_again',
          'event.global_stations_relocated_missing_again',
        ]) {
          final text = messageText(
            l10n,
            _message(key, args),
            models: bundledVelocityModels,
          );
          expect(text, isNot(key), reason: '${language.tag} $key');
          expect(text, isNot(matches(RegExp('[{}]'))));
          expect(text, contains('JMA2001'));
        }
      }
    });
  });

  test(
    'a disabled action says busy, the prerequisite, else its own reason',
    () {
      String? reason(
        EventSection section,
        String? pending,
        MessageView? prerequisite, [
        String? local,
      ]) => disabledReason(
        _en,
        section,
        pending: pending,
        prerequisite: prerequisite,
        local: local,
      );
      final busy = _message('event.busy');
      final first = _message('event.locate_first');
      expect(reason(.locate, null, first), _en.eventLocateFirst);
      expect(reason(.locate, null, null), isNull);
      expect(reason(.locate, 'picking', busy), _en.eventBusy);
      expect(reason(.picks, 'picking', busy), isNull);
      expect(reason(.locate, null, busy), isNull);
      expect(reason(.picks, null, null, 'add rows'), 'add rows');
    },
  );

  group('adding global stations', () {
    GlobalStationsAction action({
      String? pending,
      String? block,
      bool suggested = false,
    }) => globalStationsAction(
      _en,
      EventView.empty.copyWith(
        pending: pending,
        globalStations: GlobalStationsView(
          block: block == null ? null : _message(block),
          suggested: suggested,
        ),
      ),
    );

    test('runs when the engine has nothing against it', () {
      expect(action(), (
        enabled: true,
        running: false,
        reason: null,
        suggested: false,
      ));
    });

    test('says what the engine has against it, or that a job runs', () {
      expect(action(block: 'event.global_stations_no_fdsn', suggested: true), (
        enabled: false,
        running: false,
        reason: _en.eventGlobalStationsNoFdsn,
        suggested: true,
      ));
      expect(action(pending: 'magnitudes').reason, _en.eventBusy);
    });

    test('is running while its own job lists and fetches', () {
      expect(
        action(
          pending: 'global_stations',
          block: 'event.busy',
          suggested: true,
        ),
        (enabled: false, running: true, reason: null, suggested: true),
      );
    });

    test('is not offered once every station is in the scope', () {
      expect(
        action(
          block: 'event.global_stations_all_in_scope',
          suggested: true,
        ).suggested,
        isFalse,
      );
    });
  });

  group('the picks table', () {
    test('cycles the weight 0 to 4', () {
      expect([0, 1, 2, 3, 4].map(nextWeight), [1, 2, 3, 4, 0]);
    });

    test('groups picks by station, the first pick first', () {
      final rows = pickRows(
        EventView.empty.copyWith(
          picks: [
            _pick('TW.YULB..BHZ', 'S', 1020),
            _pick('TW.NACB..BHN', 'S', 1012),
            _pick('TW.YULB..BHZ', 'P', 1008),
            _pick('TW.NACB..BHZ', 'P', 1004, id: 'p9', weight: 2),
          ],
          origin: _origin([
            _arrival('TW.NACB..BHZ', 'P', residual: 0.21),
            _arrival('TW.YULB..BHZ', 'S', residual: -0.3),
          ]),
        ),
      );
      expect(
        [
          for (final row in rows)
            '${row.code}${row.component} ${row.pick.phase}',
        ],
        ['NACBZ P', 'NACBN S', 'YULBZ P', 'YULBZ S'],
      );
      expect(rows.first.pick.id, 'p9');
      expect([for (final row in rows) row.residual], [0.21, null, null, -0.3]);
    });

    test('finds the wave row of a pick by channel, else by station', () {
      const rows = ['TW.NACB..BHZ', 'TW.YULB..BHZ'];
      expect(rowForPick(rows, 'TW.NACB..BHZ'), 'TW.NACB..BHZ');
      expect(rowForPick(rows, 'TW.YULB..BHN'), 'TW.YULB..BHZ');
      expect(rowForPick(rows, 'TW.SSLB..BHZ'), isNull);
    });
  });

  test('arrivals are the nearest first, at the time of their pick', () {
    final rows = arrivalRows(
      EventView.empty.copyWith(
        picks: [
          _pick('TW.NACB..BHZ', 'P', 1004.25),
          _pick('TW.YULB..BHZ', 'P', 1008),
        ],
        origin: _origin([
          _arrival('TW.YULB..BHZ', 'P', distanceKm: 60),
          _arrival('TW.KMNB..BHZ', 'S', used: false),
          _arrival('TW.NACB..BHZ', 'P', distanceKm: 25),
        ]),
      ),
    );
    expect(
      [for (final row in rows) (row.code, row.time)],
      [('NACB', 1004.25), ('YULB', 1008.0), ('KMNB', null)],
    );
    expect(rows.last.arrival.used, isFalse);
  });

  group('an automatic pick', () {
    const rows = [
      WaveRow('TW.NACB..BHZ'),
      WaveRow('IU.TATO.00.BHZ'),
      WaveRow('bad'),
    ];
    const channels = [
      Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ'),
      Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ'),
    ];

    test('takes the rows on screen, a live window up to the engine now', () {
      final asked = autoPickCommand(
        _en,
        rows: rows,
        window: const LiveWindow(120),
        now: 5000,
      );
      expect(asked.reason, isNull);
      expect(
        asked.command?.toJson(),
        EventCommand.autoPick(channels: channels, t0: 4880, t1: 5000).toJson(),
      );
    });

    test('keeps a fixed window, without needing a clock', () {
      final asked = autoPickCommand(
        _en,
        rows: rows,
        window: const FixedWindow(100, 280),
        now: null,
      );
      expect(asked.command?.toJson(), containsPair('t0', 100));
      expect(asked.command?.toJson(), containsPair('t1', 280));
    });

    test('says why it cannot run', () {
      expect(
        autoPickCommand(
          _en,
          rows: const [],
          window: const FixedWindow(0, 1),
          now: 0,
        ),
        (command: null, reason: _en.eventAutopickNoRows),
      );
      expect(
        autoPickCommand(
          _en,
          rows: rows,
          window: const LiveWindow(60),
          now: null,
        ),
        (command: null, reason: _en.eventAutopickNoClock),
      );
    });
  });

  group('the velocity models', () {
    const models = bundledVelocityModels;

    test('are listed by region, in the language of the page', () {
      final groups = modelGroups(_tw, models);
      expect(
        [for (final group in groups) group.region],
        ['台灣', '日本', '美國', '義大利', '印度', '通用'],
      );
      expect(groups.first.models, [
        (id: 'taiwan_1d', name: '台灣 1-D'),
        (id: 'taiwan_h14_1d', name: '台灣 H14 1-D'),
        (id: 'tw_ps_h14', name: 'TW-PS-H14 3-D'),
      ]);
      expect(
        [for (final model in groups[1].models) model.name],
        ['JMA2001', 'JMA2020A 東北太平洋外海', 'JMA2020B 東北外緣隆起', 'JMA2020C 南海海槽'],
      );
      expect(modelGroups(_en, const []), isEmpty);
    });

    test('keep the words of the catalogue when the page has none', () {
      final extra = velocityModel(
        models,
        'taiwan_1d',
      )!.copyWith(id: 'nz_1d', name: 'NZ 1-D', region: 'new_zealand');
      final group = modelGroups(_en, [extra]).single;
      expect(group.region, 'new_zealand');
      expect(group.models, [(id: 'nz_1d', name: 'NZ 1-D')]);
    });

    test('are named for an origin with their region', () {
      String en(String name) => modelLabel(_en, models, name);
      String tw(String name) => modelLabel(_tw, models, name);
      expect(en('JMA2001'), 'JMA2001 (Japan)');
      expect(tw('JMA2020C'), 'JMA2020C 南海海槽（日本）');
      expect(tw('AK135'), 'AK135（全球）');
      expect(tw('Taiwan H14 1-D + station terms'), '台灣 H14 1-D + 測站校正（台灣）');
      expect(en('tw_ps_h14'), 'TW-PS-H14 3-D (Taiwan)');
      expect(en('PREM'), 'PREM');
      expect(modelLabel(_en, const [], 'JMA2001'), 'JMA2001');
      expect(
        localModelName(_tw, models, 'PREM + station terms'),
        'PREM + station terms',
      );
    });

    test('have station terms and tables only where the catalogue says', () {
      expect(
        [
          for (final id in [
            'taiwan_h14_1d',
            'tw_ps_h14',
            'taiwan_1d',
            'swarm_default',
            'jma2001',
            'nope',
          ])
            hasStationTerms(models, id),
        ],
        [true, true, true, false, false, false],
      );
      expect(buildsTables(models, 'tw_ps_h14'), isTrue);
      expect(buildsTables(models, 'taiwan_h14_1d'), isFalse);
      expect(buildsTables(const [], 'tw_ps_h14'), isFalse);
    });
  });
}
