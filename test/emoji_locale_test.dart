import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:test/test.dart';

void main() {
  test('Config defaults to the English emoji set for any locale', () {
    const config = Config(locale: Locale('de'));
    expect(config.emojiSet, same(getEnglishEmojiLocale));
    expect(config.emojiSet!(config.locale), same(emojiSetEnglish));
  });

  test('getDefaultEmojiLocale picks the bundled set for the locale', () {
    expect(getDefaultEmojiLocale(const Locale('de')), same(emojiSetGerman));
    expect(
      getDefaultEmojiLocale(const Locale('pt', 'BR')),
      same(emojiSetPortuguese),
    );
    expect(getDefaultEmojiLocale(const Locale('zz')), same(emojiSetEnglish));
  });
}
