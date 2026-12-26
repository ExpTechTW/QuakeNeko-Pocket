import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/beachball_view.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/magnitude_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/mechanism_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/waveform_fit_card.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';
import 'event_fixture.dart';

void main() {
  late AppLocalizations l10n;

  Future<void> show(
    WidgetTester tester,
    Widget Function(EventView event) card,
    Map<String, Object?> event, {
    TimezoneSetting timezone = TimezoneSetting.utc,
  }) async {
    final window = FakeWindow(mode: WindowMode.desk);
    window.settings
      ..put('general', {'timezone': timezone.wire})
      ..notify();
    l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: SingleChildScrollView(
          child: card(EventView.fromJson(eventView(event))),
        ),
      ),
      size: const Size(320, 1400),
      language: AppLanguage.zhTW,
    );
  }

  /// The texts of the row that [scale] starts.
  List<String?> cells(WidgetTester tester, String scale) => [
    for (final text in tester.widgetList<Text>(
      find.descendant(
        of: find.ancestor(of: find.text(scale), matching: find.byType(Row)),
        matching: find.byType(Text),
      ),
    ))
      text.data,
  ];

  group('the magnitude table', () {
    testWidgets('has every scale in its order, the preferred one strong', (
      tester,
    ) async {
      await show(tester, MagnitudeCard.new, {
        'magnitudes': [
          magnitude('Mw*', value: 6.3, stations: 4),
          magnitude(
            'Mww',
            value: 6.76,
            stations: 25,
            over: {'uncertainty': 0.05, 'preferred': true},
          ),
          magnitude('Mwp', value: 6.9, stations: 30),
        ],
      });
      expect(cells(tester, 'Mww'), ['Mww', '6.76', '0.05', '25']);
      final tops = [
        for (final scale in magnitudeScales)
          tester.getTopLeft(find.text(scale)).dy,
      ];
      expect(tops, [...tops]..sort());
      FontWeight? weight(String text) =>
          tester.widget<Text>(find.text(text)).style?.fontWeight;
      expect(weight('6.76'), FontWeight.w600);
      expect(weight('6.90'), isNot(FontWeight.w600));
      expect(find.byTooltip(l10n.eventMagMwwNote), findsOneWidget);
    });

    testWidgets('says why a scale is missing, a time in the display zone', (
      tester,
    ) async {
      await show(tester, MagnitudeCard.new, {
        'magnitudes': [magnitude('ML', value: 6.5)],
        'magnitude_diagnostics': [
          diagnostic('Mww', 'record_too_short', '1460739500'),
        ],
      }, timezone: TimezoneSetting.taipei);
      expect(cells(tester, 'Mww'), ['Mww', '資料到 00:58:20 才足夠']);
    });

    testWidgets('marks a doubtful value, and explains the marks under it', (
      tester,
    ) async {
      await show(tester, MagnitudeCard.new, {
        'magnitudes': [
          magnitude(
            'Mw',
            over: {
              'lower_bound': true,
              'bound_reason': 'stress_drop_implausible',
              'warnings': [mismatch],
            },
          ),
          magnitude('ML', value: 6.41),
        ],
      });
      final mark = find.byWidgetPredicate(
        (widget) => widget is MagnitudeWarning && widget.warnings.isNotEmpty,
      );
      expect(mark, findsOneWidget);
      expect(
        tester.getTopRight(mark).dx,
        lessThanOrEqualTo(tester.getTopLeft(find.text('≥6.58')).dx),
      );
      expect(
        find.byTooltip(l10n.eventMagBoundStressDropImplausible),
        findsOneWidget,
      );
      expect(find.text(l10n.eventMagLowerBoundNote), findsOneWidget);
      expect(find.text(l10n.eventMagWarningNote), findsOneWidget);
    });

    testWidgets('has no mark for a value it does not show', (tester) async {
      await show(tester, MagnitudeCard.new, {
        'magnitudes': [
          magnitude(
            'Mw',
            value: null,
            over: {
              'warnings': [fewStations],
            },
          ),
        ],
      });
      expect(find.text(l10n.eventMagWarningNote), findsNothing);
      expect(find.byType(StatusIcon), findsNothing);
    });

    testWidgets('is not there before there is something to say', (
      tester,
    ) async {
      await show(tester, MagnitudeCard.new, {'origin': null});
      expect(find.byType(QnCard), findsNothing);
    });
  });

  group('the focal mechanism', () {
    testWidgets('shows the W phase in place of a CMT', (tester) async {
      await show(tester, FocalMechanismCard.new, {'wphase': solution()});
      for (final text in [
        'Mww 6.76',
        'W 相位',
        '誤差 0.31 · DC 93%',
        'NP1 226° / 84° / -142°',
        'NP2 131° / 52° / -8°',
        '25 站數 · 1–5 mHz',
        '形心深度 12 km · +9.5 s',
      ]) {
        expect(find.text(text), findsOneWidget, reason: text);
      }
      expect(find.text(l10n.eventFocalMechanismUnavailable), findsNothing);
      expect(find.bySemanticsLabel(RegExp('226/84/-142')), findsOneWidget);
    });

    testWidgets('puts the CMT first', (tester) async {
      await show(tester, FocalMechanismCard.new, {
        'cmt': solution({'mw': 6.3, 'n_sta': 4, 'vr': null}),
        'wphase': solution(),
      });
      expect(find.byType(Beachball), findsNWidgets(2));
      expect(
        tester.getTopLeft(find.text('Mw* 6.30')).dy,
        lessThan(tester.getTopLeft(find.text('Mww 6.76')).dy),
      );
      expect(find.text('VR — · DC 93%'), findsOneWidget);
      // Pure north–east shear: the axes lie flat, 45° either side.
      expect(find.text('P 135° / 0° · T 45° / 0°'), findsOneWidget);
    });

    testWidgets('says why there is none', (tester) async {
      await show(tester, FocalMechanismCard.new, {});
      expect(find.text(l10n.eventCmtReasonNotRun), findsOneWidget);
      await show(tester, FocalMechanismCard.new, {'origin': null});
      expect(find.text(l10n.eventCmtReasonNoOrigin), findsOneWidget);
      await show(tester, FocalMechanismCard.new, {
        'magnitude_diagnostics': [diagnostic('Mw*', 'no_gf')],
      });
      expect(find.text(l10n.eventMagReasonNoGf), findsOneWidget);
    });

    testWidgets('writes a dash for a misfit nobody measured', (tester) async {
      await show(tester, FocalMechanismCard.new, {
        'wphase': solution({'misfit': null}),
      });
      expect(find.text('誤差 — · DC 93%'), findsOneWidget);
    });

    testWidgets('keeps the letters of the axes inside the ball', (
      tester,
    ) async {
      await show(tester, FocalMechanismCard.new, {'cmt': solution()});
      final ball = tester.getRect(find.byType(Beachball));
      for (final name in ['P', 'T']) {
        final letter = tester.getRect(find.text(name));
        expect(ball.contains(letter.topLeft), isTrue, reason: name);
        expect(ball.contains(letter.bottomRight), isTrue, reason: name);
      }
      expect(
        find.descendant(
          of: find.byType(Beachball),
          matching: find.byWidgetPredicate(
            (widget) =>
                widget is CustomPaint && widget.painter is BeachballPainter,
          ),
        ),
        paints
          ..circle(radius: 0.075)
          ..circle(radius: 0.075),
      );
    });
  });

  group('the waveform fit', () {
    testWidgets('has a row for each station and one time scale', (
      tester,
    ) async {
      await show(tester, WaveformFitCard.new, {
        'cmt': solution({
          'fits': [fit('TW.NACB'), fit('TW.SSLB')],
        }),
      });
      expect(find.text('NACB'), findsOneWidget);
      expect(find.text('87.4 km · 231° · Δt +1.2 s'), findsNWidgets(2));
      expect(find.text('CC 0.92'), findsNWidgets(2));
      expect(find.text('CC —'), findsNWidgets(2));
      expect(find.text('60 s'), findsOneWidget);
      expect(find.text(l10n.eventWaveformFitSyn), findsOneWidget);
    });

    testWidgets('has a time scale for each station when they differ', (
      tester,
    ) async {
      await show(tester, WaveformFitCard.new, {
        'cmt': solution({
          'fits': [fit('TW.NACB'), fit('TW.SSLB', windowS: 400)],
        }),
      });
      expect(find.text('60 s'), findsOneWidget);
      expect(find.text('120 s'), findsOneWidget);
    });

    testWidgets('says why there is none', (tester) async {
      await show(tester, WaveformFitCard.new, {'cmt': solution()});
      expect(find.text(l10n.eventWaveformFitNotSaved), findsOneWidget);
      await show(tester, WaveformFitCard.new, {});
      expect(find.text(l10n.eventCmtReasonNotRun), findsOneWidget);
    });
  });
}
