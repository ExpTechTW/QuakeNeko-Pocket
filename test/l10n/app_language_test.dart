import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

const _hant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
const _hans = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
const _hantHk = Locale.fromSubtags(
  languageCode: 'zh',
  scriptCode: 'Hant',
  countryCode: 'HK',
);
const _hansTw = Locale.fromSubtags(
  languageCode: 'zh',
  scriptCode: 'Hans',
  countryCode: 'TW',
);

void main() {
  group('the device preference picks the language', () {
    const cases = <(List<Locale>, AppLanguage)>[
      ([Locale('zh')], AppLanguage.zhCN),
      ([_hans], AppLanguage.zhCN),
      ([Locale('zh', 'CN')], AppLanguage.zhCN),
      ([Locale('zh', 'SG')], AppLanguage.zhCN),
      ([_hant], AppLanguage.zhTW),
      ([_hantHk], AppLanguage.zhTW),
      ([Locale('zh', 'TW')], AppLanguage.zhTW),
      ([Locale('zh', 'HK')], AppLanguage.zhTW),
      ([Locale('zh', 'MO')], AppLanguage.zhTW),
      // The script says how to write; the region only where the phone is.
      ([_hansTw], AppLanguage.zhCN),
      ([Locale('en', 'GB')], AppLanguage.en),
      ([Locale('ja', 'JP')], AppLanguage.ja),
      ([Locale('ko', 'KR')], AppLanguage.ko),
      ([Locale('fr', 'FR'), _hantHk, Locale('en')], AppLanguage.zhTW),
      ([Locale('fr', 'FR')], AppLanguage.en),
      ([], AppLanguage.en),
    ];
    for (final (preferred, expected) in cases) {
      test('$preferred → ${expected.tag}', () {
        expect(AppLanguage.resolve(preferred), expected.locale);
      });
    }
    test('no preference at all → en', () {
      expect(AppLanguage.resolve(null), AppLanguage.en.locale);
    });
  });

  test('a stored tag round-trips and an unknown one is null', () {
    for (final language in AppLanguage.values) {
      expect(AppLanguage.fromTag(language.tag), language);
    }
    expect(AppLanguage.fromTag('fr'), isNull);
    expect(AppLanguage.fromTag(null), isNull);
  });

  // The app's text and Material's own have to be the same language: a page in
  // Traditional Chinese with Simplified dialog buttons is what a bare `zh`
  // would give.
  const expected = {
    AppLanguage.zhTW: ('設定', '時間範圍 ÷2', '選取時間'),
    AppLanguage.zhCN: ('设置', '时间范围 ÷2', '选择时间'),
    AppLanguage.en: ('Settings', 'Half the time span', 'Select time'),
    AppLanguage.ja: ('設定', '表示時間を半分に', '時間の選択'),
    AppLanguage.ko: ('설정', '시간 범위 절반', '시간 선택'),
  };
  for (final language in AppLanguage.values) {
    testWidgets('${language.tag} loads its own strings', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: language.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLanguage.locales,
          localeListResolutionCallback: AppLanguage.resolve,
          home: Builder(
            builder: (context) {
              final l10n = AppLocalizations.of(context);
              return Column(
                children: [
                  Text('app ${l10n.actionSettings}'),
                  Text('override ${l10n.waveZoomIn}'),
                  Text(
                    'material '
                    '${MaterialLocalizations.of(context).timePickerDialHelpText}',
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pump();
      final (app, override, material) = expected[language]!;
      expect(find.text('app $app'), findsOneWidget);
      expect(find.text('override $override'), findsOneWidget);
      expect(find.text('material $material'), findsOneWidget);
    });
  }
}
