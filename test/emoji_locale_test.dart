import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:emoji_picker_flutter/locales/default_emoji_set_locale.dart'
    show getDefaultEmojiLocale;
import 'package:material_ui/material_ui.dart';
import 'package:test/test.dart';

void main() {
  test('Config defaults to the English emoji set for any locale', () {
    const config = Config(locale: Locale('de'));
    expect(config.emojiSet, same(getEnglishEmojiSet));
    expect(config.emojiSet!(config.locale), same(emojiSetEnglish));
  });

  test('getEmojiSetFromAllLocales picks the bundled set for the locale', () {
    expect(getEmojiSetFromAllLocales(const Locale('de')), same(emojiSetGerman));
    expect(
      getEmojiSetFromAllLocales(const Locale('pt', 'BR')),
      same(emojiSetPortuguese),
    );
    expect(
      getEmojiSetFromAllLocales(const Locale('zz')),
      same(emojiSetEnglish),
    );
  });

  test('deprecated getDefaultEmojiLocale still works', () {
    // ignore: deprecated_member_use_from_same_package
    expect(getDefaultEmojiLocale(const Locale('ja')), same(emojiSetJapanese));
  });

  const words = {
    'da': 'hjerte',
    'fi': 'sydän',
    'is': 'hjarta',
    'ko': '하트',
    'nb': 'hjerte',
    'nn': 'hjarte',
    'pl': 'serce',
    'sv': 'hjärta',
  };
  for (final entry in words.entries) {
    test('${entry.key} preserves the template and has localized keywords', () {
      final data = getEmojiSetFromAllLocales(Locale(entry.key));
      expect(
        data.map((c) => c.category),
        defaultEmojiSet.map((c) => c.category),
      );
      for (var i = 0; i < data.length; i++) {
        expect(
          data[i].emoji.map((e) => e.emoji),
          defaultEmojiSet[i].emoji.map((e) => e.emoji),
        );
        expect(
          data[i].emoji.map((e) => e.hasSkinTone),
          defaultEmojiSet[i].emoji.map((e) => e.hasSkinTone),
        );
      }
      final all = data.expand((c) => c.emoji);
      expect(
        all.firstWhere((e) => e.emoji == '❤️').keywords,
        contains(entry.value),
      );
      expect(
        all.every(
          (e) =>
              e.name.isNotEmpty &&
              !e.name.contains('↑↑↑') &&
              !e.name.contains('∅∅∅'),
        ),
        isTrue,
      );
    });
  }
  test('no aliases Bokmål and unsupported languages still use English', () {
    expect(
      getEmojiSetFromAllLocales(const Locale('no')),
      same(emojiSetNorwegianBokmal),
    );
    expect(
      getEmojiSetFromAllLocales(const Locale('zz')),
      same(emojiSetEnglish),
    );
    expect(
      getEmojiSetFromAllLocales(const Locale('pt', 'BR')),
      same(emojiSetPortuguese),
    );
  });
}
