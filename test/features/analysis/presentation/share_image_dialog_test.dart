import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/share_image_dialog.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/share_png.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import '../analysis_fixtures.dart';

/// One transparent pixel.
final Uint8List _pixel = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwAD'
  'hgGAWjR9awAAAABJRU5ErkJggg==',
);

/// What was shared, by name.
final class Shared {
  final List<String> names = [];
  Object? error;

  Future<void> call(Uint8List png, String name, {Rect? origin}) async {
    expect(png, _pixel);
    expect(origin, isNotNull, reason: 'a tablet points its sheet at it');
    if (error case final error?) throw error;
    names.add(name);
  }
}

void main() {
  late FakeWindow window;
  late Shared shared;
  late AppLocalizations l10n;

  Future<void> open(
    WidgetTester tester,
    Widget Function(SharePng share, VoidCallback onClose) dialog, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    Map<String, Map<String, Object?>> stored = const {},
    void Function(FakeWindow window)? prepare,
  }) async {
    window = FakeWindow(stored: stored);
    shared = Shared();
    window.engine.answers['render_report_png'] = _pixel;
    window.engine.answers['render_intensity_png'] = _pixel;
    prepare?.call(window);
    l10n = await pumpInWindow(
      tester,
      window,
      Scaffold(
        body: QnModalHost(
          onClose: () {},
          modal: dialog(shared.call, () {}),
          child: const SizedBox.expand(),
        ),
      ),
      size: size,
      language: language,
    );
    await tester.pump();
  }

  Widget intensity(SharePng share, VoidCallback onClose) =>
      ShareIntensityDialog(
        scale: 'jma',
        t0: 10,
        t1: 70,
        onClose: onClose,
        share: share,
      );

  QnButton button(WidgetTester tester) =>
      tester.widget(find.widgetWithText(QnButton, l10n.filesShareImage));

  void event(int revision, {String? autoId, bool located = true}) =>
      window.engine.addNotice(
        EngineNotice(
          type: 'event',
          data: {
            'event': {
              'revision': revision,
              'auto_id': autoId,
              'events': <Object?>[],
              'current_id': 'e1',
              'origin': located
                  ? {'time': 0.0, 'lat': 24.0, 'lon': 121.0}
                  : null,
            },
          },
        ),
      );

  testWidgets('shares the intensity map the engine drew', (tester) async {
    await open(tester, intensity);
    expect(window.engine.lastArgs('render_intensity_png'), {
      'theme': 'dark',
      'tz_offset_secs': 28800,
      'scale': 'jma',
      't0': 10.0,
      't1': 70.0,
    });
    expect(find.text(l10n.mapShareTitle), findsOneWidget);
    expect(find.text(l10n.mapShareHint), findsOneWidget);
    expect(find.text('1920 × 1080 PNG'), findsOneWidget);
    await tester.tap(find.text(l10n.filesShareImage));
    await tester.pump();
    expect(shared.names, ['quakeneko-intensity-19700101-080110.png']);
  });

  testWidgets('draws it again in the other theme, the old one faint', (
    tester,
  ) async {
    final light = Completer<Object?>();
    await open(
      tester,
      intensity,
      prepare: (window) => window.engine.answers['render_intensity_png'] = (
        Map<String, Object?> args,
      ) => args['theme'] == 'light' ? light.future : _pixel,
    );
    expect(button(tester).onPressed, isNotNull);
    await tester.tap(find.text(l10n.shareThemeLight));
    await tester.pump();
    expect(find.text(l10n.mapShareRendering), findsOneWidget);
    expect(button(tester).onPressed, isNull);
    expect(button(tester).reason, l10n.mapShareRendering);
    expect(find.byType(Image), findsOneWidget);
    expect(
      tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity,
      0.5,
    );
    // The answer of a theme that is no longer chosen is dropped.
    await tester.tap(find.text(l10n.shareThemeDark));
    await tester.pump();
    await tester.pump();
    light.completeError(const EngineCommandException('too late'));
    await tester.pump();
    expect(find.text('too late'), findsNothing);
    expect(button(tester).onPressed, isNotNull);
  });

  testWidgets('starts light only where the app is set to light', (
    tester,
  ) async {
    for (final (setting, theme) in [
      ('light', 'light'),
      ('system', 'dark'),
      ('dark', 'dark'),
    ]) {
      await tester.pumpWidget(const SizedBox());
      await open(
        tester,
        intensity,
        stored: {
          'general': {'theme': setting},
        },
      );
      expect(window.engine.lastArgs('render_intensity_png')!['theme'], theme);
    }
  });

  testWidgets('says why there is no picture', (tester) async {
    await open(
      tester,
      intensity,
      prepare: (window) => window.engine.answers['render_intensity_png'] =
          const EngineCommandException('no station was measured'),
    );
    expect(find.text('no station was measured'), findsOneWidget);
    expect(button(tester).onPressed, isNull);
    expect(button(tester).reason, 'no station was measured');
  });

  testWidgets('says why it could not be shared', (tester) async {
    await open(tester, intensity);
    shared.error = StateError('no room');
    await tester.tap(find.text(l10n.filesShareImage));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('no room'), findsOneWidget);
    expect(find.text(l10n.mapShareHint), findsNothing);
    expect(button(tester).onPressed, isNotNull);
  });

  testWidgets('the report follows the event', (tester) async {
    await open(
      tester,
      (share, onClose) => ShareReportDialog(onClose: onClose, share: share),
    );
    int draws() =>
        window.engine.calls.where((c) => c.$1 == 'render_report_png').length;
    expect(draws(), 1);
    expect(window.engine.lastArgs('render_report_png'), {
      'theme': 'dark',
      'tz_offset_secs': 28800,
    });
    event(7);
    await tester.pump();
    await tester.pump();
    expect(draws(), 2);
    await tester.pump();
    await tester.tap(find.text(l10n.filesShareImage));
    await tester.pump();
    expect(shared.names, ['QuakeNeko_19700101_080000_dark.png']);
  });

  testWidgets('the report waits for the automatic event it is about', (
    tester,
  ) async {
    await open(
      tester,
      (share, onClose) => ShareReportDialog(
        waitAutoId: 'auto-9',
        onClose: onClose,
        share: share,
      ),
    );
    Object? asked() => window.engine.lastArgs('render_report_png');
    expect(find.text(l10n.shareRendering), findsOneWidget);
    event(1, autoId: 'auto-8');
    await tester.pump();
    await tester.pump();
    event(2, autoId: 'auto-9', located: false);
    await tester.pump();
    await tester.pump();
    expect(asked(), isNull);
    event(3, autoId: 'auto-9');
    await tester.pump();
    await tester.pump();
    expect(asked(), isNotNull);
    expect(button(tester).onPressed, isNotNull);
  });

  testWidgets('the analysis is drawn from the page in its theme', (
    tester,
  ) async {
    final view = fixtureView(
      await AppLocalizations.delegate.load(AppLanguage.en.locale),
    );
    String? name;
    Uint8List? png;
    await open(
      tester,
      (_, onClose) => ShareAnalysisDialog(
        view: view,
        onClose: onClose,
        share: (bytes, file, {origin}) async => (png, name) = (bytes, file),
      ),
    );
    expect(find.text('2400 × 1760 PNG'), findsOneWidget);
    expect(find.text(l10n.shareRendering), findsOneWidget);
    // A picture is encoded outside the test's clock.
    await tester.runAsync(() async {
      for (var i = 0; i < 100 && button(tester).onPressed == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
      }
    });
    await tester.tap(find.text(l10n.filesShareImage));
    await tester.pump();
    expect(name, '${view.header.fileStem}_dark.png');
    expect(png!.sublist(1, 4), 'PNG'.codeUnits);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        await open(tester, intensity, size: size, language: language);
        expect(tester.takeException(), isNull);
        final preview = tester.getSize(find.byType(AspectRatio));
        expect(preview.aspectRatio, closeTo(16 / 9, 0.01));
        expect(preview.height, greaterThan(size.shortestSide * 0.35));
        await tester.tap(find.text(l10n.filesShareImage));
        await tester.pump();
        expect(shared.names, hasLength(1));
      });
    }
  }
}
