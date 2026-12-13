import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:material_ui/material_ui.dart';

/// Default value of [Config.emojiSet]: always returns [emojiSetEnglish].
///
/// Only the English set is referenced, so the other bundled locales are
/// tree-shaken from release builds unless the app uses them elsewhere.
List<CategoryEmoji> getEnglishEmojiSet(Locale locale) => emojiSetEnglish;

/// Returns the emoji set matching [locale] from all locales bundled with the
/// package, falling back to English.
///
/// Pass it as [Config.emojiSet] to opt in to automatic localization. This
/// references every bundled locale, so all of them are compiled into the app.
/// To ship only the languages you need, write a similar function that returns
/// just those sets.
List<CategoryEmoji> getEmojiSetFromAllLocales(Locale locale) {
  switch (locale.languageCode) {
    case 'da':
      return emojiSetDanish;
    case 'de':
      return emojiSetGerman;
    case 'en':
      return emojiSetEnglish;
    case 'es':
      return emojiSetSpanish;
    case 'fi':
      return emojiSetFinnish;
    case 'fr':
      return emojiSetFrance;
    case 'hi':
      return emojiSetHindi;
    case 'is':
      return emojiSetIcelandic;
    case 'it':
      return emojiSetItalian;
    case 'ja':
      return emojiSetJapanese;
    case 'ko':
      return emojiSetKorean;
    case 'nb':
      return emojiSetNorwegianBokmal;
    case 'nl':
      return emojiSetDutch;
    case 'nn':
      return emojiSetNorwegianNynorsk;
    case 'pl':
      return emojiSetPolish;
    case 'pt':
      return emojiSetPortuguese;
    case 'ru':
      return emojiSetRussian;
    case 'sv':
      return emojiSetSwedish;
    case 'zh':
      return emojiSetChinese;
    case 'no':
      return emojiSetNorwegianBokmal;
    default:
      return emojiSetEnglish;
  }
}

/// Renamed to [getEmojiSetFromAllLocales].
@Deprecated('Use getEmojiSetFromAllLocales instead.')
List<CategoryEmoji> getDefaultEmojiLocale(Locale locale) =>
    getEmojiSetFromAllLocales(locale);
