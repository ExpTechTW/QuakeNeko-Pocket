import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';
import 'package:quakeneko_pocket/shared/files/drop_region.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../support/fake_native_files.dart';

const Offset left = Offset(100, 300);
const Offset right = Offset(700, 300);

void main() {
  final l10n = AppLocalizationsEn();
  late FakeNativeFiles native;
  final taken = <(String, List<String>)>[];
  setUp(() {
    native = FakeNativeFiles();
    taken.clear();
  });

  Future<void> show(WidgetTester tester, Widget page) => tester.pumpWidget(
    Provider<FileIntake>(
      lazy: false,
      create: (_) => FileIntake(),
      dispose: (_, intake) => intake.dispose(),
      child: MaterialApp(
        theme: qnThemeData(brightness: Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: page,
      ),
    ),
  );

  Widget region(String name, {TakeFiles? onFiles, Widget? child}) => DropRegion(
    hint: 'let go on $name',
    onFiles: onFiles ?? (paths) async => taken.add((name, paths)),
    child: child ?? const SizedBox.expand(),
  );

  testWidgets('says what letting go does, only where files are taken', (
    tester,
  ) async {
    await show(
      tester,
      Row(
        children: [
          Expanded(child: region('left')),
          const Expanded(child: ColoredBox(color: Colors.black)),
        ],
      ),
    );
    expect(await native.drag(left), isTrue);
    await tester.pump();
    expect(find.text('let go on left'), findsOneWidget);
    // The words over the page do not take the place from it.
    expect(await native.drag(left), isTrue);

    expect(await native.drag(right), isFalse);
    await tester.pump();
    expect(find.text('let go on left'), findsNothing);
    expect(await native.drop(right), isNull);

    await native.drag(left);
    await native.leave();
    await tester.pump();
    expect(find.text('let go on left'), findsNothing);
  });

  testWidgets('hands the copies over, says it reads, then deletes them', (
    tester,
  ) async {
    final read = Completer<void>();
    await show(
      tester,
      region(
        'page',
        onFiles: (paths) {
          taken.add(('page', paths));
          return read.future;
        },
      ),
    );
    final copies = copiesOf(['a.mseed', 'b.sac']);
    await native.drag(left);
    final id = await native.drop(left);
    expect(id, isNotNull);
    await tester.pump();
    expect(find.text('let go on page'), findsNothing);
    expect(find.text(l10n.filesReading), findsOneWidget);
    expect(taken, isEmpty);

    await native.received(id!, copies.folder, copies.paths);
    await tester.pump();
    expect(taken.single.$2, copies.paths);
    expect(find.text(l10n.filesReading), findsOneWidget);
    expect(Directory(copies.folder).existsSync(), isTrue);

    await tester.runAsync(() async {
      read.complete();
      for (var i = 0; i < 200 && Directory(copies.folder).existsSync(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
    });
    await tester.pump();
    expect(Directory(copies.folder).existsSync(), isFalse);
    expect(find.text(l10n.filesReading), findsNothing);
  });

  testWidgets('the topmost region under the finger wins', (tester) async {
    await show(
      tester,
      region(
        'page',
        child: Row(
          children: [
            Expanded(child: region('inner')),
            const Expanded(child: SizedBox.expand()),
          ],
        ),
      ),
    );
    final copies = copiesOf(['a.xml']);
    await native.received(
      (await native.drop(left))!,
      copies.folder,
      copies.paths,
    );
    await native.received(
      (await native.drop(right))!,
      copies.folder,
      copies.paths,
    );
    await tester.pump();
    expect([for (final (name, _) in taken) name], ['inner', 'page']);
  });

  testWidgets('a region that takes nothing leaves it to the one around it', (
    tester,
  ) async {
    await show(
      tester,
      region(
        'page',
        child: const DropRegion(
          hint: 'nothing',
          onFiles: null,
          child: SizedBox.expand(),
        ),
      ),
    );
    await native.drag(left);
    await tester.pump();
    expect(find.text('let go on page'), findsOneWidget);
    expect(find.text('nothing'), findsNothing);
  });

  testWidgets('a page or a dialog over it takes the place', (tester) async {
    await show(tester, region('page'));
    final context = tester.element(find.byType(DropRegion));
    final navigator = Navigator.of(context);
    unawaited(
      navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold())),
    );
    await tester.pumpAndSettle();
    expect(await native.drag(left), isFalse);
    expect(await native.drop(left), isNull);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(await native.drag(left), isTrue);

    unawaited(
      showQnModal<void>(context, builder: (_, _) => const Text('a question')),
    );
    await tester.pumpAndSettle();
    expect(await native.drag(left), isFalse);
  });

  testWidgets('what could not be read or taken is told for a moment', (
    tester,
  ) async {
    Exception? refusal;
    await show(
      tester,
      region(
        'page',
        onFiles: (paths) async {
          taken.add(('page', paths));
          if (refusal case final refusal?) throw refusal;
        },
      ),
    );
    Future<void> gone() async {
      expect(find.text(l10n.filesReading), findsNothing);
      await tester.pump(PageNote.time);
      expect(find.byType(PageNote), findsNothing);
    }

    var copies = copiesOf(['a.mseed']);
    await native.received(
      (await native.drop(left))!,
      copies.folder,
      copies.paths,
      unread: [
        {'name': 'b.mseed', 'why': 'not downloaded'},
        {'name': 'waves', 'why': '', 'folder': true},
      ],
    );
    await tester.pump();
    expect(taken.single.$2, copies.paths);
    expect(find.textContaining('not downloaded'), findsOneWidget);
    expect(
      find.textContaining(l10n.intakeFolderUnreadable(name: 'waves')),
      findsOneWidget,
    );
    await gone();

    await native.failed((await native.drop(left))!, 'too_much');
    await tester.pump();
    expect(
      find.text(l10n.intakeTooMuch(files: '5000', megabytes: '512')),
      findsOneWidget,
    );
    await gone();

    await native.failed((await native.drop(left))!, 'failed', 'disk full');
    await tester.pump();
    expect(find.text(l10n.intakeFailed(error: 'disk full')), findsOneWidget);
    await gone();

    refusal = const EngineCommandException('the engine is closed');
    copies = copiesOf(['c.mseed']);
    await native.received(
      (await native.drop(left))!,
      copies.folder,
      copies.paths,
    );
    await tester.pump();
    expect(find.text('the engine is closed'), findsOneWidget);
    await gone();
    expect(taken, hasLength(2));
  });

  testWidgets('files that hold nothing to read are no reason for words', (
    tester,
  ) async {
    await show(tester, region('page'));
    // A dragged text on Android is a drag without a file.
    await native.received((await native.drop(left))!, '/nowhere', const []);
    await tester.pump();
    expect(taken, isEmpty);
    expect(find.byType(PageNote), findsNothing);
  });

  testWidgets('they still go where they were dropped when the page is left', (
    tester,
  ) async {
    await show(tester, region('page'));
    final id = (await native.drop(left))!;
    await show(tester, const SizedBox.expand());
    final copies = copiesOf(['a.mseed']);
    await native.received(id, copies.folder, copies.paths);
    await tester.pump();
    expect(taken.single.$2, copies.paths);
    expect(tester.takeException(), isNull);
  });
}
