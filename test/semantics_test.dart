import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:emoji_picker_flutter/src/category_view/default_category_labels.dart';
import 'package:emoji_picker_flutter/src/emoji_picker_internal_utils.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    EmojiPickerInternalUtils.resetCaches();
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpPicker(
    WidgetTester tester, {
    Config config = const Config(),
    Locale? locale,
    VoidCallback? onBackspacePressed,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: kMaterialSupportedLanguages.map(Locale.new),
        home: Scaffold(
          body: EmojiPicker(
            config: config,
            onBackspacePressed: onBackspacePressed,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('buttons and category tabs are labeled', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(tester);

    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(find.byTooltip('Search'), findsOneWidget);
    expect(
      tester.getSemantics(find.byIcon(Icons.backspace)),
      isSemantics(label: 'Delete', isButton: true, hasTapAction: true),
    );
    for (final label in [
      'Recent',
      'Smileys & People',
      'Animals & Nature',
      'Food & Drink',
      'Activities',
      'Travel & Places',
      'Objects',
      'Symbols',
      'Flags',
    ]) {
      expect(find.bySemanticsLabel(RegExp('^$label\n')), findsOneWidget);
    }

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(find.byTooltip('Back'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('labels follow the language of the app', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(tester, locale: const Locale('de'));

    expect(find.bySemanticsLabel('Löschen'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Flaggen\n')), findsOneWidget);

    await tester.tap(find.byTooltip('Suchen'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Zurück'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('category tabs prefer Config.locale if it is set', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(tester, config: const Config(locale: Locale('ja')));
    expect(find.bySemanticsLabel(RegExp('^旗\n')), findsOneWidget);

    await pumpPicker(
      tester,
      config: const Config(locale: Locale('ja')),
      locale: const Locale('de'),
    );
    expect(find.bySemanticsLabel(RegExp('^旗\n')), findsOneWidget);

    await pumpPicker(
      tester,
      config: const Config(locale: Locale('en')),
      locale: const Locale('de'),
    );
    expect(find.bySemanticsLabel(RegExp('^Flags\n')), findsOneWidget);

    await pumpPicker(tester, locale: const Locale('de'));
    expect(find.bySemanticsLabel(RegExp('^Flaggen\n')), findsOneWidget);
    handle.dispose();
  });

  test('Config.locale defaults to English', () {
    expect(const Config().locale, const Locale('en'));
    expect(const Config().isLocaleSet, isFalse);
    expect(const Config(locale: Locale('en')).isLocaleSet, isTrue);
  });

  test('every bundled language has a label for each category', () {
    final english = getDefaultCategoryLabels(const Locale('en'));
    for (final language in [
      'da',
      'de',
      'en',
      'es',
      'fi',
      'fr',
      'hi',
      'is',
      'it',
      'ja',
      'ko',
      'nb',
      'nl',
      'nn',
      'pl',
      'pt',
      'ru',
      'sv',
      'zh',
    ]) {
      final labels = getDefaultCategoryLabels(Locale(language));
      expect(labels.keys, containsAll(Category.values), reason: language);
      if (language != 'en') {
        expect(labels, isNot(same(english)), reason: language);
      }
    }
    expect(
      getDefaultCategoryLabels(const Locale('no')),
      same(getDefaultCategoryLabels(const Locale('nb'))),
    );
    expect(getDefaultCategoryLabels(const Locale('xx')), same(english));
    expect(getDefaultCategoryLabels(null), same(english));
  });

  testWidgets('labels can be customized', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(
      tester,
      config: const Config(
        backspaceButtonLabel: 'Remove',
        searchButtonTooltip: 'Find',
        categoryViewConfig: CategoryViewConfig(
          categoryLabels: CategoryLabels(flags: 'Countries'),
        ),
        searchViewConfig: SearchViewConfig(backButtonTooltip: ''),
      ),
    );

    expect(find.bySemanticsLabel('Remove'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Countries\n')), findsOneWidget);
    // Labels that are not set keep their default
    expect(find.bySemanticsLabel(RegExp('^Objects\n')), findsOneWidget);

    await tester.tap(find.byTooltip('Find'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byTooltip('Back'), findsNothing);
    handle.dispose();
  });

  testWidgets('label of a custom backspace icon takes precedence', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(
      tester,
      config: const Config(
        customBackspaceIcon: Icon(Icons.clear, semanticLabel: 'Delete'),
      ),
    );

    expect(
      tester.getSemantics(find.byIcon(Icons.clear)),
      isSemantics(label: 'Delete', isButton: true),
    );
    handle.dispose();
  });

  testWidgets('holding backspace keeps deleting', (tester) async {
    var calls = 0;
    await pumpPicker(tester, onBackspacePressed: () => calls++);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byIcon(Icons.backspace)),
    );
    await tester.pump(kLongPressTimeout);
    await tester.pump(const Duration(seconds: 1));
    await gesture.up();
    await tester.pump();

    expect(calls, greaterThan(1));
  });
}
