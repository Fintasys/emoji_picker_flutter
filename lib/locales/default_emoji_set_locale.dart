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
    case 'de':
      return emojiSetGerman;
    case 'en':
      return emojiSetEnglish;
    case 'es':
      return emojiSetSpanish;
    case 'fr':
      return emojiSetFrance;
    case 'hi':
      return emojiSetHindi;
    case 'it':
      return emojiSetItalian;
    case 'ja':
      return emojiSetJapanese;
    case 'nl':
      return emojiSetDutch;
    case 'pt':
      return emojiSetPortuguese;
    case 'ru':
      return emojiSetRussian;
    case 'zh':
      return emojiSetChinese;
    case 'da':
      return emojiSetDanish;
    case 'fi':
      return emojiSetFinnish;
    case 'is':
      return emojiSetIcelandic;
    case 'nb':
      return emojiSetNorwegianBokmal;
    case 'nn':
      return emojiSetNorwegianNynorsk;
    case 'no':
      return emojiSetNorwegianBokmal;
    case 'pl':
      return emojiSetPolish;
    case 'sv':
      return emojiSetSwedish;
    default:
      return emojiSetEnglish;
  }
}

/// Renamed to [getEmojiSetFromAllLocales].
@Deprecated('Use getEmojiSetFromAllLocales instead.')
List<CategoryEmoji> getDefaultEmojiLocale(Locale locale) =>
    getEmojiSetFromAllLocales(locale);
