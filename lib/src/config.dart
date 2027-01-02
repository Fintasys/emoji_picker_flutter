import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:material_ui/material_ui.dart';

/// Number of skin tone icons
const kSkinToneCount = 6;

/// Config for customizations
class Config {
  /// Constructor
  const Config({
    this.height = 256,
    this.checkPlatformCompatibility = true,
    this.emojiSet = getEnglishEmojiSet,
    Locale? locale,
    this.emojiTextStyle,
    this.customBackspaceIcon,
    this.customSearchIcon,
    this.backspaceButtonLabel,
    this.searchButtonTooltip,
    this.viewOrderConfig = const ViewOrderConfig(),
    this.emojiViewConfig = const EmojiViewConfig(),
    this.skinToneConfig = const SkinToneConfig(),
    this.categoryViewConfig = const CategoryViewConfig(),
    this.bottomActionBarConfig = const BottomActionBarConfig(),
    this.searchViewConfig = const SearchViewConfig(),
  }) : locale = locale ?? const Locale('en'),
       isLocaleSet = locale != null;

  /// Max Height of the Emoji's view
  /// If explicitly set to null, the emoji view will not be constrained by
  /// height
  final double? height;

  /// Verify that emoji glyph is supported by the platform (Android only)
  final bool checkPlatformCompatibility;

  /// Returns the emoji set (and with it the search keywords) for [locale].
  ///
  /// Defaults to [getEnglishEmojiSet], which always returns
  /// [emojiSetEnglish]. Pass [getEmojiSetFromAllLocales] to use all locales
  /// bundled with the package. To keep the app small, provide your own
  /// function that returns only the sets you need: locales that are not
  /// referenced anywhere are tree-shaken from release builds.
  /// If set to null, [emojiSetEnglish] is used.
  final List<CategoryEmoji> Function(Locale locale)? emojiSet;

  /// Locale passed to [emojiSet] to choose the language of the emoji set,
  /// which affects the emoji search results. Defaults to English.
  ///
  /// Has no effect on the emoji set with the default [getEnglishEmojiSet]. Pass
  /// [getEmojiSetFromAllLocales] or your own function to use it.
  ///
  /// If set, it is also the language of the default
  /// [CategoryViewConfig.categoryLabels]. Otherwise they use the language of
  /// the app.
  final Locale locale;

  /// Whether [locale] was passed to the constructor, as opposed to being the
  /// default
  final bool isLocaleSet;

  /// Custom emoji text style to apply to emoji characters in the grid
  ///
  /// If you define a custom fontFamily or use GoogleFonts to set this property
  /// you can consider to set [checkPlatformCompatibility] to false. It will
  /// improve initalization performance and prevent technically supported glyphs
  /// from being filtered out.
  ///
  /// This has priority over [EmojiViewConfig.emojiSizeMax] if font size is set.
  final TextStyle? emojiTextStyle;

  ///  Custom backspace icon
  final Icon? customBackspaceIcon;

  /// Custom search icon
  final Icon? customSearchIcon;

  /// Label screen readers announce for the backspace button.
  ///
  /// If null, [MaterialLocalizations.deleteButtonTooltip] is used.
  /// Not used if [customBackspaceIcon] has its own [Icon.semanticLabel].
  final String? backspaceButtonLabel;

  /// Tooltip of the search button, also announced by screen readers.
  ///
  /// If null, [MaterialLocalizations.searchFieldLabel] is used. Set it to an
  /// empty string to remove the tooltip.
  final String? searchButtonTooltip;

  /// Config the order of the views displayed in the UI
  /// (category bar, emoji view, search bar)
  final ViewOrderConfig viewOrderConfig;

  /// Emoji view config
  final EmojiViewConfig emojiViewConfig;

  /// Skin tone config
  final SkinToneConfig skinToneConfig;

  /// Category view config
  final CategoryViewConfig categoryViewConfig;

  /// Search bar config
  final BottomActionBarConfig bottomActionBarConfig;

  /// Search View config
  final SearchViewConfig searchViewConfig;

  @override
  bool operator ==(other) {
    return (other is Config) &&
        other.height == height &&
        other.viewOrderConfig == viewOrderConfig &&
        other.checkPlatformCompatibility == checkPlatformCompatibility &&
        other.emojiSet == emojiSet &&
        other.locale == locale &&
        other.isLocaleSet == isLocaleSet &&
        other.emojiTextStyle == emojiTextStyle &&
        other.customBackspaceIcon == customBackspaceIcon &&
        other.customSearchIcon == customSearchIcon &&
        other.backspaceButtonLabel == backspaceButtonLabel &&
        other.searchButtonTooltip == searchButtonTooltip &&
        other.emojiViewConfig == emojiViewConfig &&
        other.skinToneConfig == skinToneConfig &&
        other.bottomActionBarConfig == bottomActionBarConfig &&
        other.searchViewConfig == searchViewConfig;
  }

  @override
  int get hashCode =>
      (height?.hashCode ?? 0) ^
      viewOrderConfig.hashCode ^
      checkPlatformCompatibility.hashCode ^
      emojiSet.hashCode ^
      locale.hashCode ^
      isLocaleSet.hashCode ^
      (emojiTextStyle?.hashCode ?? 0) ^
      customBackspaceIcon.hashCode ^
      customSearchIcon.hashCode ^
      backspaceButtonLabel.hashCode ^
      searchButtonTooltip.hashCode ^
      categoryViewConfig.hashCode ^
      emojiViewConfig.hashCode ^
      skinToneConfig.hashCode ^
      bottomActionBarConfig.hashCode ^
      searchViewConfig.hashCode;
}
