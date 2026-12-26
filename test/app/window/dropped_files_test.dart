import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/app.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/response_import_dialog.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';

import '../../core/engine/fake_engine_hub.dart';
import '../../support/fake_map.dart';
import '../../support/fake_native_files.dart';
import '../../support/fake_settings.dart';

const Offset middle = Offset(420, 200);
const String channel = 'TW.NACB..BHZ';

void main() {
  final l10n = AppLocalizationsEn();
  late FakeNativeFiles native;
  late FakeEngineHub hub;
  late GoRouter router;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// The app with its review desk open, over a fake engine.
  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    useFakeMap();
    native = FakeNativeFiles();
    hub = FakeEngineHub();
    final engine = FakeSettings(hub.live)..put('general', {'locale': 'en'});
    router = createRouter();
    addTearDown(router.dispose);
    final settings = SettingsStore.inMemory();
    await settings.setString(SettingKeys.language, 'chosen');
    await tester.pumpWidget(
      QnpApp(
        router: router,
        deps: SharedDeps(
          settings: settings,
          engine: const EngineInfo(bridgeVersion: '1', engineVersion: '2'),
          hub: hub,
          time: EngineTimeSource(),
        ),
      ),
    );
    engine.notify();
    await settle(tester);
    expect(await native.drag(middle), isFalse, reason: 'the monitor wall');
    final button = find.text(l10n.liveShellOpenReview).hitTestable();
    if (button.evaluate().isEmpty) {
      await tester.tap(find.byIcon(Icons.more_horiz).hitTestable().first);
      await settle(tester);
    }
    await tester.tap(find.text(l10n.liveShellOpenReview).hitTestable().first);
    await settle(tester);
    expect(router.state.uri.path, AppRoutes.desk);
  }

  Future<void> through(WidgetTester tester, String location) async {
    router.push<void>(location).ignore();
    await settle(tester);
  }

  testWidgets('each page takes files as its window on the desktop does', (
    tester,
  ) async {
    await open(tester);
    expect(await native.drag(middle), isTrue);
    await tester.pump();
    expect(find.text(l10n.intakeDeskRelease), findsOneWidget);
    await native.leave();

    const over = WindowMode.desk;
    for (final (location, taken) in [
      (AppRoutes.helicorder(over, channel), false),
      (AppRoutes.log(over), false),
      (AppRoutes.settings(over), false),
      (AppRoutes.settings(over, SettingsSection.responses.name), true),
      (AppRoutes.analysis(over, channel), true),
      (AppRoutes.analysis(WindowMode.live, channel), true),
    ]) {
      await through(tester, location);
      expect(await native.drag(middle), taken, reason: location);
      await native.leave();
      router.pop();
      await settle(tester);
    }
    expect(await native.drag(middle), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a file dropped on the analysis is kept for its question', (
    tester,
  ) async {
    await open(tester);
    await through(tester, AppRoutes.analysis(WindowMode.desk, channel));
    final copies = copiesOf(['RESP.TW.NACB..BHZ']);
    final import = Completer<Object?>();
    hub.desk!.answers
      ..['classify_dropped_paths'] = {
        'responses': copies.paths,
        'others': <String>[],
      }
      ..['import_temporary_response_files'] = import.future;
    bool kept() => File(copies.paths.single).existsSync();
    Future<void> disk() => tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );

    final id = await native.drop(middle);
    await native.received(id!, copies.folder, copies.paths);
    await settle(tester);
    await disk();
    expect(find.byType(ResponseImportDialog), findsOneWidget);
    expect(kept(), isTrue);
    // A second drop has to wait for the answer.
    expect(await native.drag(middle), isFalse);

    // Closed while the engine reads: it goes on, and so do the files.
    await tester.tap(find.text(l10n.actionNext));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.close).hitTestable().last);
    await settle(tester);
    await disk();
    expect(find.byType(ResponseImportDialog), findsNothing);
    expect(kept(), isTrue);

    import.complete(<String, Object?>{});
    await settle(tester);
    await disk();
    await settle(tester);
    expect(kept(), isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the analysis says when no dropped file is a response', (
    tester,
  ) async {
    await open(tester);
    await through(tester, AppRoutes.analysis(WindowMode.desk, channel));
    await native.drag(middle);
    await tester.pump();
    expect(find.text(l10n.analysisDropRelease), findsOneWidget);
    hub.desk!.answers['classify_dropped_paths'] = {
      'responses': <String>[],
      'others': ['/nowhere/1/0/a.mseed'],
    };
    final id = await native.drop(middle);
    await native.received(id!, '/nowhere/1', ['/nowhere/1/0/a.mseed']);
    await settle(tester);
    expect(find.text(l10n.analysisDropNoResponse), findsOneWidget);
    expect(find.byType(ResponseImportDialog), findsNothing);
    expect(hub.desk!.lastArgs('import_mseed_paths'), isNull);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('the desk keeps the files while its page is left', (
    tester,
  ) async {
    await open(tester);
    final copies = copiesOf(['TW.xml']);
    hub.desk!.answers['classify_dropped_paths'] = {
      'responses': copies.paths,
      'others': <String>[],
    };
    final id = await native.drop(middle);
    router.go(AppRoutes.wall);
    await settle(tester);
    await native.received(id!, copies.folder, copies.paths);
    await settle(tester);
    expect(find.byType(ResponseImportDialog), findsNothing);
    router.go(AppRoutes.desk);
    await settle(tester);
    expect(find.byType(ResponseImportDialog), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    expect(File(copies.paths.single).existsSync(), isTrue);
    expect(tester.takeException(), isNull);
  });
}
