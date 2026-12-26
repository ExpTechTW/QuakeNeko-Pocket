/// What the review desk's widget tests share.
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';

import '../../support/window_harness.dart';

/// Runs [body] on every screen of [testSizes], in English and in Chinese.
void testOnScreens(
  String description,
  Future<void> Function(WidgetTester tester, Size size, AppLanguage language)
  body,
) {
  for (final (name, size) in testSizes) {
    for (final language in const [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets(
        '$description, $name ${language.name}',
        (tester) => body(tester, size, language),
      );
    }
  }
}

/// One event of a desk.
Map<String, Object?> deskEvent(
  int number, {
  bool dirty = false,
  Map<String, Object?> more = const {},
}) => {'id': 'e$number', 'number': number, 'dirty': dirty, ...more};

/// The desk's workspace: [events], the current one first by default.
EngineNotice deskNotice(
  List<Map<String, Object?>> events, {
  String? current,
  Map<String, Object?> more = const {},
}) => EngineNotice(
  type: 'event',
  data: {
    'event': {
      'current_id': current ?? events.first['id'],
      'events': events,
      ...more,
    },
  },
);

/// The event commands [window] was sent.
List<Object?> eventCommands(FakeWindow window) => [
  for (final (name, args) in window.engine.calls)
    if (name == 'event_command') args['cmd'],
];

/// Sends [notice] and draws what it changed.
Future<void> say(
  WidgetTester tester,
  FakeWindow window,
  EngineNotice notice,
) async {
  window.engine.addNotice(notice);
  await pumpWork(tester);
}

/// Draws until what was started has answered: a fake engine answers over a few
/// turns of the event loop. Not `pumpAndSettle`, which never ends beside a
/// spinner.
Future<void> pumpWork(WidgetTester tester) async {
  for (var i = 0; i < 4; i += 1) {
    await tester.pump(const Duration(milliseconds: 1));
  }
}

/// The report of 2026-12-14: stations of one source failed, and another source
/// gave one of them.
const Map<String, Object?> fallbackReport = {
  'requested': 41,
  'loaded': 27,
  'via_fallback': 1,
  'missing': 14,
  'stations': [
    {
      'station': {'net': 'TW', 'sta': 'NACB'},
      'attempts': [
        {
          'source_id': 'exptech-studio-fdsn',
          'source_name': 'ExpTech Studio (FDSN)',
          'outcome': 'http',
          'status': 500,
          'detail': 'Internal error',
        },
        {
          'source_id': 'earthscope-tw-fdsn',
          'source_name': 'EarthScope (FDSN)',
          'outcome': 'ok',
          'status': null,
          'detail': '',
        },
      ],
      'loaded_from': 'EarthScope (FDSN)',
    },
    {
      'station': {'net': 'TW', 'sta': 'YULB'},
      'attempts': [
        {
          'source_id': 'exptech-studio-fdsn',
          'source_name': 'ExpTech Studio (FDSN)',
          'outcome': 'no_data',
          'status': 204,
          'detail': '',
        },
        {
          'source_id': 'earthscope-tw-fdsn',
          'source_name': '',
          'outcome': 'timeout',
          'status': null,
          'detail': 'transport error: timeout: global',
        },
      ],
      'loaded_from': null,
    },
  ],
};
