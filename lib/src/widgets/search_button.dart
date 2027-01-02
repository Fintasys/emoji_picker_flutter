import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:emoji_picker_flutter/src/widgets/material_localizations_or_default.dart';
import 'package:material_ui/material_ui.dart';

/// Search Button Widget
class SearchButton extends StatelessWidget {
  /// Constructor
  const SearchButton(
    this.config,
    this.showSearchView,
    this.buttonIconColor, {
    super.key,
  });

  /// Config
  final Config config;

  /// Show search view callback
  final VoidCallback showSearchView;

  /// Button icon color
  final Color buttonIconColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: showSearchView,
      tooltip:
          config.searchButtonTooltip ??
          materialLocalizationsOrDefault(context).searchFieldLabel,
      icon:
          config.customSearchIcon ?? Icon(Icons.search, color: buttonIconColor),
    );
  }
}
