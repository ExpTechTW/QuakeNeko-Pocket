import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Shows [child] in the app's theme on a screen of [size].
Future<void> pumpUi(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(874, 402),
  Brightness brightness = Brightness.dark,
  QnDensity density = QnDensity.compact,
  double textScale = 1,
  bool reducedMotion = false,
  bool center = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLanguage.locales,
      theme: qnThemeData(brightness: brightness, density: density),
      builder: (context, page) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
          disableAnimations: reducedMotion,
        ),
        child: page!,
      ),
      home: center ? Scaffold(body: Center(child: child)) : child,
    ),
  );
  await tester.pump();
}
