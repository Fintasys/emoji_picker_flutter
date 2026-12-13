import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:emoji_picker_flutter/src/emoji_picker_internal_utils.dart';
import 'package:material_ui/material_ui.dart';

/// Emoji Regex
/// Keycap Sequence '((\u0023|\u002a|[\u0030-\u0039])\ufe0f\u20e3){1}'
/// Issue: https://github.com/flutter/flutter/issues/36062
const EmojiRegex =
    r'((\u0023|\u002a|[\u0030-\u0039])\ufe0f\u20e3){1}|\p{Emoji}|\u200D|\uFE0F';

/// Helper class that provides extended usage
class EmojiPickerUtils {
  /// Singleton Constructor
  factory EmojiPickerUtils() {
    return _singleton;
  }

  EmojiPickerUtils._internal();

  static final EmojiPickerUtils _singleton = EmojiPickerUtils._internal();
  static final RegExp _whitespaceRegExp = RegExp(r'\s+');
  static final RegExp _wordCharRegExp = RegExp(
    r'[\p{L}\p{M}\p{N}]',
    unicode: true,
  );
  static final Map<String, List<String>> _englishKeywords = {
    for (final category in emojiSetEnglish)
      for (final emoji in category.emoji)
        _glyphKey(emoji.emoji): emoji.keywords,
  };

  static String _glyphKey(String glyph) =>
      glyph.replaceAll('\uFE0F', '').replaceAll('\uFE0E', '');
  RegExp? _emojiRegExp;

  /// Returns list of recently used emoji from cache
  Future<List<RecentEmoji>> getRecentEmojis() =>
      Future.value(EmojiPickerInternalUtils().getRecentEmojis());

  /// Filters out emojis not supported on the platform
  Future<List<CategoryEmoji>> filterUnsupported(List<CategoryEmoji> data) =>
      Future.value(EmojiPickerInternalUtils().filterUnsupported(data));

  /// Search the supplied emoji set by keyword prefixes or an exact glyph.
  ///
  /// Each search term matches the start of a keyword or of any word inside
  /// one, so "andorra" finds the keyword "flag: Andorra" and "emirates" finds
  /// "flag: United Arab Emirates".
  ///
  /// When [includeEnglishKeywords] is true, English keywords are searched
  /// alongside the supplied keywords for the same glyph. Returned emojis keep
  /// the supplied names and skin-tone metadata. English matching never adds
  /// glyphs absent from [emojiSet].
  Future<List<Emoji>> searchEmoji(
    String search,
    List<CategoryEmoji> emojiSet, {
    bool checkPlatformCompatibility = true,
    bool includeEnglishKeywords = false,
  }) async {
    final keywordSet = search
        .split(_whitespaceRegExp)
        .where((e) => e.isNotEmpty)
        .map((e) => e.toLowerCase())
        .toSet();
    if (keywordSet.isEmpty) return [];

    // Always use the current input. A singleton cache of the first search set
    // leaks keywords across locale changes and unrelated/custom pickers.
    // Platform compatibility is already cached per glyph by internal utils.
    final data = emojiSet.where((e) => e.category != Category.RECENT).toList();
    final available = checkPlatformCompatibility
        ? await EmojiPickerInternalUtils().filterUnsupported(data)
        : data;
    final candidates = <String, Emoji>{};
    for (final category in available) {
      for (final emoji in category.emoji) {
        candidates.putIfAbsent(emoji.emoji, () => emoji);
      }
    }

    return candidates.values.where((emoji) {
      if (emoji.emoji == search.trim()) return true;
      final keywords = <String>{
        ...emoji.keywords.map((e) => e.toLowerCase()),
        if (includeEnglishKeywords)
          ...?_englishKeywords[_glyphKey(emoji.emoji)]?.map(
            (e) => e.toLowerCase(),
          ),
      };
      return keywordSet.every(
        (query) => keywords.any((keyword) => _startsWord(keyword, query)),
      );
    }).toList();
  }

  /// Whether [query] starts [keyword] or starts a word inside it, i.e. follows
  /// a character that is not a letter, combining mark or digit.
  ///
  /// Runs on every keyword for every keystroke, so it avoids allocating:
  /// only the character before each occurrence of [query] is checked.
  static bool _startsWord(String keyword, String query) {
    if (keyword.startsWith(query)) return true;
    for (
      var i = keyword.indexOf(query, 1);
      i != -1;
      i = keyword.indexOf(query, i + 1)
    ) {
      var start = i - 1;
      final unit = keyword.codeUnitAt(start);
      // Step back over a surrogate pair so the regex sees the whole character.
      if (unit >= 0xDC00 && unit <= 0xDFFF && start > 0) start--;
      if (!_wordCharRegExp.hasMatch(keyword.substring(start, i))) return true;
    }
    return false;
  }

  /// Add an emoji to recently used list or increase its counter
  Future<void> addEmojiToRecentlyUsed({
    required GlobalKey<EmojiPickerState> key,
    required Emoji emoji,
    Config config = const Config(),
  }) async {
    return EmojiPickerInternalUtils()
        .addEmojiToRecentlyUsed(emoji: emoji, config: config)
        .then(
          (recentEmojiList) =>
              key.currentState?.updateRecentEmoji(recentEmojiList),
        );
  }

