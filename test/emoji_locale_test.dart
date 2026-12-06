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
}
