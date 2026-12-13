#!/usr/bin/env bash
# Regenerates the bundled emoji sets, lib/locales/emoji_set.dart and
# lib/locales/default_emoji_set_locale.dart.
#
# Usage:
#   ./generate_all_locales.sh              regenerate every dataset (all locales change)
#   ./generate_all_locales.sh da fi        regenerate only these datasets
#   ./generate_all_locales.sh --index-only regenerate only the export and switch files
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

outputDir="../lib/locales"
outputFile="$outputDir/default_emoji_set_locale.dart"
exportFile="$outputDir/emoji_set.dart"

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
    "ko Korean"
    "nb NorwegianBokmal"
    "nl Dutch"
    "nn NorwegianNynorsk"
    "pl Polish"
    "pt Portuguese"
    "ru Russian"
    "sv Swedish"
    "zh Chinese"
)

regenerateAll=true
selected=()
if [[ $# -gt 0 ]]; then
    regenerateAll=false
    if [[ "$1" == "--index-only" ]]; then
        shift
        if [[ $# -gt 0 ]]; then
            echo "--index-only takes no locale arguments" >&2
            exit 2
        fi
    else
        selected=("$@")
    fi
fi

for code in "${selected[@]+"${selected[@]}"}"; do
    known=false
    for locale in "${locales[@]}"; do
        if [[ "${locale%% *}" == "$code" ]]; then
            known=true
        fi
    done
    if [[ "$known" == false ]]; then
        echo "Unknown locale '$code'. Add it to the locales list first." >&2
        exit 2
    fi
done

shouldGenerate() {
    local code="$1"
    if [[ "$regenerateAll" == true ]]; then
        return 0
    fi
    for wanted in "${selected[@]+"${selected[@]}"}"; do
        if [[ "$wanted" == "$code" ]]; then
            return 0
        fi
    done
    return 1
}

tmpDir="$(mktemp -d)"
trap 'rm -rf "$tmpDir"' EXIT
tmpExports="$tmpDir/emoji_set.dart"
tmpSwitch="$tmpDir/default_emoji_set_locale.dart"

echo "Generating locales"
echo "====================="

for locale in "${locales[@]}"; do
    IFS=" " read -r code lang <<<"$locale" # Split the locale string into code and language
    if shouldGenerate "$code"; then
        echo "$lang - $code"
        # Errors stay visible; set -e stops before any index file is replaced.
        ./create_emoji_set.sh "$code" "$lang" >/dev/null
    fi
    echo "export 'package:emoji_picker_flutter/locales/emoji_set_$code.dart';" >>"$tmpExports"
done

# Create the default emoji set locale file
cat >"$tmpSwitch" <<'DART'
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
    IFS=" " read -r code lang <<<"$locale"
    echo "    case '$code':" >>"$tmpSwitch"
    echo "      return emojiSet$lang;" >>"$tmpSwitch"
done

echo "    case 'no':" >>"$tmpSwitch"
echo "      return emojiSetNorwegianBokmal;" >>"$tmpSwitch"

# Default case
echo "    default:" >>"$tmpSwitch"
echo "      return emojiSetEnglish;" >>"$tmpSwitch"
echo "  }" >>"$tmpSwitch"
echo "}" >>"$tmpSwitch"
cat >>"$tmpSwitch" <<'DART'

/// Renamed to [getEmojiSetFromAllLocales].
@Deprecated('Use getEmojiSetFromAllLocales instead.')
List<CategoryEmoji> getDefaultEmojiLocale(Locale locale) =>
    getEmojiSetFromAllLocales(locale);
DART

mv "$tmpExports" "$exportFile"
mv "$tmpSwitch" "$outputFile"
dart format "$exportFile" "$outputFile" >/dev/null

echo "====================="
echo "Locales generated"
