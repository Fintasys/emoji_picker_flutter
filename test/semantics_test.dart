import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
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
    VoidCallback? onBackspacePressed,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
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
      isSemantics(label: 'Backspace', isButton: true, hasTapAction: true),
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

  testWidgets('labels can be customized', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpPicker(
      tester,
      config: const Config(
        backspaceButtonLabel: 'Löschen',
        searchButtonTooltip: 'Suchen',
        categoryViewConfig: CategoryViewConfig(
          categoryLabels: CategoryLabels(flags: 'Flaggen'),
        ),
        searchViewConfig: SearchViewConfig(backButtonTooltip: 'Zurück'),
      ),
    );

    expect(find.bySemanticsLabel('Löschen'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Flaggen\n')), findsOneWidget);

    await tester.tap(find.byTooltip('Suchen'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Zurück'), findsOneWidget);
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
