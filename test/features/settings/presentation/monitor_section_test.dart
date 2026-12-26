import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/background/domain/background_state.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

const _tall = Size(1194, 834);

/// The settings of the last `monitor_configure`, null when none was sent.
Map<String, Object?>? _sent(FakeWindow window) =>
    window.engine.lastArgs('monitor_command')?['cmd'] as Map<String, Object?>?;

/// Stores what is configured, as the engine does.
void _store(FakeWindow window) =>
    window.engine.answers['monitor_command'] = (Map<String, Object?> args) {
      final cmd = {...args['cmd']! as Map<String, Object?>}..remove('type');
      window.settings.put('monitor', cmd);
      return null;
    };

void main() {
  testSectionFits(
    SettingsSection.monitor,
    prepare: () => FakeWindow(
      stored: {
        'monitor': {'step_s': 9999},
      },
    ),
    act: (tester, l10n) =>
        tapOn(tester, find.text(l10n.settingsMonitorAdvanced)),
  );

  Future<AppLocalizations> show(
    WidgetTester tester,
    FakeWindow window, {
    SettingsPage page = const SettingsPage(
      initialSection: SettingsSection.monitor,
    ),
  }) => pumpSettings(tester, window, page: page, size: _tall);

  testWidgets('every setting is sent with each change', (tester) async {
    final window = FakeWindow();
    _store(window);
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.settingsMonitorSound));
    expect(_sent(window), {
      'type': 'monitor_configure',
      'step_s': 30.0,
      'window_s': 300.0,
      'notify_magnitude': 3.0,
      'sound': false,
      'popup': true,
      'autostart': true,
      'exclude': <String>[],
    });
    await tapOn(tester, find.text(l10n.settingsMonitorAutostart));
    expect(_sent(window)?['sound'], isFalse);
    expect(_sent(window)?['autostart'], isFalse);
  });

  testWidgets('a box ticked right after a field keeps what was typed', (
    tester,
  ) async {
    // The engine has not answered yet.
    final window = FakeWindow();
    final l10n = await show(tester, window);
    await tester.enterText(find.byType(TextField).first, '4.5');
    await tapOn(tester, find.text(l10n.settingsMonitorSound));
    expect(_sent(window)?['notify_magnitude'], 4.5);
    expect(_sent(window)?['sound'], isFalse);
  });

  testWidgets('a wrong field says why and holds everything back', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.settingsMonitorAdvanced));
    await tester.enterText(find.byType(TextField).at(1), '200');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(
      find.text(l10n.monitorInvalidWindowStep(min: '400')),
      findsOneWidget,
    );
    expect(_sent(window), isNull);

    await tester.enterText(find.byType(TextField).at(2), '600');
    await tester.enterText(find.byType(TextField).at(3), 'tw.nacb');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(_sent(window)?['step_s'], 200);
    expect(_sent(window)?['window_s'], 600);
    expect(_sent(window)?['exclude'], ['TW.NACB']);
  });

  testWidgets('leaving the section applies an open field', (tester) async {
    final window = FakeWindow();
    final l10n = await show(tester, window);
    await tester.showKeyboard(find.byType(TextField).first);
    tester.testTextInput.enterText('5');
    await tester.pump();
    expect(_sent(window), isNull);
    await tester.pumpWidget(const SizedBox());
    expect(_sent(window)?['notify_magnitude'], 5);
    expect(l10n.settingsMonitorSound, isNotEmpty);
  });

  testWidgets('a refusal is told, and the box goes back', (tester) async {
    final window = FakeWindow();
    window.engine.answers['monitor_command'] = const EngineCommandException(
      'read only',
    );
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.settingsMonitorAutostart));
    expect(find.text(l10n.eventError(text: 'read only')), findsOneWidget);
    expect(find.byIcon(Icons.check_box), findsNWidgets(3));
  });

  testWidgets('fields nobody edits follow the store', (tester) async {
    final window = FakeWindow();
    await show(tester, window);
    window.settings.put('monitor', {'notify_magnitude': 4.2});
    await tester.pumpAndSettle();
    expect(find.text('4.2'), findsOneWidget);
  });

  testWidgets('the permission is asked for when notifications go on', (
    tester,
  ) async {
    final window = FakeWindow();
    _store(window);
    var asked = 0;
    var allowed = false;
    final l10n = await show(
      tester,
      window,
      page: SettingsPage(
        initialSection: SettingsSection.monitor,
        notifications: (
          granted: () async => allowed,
          request: () async {
            asked++;
            return allowed;
          },
        ),
      ),
    );
    // On in a new store, and nobody asked the system yet.
    expect(find.text(l10n.settingsNotificationsDenied), findsOneWidget);
    expect(asked, 0);

    await tapOn(tester, find.text(l10n.settingsMonitorPopup));
    expect(_sent(window)?['popup'], isFalse);
    expect(find.text(l10n.settingsNotificationsDenied), findsNothing);
    expect(asked, 0);

    await tapOn(tester, find.text(l10n.settingsMonitorPopup));
    expect(_sent(window)?['popup'], isTrue);
    expect(asked, 1);
    expect(find.text(l10n.settingsNotificationsDenied), findsOneWidget);

    allowed = true;
    await tapOn(tester, find.text(l10n.settingsNotificationsAllow));
    expect(asked, 2);
    expect(find.text(l10n.settingsNotificationsDenied), findsNothing);
  });

  testWidgets('a permission given elsewhere is seen on the way back', (
    tester,
  ) async {
    var allowed = false;
    final l10n = await show(
      tester,
      FakeWindow(),
      page: SettingsPage(
        initialSection: SettingsSection.monitor,
        notifications: (
          granted: () async => allowed,
          request: () async => allowed,
        ),
      ),
    );
    expect(find.text(l10n.settingsNotificationsDenied), findsOneWidget);

    // The system's own question and its settings both take the focus.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    allowed = true;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text(l10n.settingsNotificationsDenied), findsNothing);
  });

  group('the background', () {
    final notes = <String Function(AppLocalizations)>[
      (l10n) => l10n.backgroundIosNote,
      (l10n) => l10n.backgroundMonitorNote,
      (l10n) => l10n.backgroundMonitorNoteKept,
    ];

    /// The one sentence about the background, and no other.
    void expectNote(AppLocalizations l10n, String wanted) {
      for (final note in notes) {
        final text = note(l10n);
        expect(find.text(text), text == wanted ? findsOneWidget : findsNothing);
      }
    }

    testWidgets('without one there is a sentence and no switch', (
      tester,
    ) async {
      final state = ValueNotifier(BackgroundState.unsupported);
      addTearDown(state.dispose);
      for (final section in [
        SettingsSection.monitor,
        SettingsSection.discord,
      ]) {
        final l10n = await show(
          tester,
          FakeWindow(),
          page: SettingsPage(
            key: ValueKey(section),
            initialSection: section,
            background: (state: state, choose: ({required on}) async => true),
          ),
        );
        expectNote(l10n, l10n.backgroundIosNote);
        expect(find.text(l10n.backgroundKeep), findsNothing);
      }
    });

    testWidgets('the switch follows what holds, and says what is in the way', (
      tester,
    ) async {
      final state = ValueNotifier(BackgroundState.off);
      addTearDown(state.dispose);
      final chosen = <bool>[];
      var allowed = false;
      final l10n = await show(
        tester,
        FakeWindow(),
        page: SettingsPage(
          initialSection: SettingsSection.monitor,
          background: (
            state: state,
            choose: ({required on}) async {
              chosen.add(on);
              if (on && !allowed) return false;
              state.value = on ? BackgroundState.on : BackgroundState.off;
              return true;
            },
          ),
        ),
      );
      expectNote(l10n, l10n.backgroundMonitorNote);
      expect(find.text(l10n.backgroundKeepTip), findsOneWidget);

      // Turned down: it stays off and says why.
      await tapOn(tester, find.text(l10n.backgroundKeep));
      expect(chosen, [true]);
      expect(find.text(l10n.backgroundDenied), findsOneWidget);
      expectNote(l10n, l10n.backgroundMonitorNote);

      allowed = true;
      await tapOn(tester, find.text(l10n.settingsNotificationsAllow));
      expect(chosen, [true, true]);
      expect(find.text(l10n.backgroundDenied), findsNothing);
      expectNote(l10n, l10n.backgroundMonitorNoteKept);

      // Taken away later.
      for (final (trouble, text) in [
        (BackgroundState.blocked, l10n.backgroundBlocked),
        (BackgroundState.restricted, l10n.backgroundRestricted),
        (BackgroundState.refused, l10n.backgroundRefused),
      ]) {
        state.value = trouble;
        await tester.pumpAndSettle();
        expect(find.text(text), findsOneWidget);
        expectNote(l10n, l10n.backgroundMonitorNote);
        expect(
          find.text(l10n.settingsNotificationsAllow),
          trouble == BackgroundState.blocked ? findsOneWidget : findsNothing,
        );
      }

      state.value = BackgroundState.on;
      await tester.pumpAndSettle();
      await tapOn(tester, find.text(l10n.backgroundKeep));
      expect(chosen.last, isFalse);
      expect(state.value, BackgroundState.off);
    });
  });

  testWidgets('the sound can be heard where the app can play it', (
    tester,
  ) async {
    var played = 0;
    final l10n = await show(
      tester,
      FakeWindow(),
      page: SettingsPage(
        initialSection: SettingsSection.monitor,
        onTestSound: () => played++,
      ),
    );
    await tapOn(tester, find.text(l10n.settingsMonitorSoundTest));
    expect(played, 1);
  });
}
