/// Ported from `event/MagnitudeWarning.test.ts`.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../support/window_harness.dart';

const _mismatch = MessageView(
  key: 'event.mag_warning.moment_mismatch',
  args: {'median': '6.68', 'diff': '0.38', 'count': '2'},
);
const _few = MessageView(
  key: 'event.mag_warning.few_stations',
  args: {'n': '2'},
);

void main() {
  late FakeWindow window;

  setUp(() => window = FakeWindow());

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    AppLanguage language = AppLanguage.en,
  }) => pumpInWindow(
    tester,
    window,
    Material(child: Center(child: child)),
    language: language,
  );

  testWidgets('a mark names every reason, and a tap lists them', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(
      tester,
      const MagnitudeWarning([_mismatch, _few]),
      language: AppLanguage.zhTW,
    );
    expect(
      find.bySemanticsLabel('可能不準確：與其他矩規模中位數 6.68 相差 0.38（2 個矩規模）；測站數少：僅 2 站'),
      findsOneWidget,
    );
    expect(find.text('測站數少：僅 2 站'), findsNothing);
    await tester.tap(find.byType(MagnitudeWarning));
    await tester.pumpAndSettle();
    expect(find.text('可能不準確'), findsOneWidget);
    expect(find.text('與其他矩規模中位數 6.68 相差 0.38（2 個矩規模）'), findsOneWidget);
    expect(find.text('測站數少：僅 2 站'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('nothing is drawn without a reason', (tester) async {
    await pump(tester, const MagnitudeWarning([]));
    expect(find.byType(StatusIcon), findsNothing);
  });

  testWidgets('inside a control it takes no tap of its own', (tester) async {
    final semantics = tester.ensureSemantics();
    var taps = 0;
    await pump(
      tester,
      QnListRow(
        title: 'M 6.7',
        trailing: const MagnitudeWarning([_mismatch, _few], inControl: true),
        onTap: () => taps++,
      ),
    );
    expect(
      find.bySemanticsLabel(
        RegExp('May be inaccurate: Differs by 0.38 .*; Few stations: 2'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.byType(MagnitudeWarning));
    await tester.pumpAndSettle();
    expect(taps, 1);
    expect(find.text('Few stations: 2'), findsNothing);
    semantics.dispose();
  });
}
