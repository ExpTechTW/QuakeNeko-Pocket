import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/features/settings/domain/monitor_form.dart';

/// Narrow ranges, so every bound below is the given one.
const _limits = MonitorLimits(
  stepS: (5, 300),
  windowS: (60, 3600),
  notifyMagnitude: (0, 9),
);

/// What the engine sends today.
const _engine = MonitorLimits();

Matcher _range(String min, String max) => isA<OutOfRange>()
    .having((problem) => problem.min, 'min', min)
    .having((problem) => problem.max, 'max', max);

void main() {
  test('a cycle is whole seconds in range', () {
    expect(checkStep('15', _limits).value, 15);
    expect(checkStep(' 300 ', _limits).value, 300);
    for (final text in ['', 'abc', 'NaN', 'Infinity']) {
      expect(checkStep(text, _limits).problem, isA<NotANumber>());
    }
    expect(checkStep('12.5', _limits).problem, isA<NotWhole>());
    expect(checkStep('4', _limits).problem, _range('5', '300'));
    expect(checkStep('301', _limits).problem, _range('5', '300'));
  });

  test('the window is at least two cycles long', () {
    expect(checkWindow('240', 15, _limits).value, 240);
    expect(checkWindow('60', 30, _limits).value, 60);
    expect(
      checkWindow('100', 60, _limits).problem,
      isA<WindowTooShort>().having((problem) => problem.min, 'min', '120'),
    );
    expect(checkWindow('59', 15, _limits).problem, _range('60', '3600'));
    expect(checkWindow('3600', 30, _limits).value, 3600);
    expect(checkWindow('3700', 15, _limits).problem, _range('60', '3600'));
    expect(checkWindow('240.5', 15, _limits).problem, isA<NotWhole>());
  });

  test('a threshold is in range and has one decimal', () {
    expect(checkThreshold('3', _limits).value, 3);
    expect(checkThreshold('3.45', _limits).value, 3.5);
    expect(checkThreshold('0', _limits).value, 0);
    expect(checkThreshold('9', _limits).value, 9);
    expect(checkThreshold('-0.1', _limits).problem, _range('0', '9'));
    expect(checkThreshold('', _limits).problem, isA<NotANumber>());
  });

  test('the ranges are the ones the engine sends', () {
    expect(checkStep('1', _engine).value, 1);
    expect(checkStep('600', _engine).value, 600);
    expect(checkStep('0', _engine).problem, _range('1', '600'));
    expect(checkWindow('30', 15, _engine).value, 30);
    expect(checkWindow('29', 10, _engine).problem, _range('30', '3600'));
    expect(checkThreshold('-5', _engine).value, -5);
    expect(checkThreshold('10.5', _engine).problem, _range('-5', '10'));
    const tight = MonitorLimits(
      stepS: (10, 20),
      windowS: (100, 200),
      notifyMagnitude: (2, 4),
    );
    expect(checkStep('30', tight).problem, _range('10', '20'));
    expect(checkWindow('300', 10, tight).problem, _range('100', '200'));
    expect(checkThreshold('1', tight).problem, _range('2', '4'));
  });

  test('station codes are capitals, once each', () {
    expect(checkExclude('').value, isEmpty);
    expect(checkExclude(' tw.nacb, IU.TATO ,TW.NACB').value, [
      'TW.NACB',
      'IU.TATO',
    ]);
    expect(checkExclude('TW.NACB\nTW.KMNB  TW.SSLB').value, [
      'TW.NACB',
      'TW.KMNB',
      'TW.SSLB',
    ]);
    // The commas of a Chinese and a Japanese keyboard.
    expect(checkExclude('TW.NACB\uFF0CTW.KMNB\u3001TW.SSLB').value, [
      'TW.NACB',
      'TW.KMNB',
      'TW.SSLB',
    ]);
    expect(
      checkExclude('TW.NACB, NACB').problem,
      isA<NotAStation>().having((problem) => problem.code, 'code', 'NACB'),
    );
    expect(checkExclude('TW.NACB.BHZ').problem, isA<NotAStation>());
    expect(excludeText(['TW.NACB', 'IU.TATO']), 'TW.NACB, IU.TATO');
  });

  test('the fields make settings only when all of them are right', () {
    const stored = MonitorSettings(
      stepS: 20,
      notifyMagnitude: 3.5,
      sound: false,
      exclude: ['TW.NACB'],
    );
    final texts = monitorTexts(stored);
    expect(texts, (
      threshold: '3.5',
      step: '20',
      window: '300',
      exclude: 'TW.NACB',
    ));
    expect(monitorDraft(texts, stored, _engine).next, stored);

    final wrong = monitorDraft(
      (threshold: '3.5', step: 'x', window: '30', exclude: ''),
      stored,
      _engine,
    );
    expect(wrong.next, isNull);
    expect(wrong.step, isA<NotANumber>());
    // Against the stored cycle while the typed one is no number.
    expect(wrong.window, isA<WindowTooShort>());
    expect((wrong.threshold, wrong.exclude), (null, null));
  });
}
