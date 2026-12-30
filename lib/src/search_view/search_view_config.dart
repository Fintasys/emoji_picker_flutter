import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:material_ui/material_ui.dart';

/// Callback function for custom search view
typedef SearchViewBuilder = Widget Function(
  Config config,
  EmojiViewState state,
  VoidCallback showEmojiView,
);

/// Search view Config
class SearchViewConfig {
  /// Constructor
  const SearchViewConfig({
    this.backgroundColor = const Color(0xFFEBEFF2),
    this.buttonIconColor = Colors.black26,
    this.inputTextStyle,
    this.hintText = 'Search',
    this.hintTextStyle,
    this.backButtonTooltip,
    this.customSearchView,
    this.includeEnglishKeywords = false,
  });

  /// Background color of search bar
  final Color backgroundColor;

  /// Icon color of hide search view button
  final Color buttonIconColor;

  /// Inpit text style
  final TextStyle? inputTextStyle;

  /// Custom hint text
  final String? hintText;

  /// Custom hint text style
  final TextStyle? hintTextStyle;

  /// Tooltip of the hide search view button, also announced by screen readers.
  ///
  /// If null, [MaterialLocalizations.backButtonTooltip] is used. Set it to an
  /// empty string to remove the tooltip.
  final String? backButtonTooltip;

  /// Search English keywords alongside the selected locale's keywords.
  ///
  /// Disabled by default to preserve locale-only search. This is also used by
  /// custom views extending [SearchViewState] and its input-change handler.
  final bool includeEnglishKeywords;

  /// Custom search bar
  /// Hot reload is not supported
  final SearchViewBuilder? customSearchView;

  @override
  bool operator ==(other) {
    return (other is SearchViewConfig) &&
        other.backgroundColor == backgroundColor &&
        other.buttonIconColor == buttonIconColor &&
        other.hintText == hintText &&
        other.hintTextStyle == hintTextStyle &&
        other.backButtonTooltip == backButtonTooltip &&
        other.inputTextStyle == inputTextStyle &&
        other.includeEnglishKeywords == includeEnglishKeywords;
  }

  @override
  int get hashCode =>
      backgroundColor.hashCode ^
      buttonIconColor.hashCode ^
      hintText.hashCode ^
      hintTextStyle.hashCode ^
      backButtonTooltip.hashCode ^
      inputTextStyle.hashCode ^
      includeEnglishKeywords.hashCode;
}