  /// Produce a list of spans to adjust style for emoji characters.
  /// Spans enclosing emojis will have [parentStyle] combined with [emojiStyle].
  /// Other spans will not have an explicit style (this method does not set
  /// [parentStyle] to the whole text.
  List<InlineSpan> setEmojiTextStyle(
    String text, {
    required TextStyle emojiStyle,
    TextStyle? parentStyle,
  }) {
    final composedEmojiStyle = (parentStyle ?? const TextStyle())
        .merge(DefaultEmojiTextStyle)
        .merge(emojiStyle);

    final spans = <TextSpan>[];
    final matches = getEmojiRegex().allMatches(text).toList();
    var cursor = 0;
    for (final match in matches) {
      if (cursor != match.start) {
        // Non emoji text + following emoji
        spans
          ..add(
            TextSpan(
              text: text.substring(cursor, match.start),
              style: parentStyle,
            ),
          )
          ..add(
            TextSpan(
              text: text.substring(match.start, match.end),
              style: composedEmojiStyle,
            ),
          );
      } else {
        if (spans.isEmpty) {
          // Create new span if no previous emoji TextSpan exists
          spans.add(
            TextSpan(
              text: text.substring(match.start, match.end),
              style: composedEmojiStyle,
            ),
          );
        } else {
          // Update last span if current text is still emoji
          final lastIndex = spans.length - 1;
          final lastText = spans[lastIndex].text ?? '';
          final currentText = text.substring(match.start, match.end);
          spans[lastIndex] = TextSpan(
            text: '$lastText$currentText',
            style: composedEmojiStyle,
          );
        }
      }
      // Update cursor
      cursor = match.end;
    }
    // Add remaining text
    if (cursor != text.length) {
      spans.add(
        TextSpan(text: text.substring(cursor, text.length), style: parentStyle),
      );
    }
    return spans;
  }

  /// Applies skin tone to given emoji
  ///
  /// Any existing skin tone modifier is stripped first, so re-applying a tone
  /// to an already toned glyph produces a valid single-modifier sequence
  /// instead of an invalid double-modifier one (e.g. 👋🏻🏽).
  Emoji applySkinTone(Emoji emoji, String color) {
    final runes = removeSkinTone(emoji).emoji.runes.toList();
    if (runes.isEmpty) {
      return emoji;
    }
    // The tone modifier has to immediately follow the base code point, so the
    // base is one rune - not two UTF-16 code units, which would also swallow a
    // variation selector for bases outside the BMP. The modifier implies emoji
    // presentation, so a selector right after the base is dropped rather than
    // carried along (✌️ + 🏽 is 270C 1F3FD, not 270C FE0F 1F3FD).
    final restIndex = runes.length > 1 && runes[1] == 0xFE0F ? 2 : 1;
    final result = <int>[
      // Base emoji without gender, presentation selector, etc.
      runes.first,
      // Skin tone
      ...color.runes,
      // The rest of the emoji (gender, etc.) again
      ...runes.skip(restIndex),
    ];
    return emoji.copyWith(emoji: String.fromCharCodes(result));
  }

  /// Removes any skin tone modifier from the given emoji
  Emoji removeSkinTone(Emoji emoji) =>
      EmojiPickerInternalUtils().removeSkinTone(emoji);

  /// Returns the emoji that should be displayed (and selected) in the grid,
  /// recents and search results.
  ///
  /// When [skinToneConfig] remembers a tone and [rememberedSkinTone] is set,
  /// the toned glyph is returned; otherwise the original emoji is returned
  /// unchanged. The result keeps [Emoji.hasSkinTone] intact so the indicator
  /// and long-press picker keep working on the cell.
  Emoji applyDisplaySkinTone(
    Emoji emoji,
    SkinToneConfig skinToneConfig,
    String? rememberedSkinTone,
  ) {
    if (!skinToneConfig.enabled ||
        !skinToneConfig.rememberSkinTone ||
        rememberedSkinTone == null ||
        !emoji.hasSkinTone) {
      return emoji;
    }
    return applySkinTone(emoji, rememberedSkinTone);
  }

  /// Returns the skin tone modifier contained in [emoji], or `null` when the
  /// emoji carries no skin tone.
  String? extractSkinTone(Emoji emoji) {
    for (final tone in SkinTone.values) {
      if (emoji.emoji.contains(tone)) {
        return tone;
      }
    }
    return null;
  }

  /// Returns the last remembered skin tone modifier, or `null` if none.
  Future<String?> getRememberedSkinTone() =>
      EmojiPickerInternalUtils().getRememberedSkinTone();

  /// Persists the remembered skin tone modifier. Passing `null` clears it.
  Future<void> setRememberedSkinTone(String? skinTone) =>
      EmojiPickerInternalUtils().setRememberedSkinTone(skinTone);

  /// Clears the list of recent emojis
  Future<void> clearRecentEmojis({
    required GlobalKey<EmojiPickerState> key,
  }) async {
    return await EmojiPickerInternalUtils()
        .clearRecentEmojisInLocalStorage()
        .then((_) => key.currentState?.updateRecentEmoji([], refresh: true));
  }

  /// Returns the emoji regex
  /// Based on https://unicode.org/reports/tr51/
  RegExp getEmojiRegex() {
    return _emojiRegExp ??= RegExp(EmojiRegex, unicode: true);
  }
}
