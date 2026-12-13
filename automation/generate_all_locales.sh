#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

outputDir="../lib/locales"
outputFile="$outputDir/default_emoji_set_locale.dart"

echo "Generating all locales"
>"$outputDir/emoji_set.dart"
echo "====================="

locales=(
    "da Danish"
    "de German"
    "en English"
    "es Spanish"
    "fi Finnish"
    "fr France"
    "hi Hindi"
    "is Icelandic"
    "it Italian"
    "ja Japanese"
    "nb NorwegianBokmal"
    "nl Dutch"
    "nn NorwegianNynorsk"
    "pl Polish"
    "pt Portuguese"
    "ru Russian"
    "sv Swedish"
    "zh Chinese"
)

for locale in "${locales[@]}"; do
    IFS=" " read code lang <<<"$locale" # Split the locale string into code and language
    echo "$lang - $code"
    ./create_emoji_set.sh "$code" "$lang" >/dev/null 2>&1
    echo "export 'package:emoji_picker_flutter/locales/emoji_set_$code.dart';" >>"$outputDir/emoji_set.dart"
done

# Create the default emoji set locale file
cat >"$outputFile" <<'DART'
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
DART

# Dynamically add case statements
for locale in "${locales[@]}"; do
    IFS=" " read code lang <<<"$locale" # Split the locale string into code and language
    emojiSetVar="emojiSet$lang"
    echo "    case '$code':" >>"$outputFile"
    echo "      return $emojiSetVar;" >>"$outputFile"
done

echo "    case 'no':" >>"$outputFile"
echo "      return emojiSetNorwegianBokmal;" >>"$outputFile"

# Default case
echo "    default:" >>"$outputFile"
echo "      return emojiSetEnglish;" >>"$outputFile"
echo "  }" >>"$outputFile"
echo "}" >>"$outputFile"
cat >>"$outputFile" <<'DART'

/// Renamed to [getEmojiSetFromAllLocales].
@Deprecated('Use getEmojiSetFromAllLocales instead.')
List<CategoryEmoji> getDefaultEmojiLocale(Locale locale) =>
    getEmojiSetFromAllLocales(locale);
DART

echo "====================="
echo "All locales generated"
