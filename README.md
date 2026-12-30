<p  align="center">
<a  href="https://github.com/fintasys"><img  src="https://img.shields.io/badge/platform-flutter-blue.svg"  alt="platform flutter"></a>
<a  href="https://github.com/fintasys/emoji_picker_flutter/actions"><img  src="https://github.com/fintasys/emoji_picker_flutter/workflows/emoji_picker_flutter/badge.svg"  alt="build"></a>
<a  href="https://github.com/fintasys/emoji_picker_flutter"><img  src="https://img.shields.io/github/stars/fintasys/emoji_picker_flutter.svg?style=flat&logo=github&colorB=deeppink&label=stars"  alt="Star on Github"></a>
<a  href="https://opensource.org/licenses/BSD-2-Clause"><img  src="https://img.shields.io/badge/License-BSD%202--Clause-orange.svg"  alt="License: BSD-2-Clause"></a>
</p>

# emoji_picker_flutter

Yet another Emoji Picker for Flutter 🤩

<img  src="https://user-images.githubusercontent.com/11667234/182385843-01f24231-2bbb-4bd6-b8ae-e2058be8be3f.png">

## Key features

- Lightweight Package
- Fast Loading
- Null-safety
- Completely customizable
- Material Design and Cupertino mode
- Emojis that cannot be displayed are filtered out (Android Only)
- Optional recently used emoji tab
- Skin Tone Support
- Custom-Font Support
- Search Option
- Localization (supporting 8 Languages)

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://www.buymeacoffee.com/fintasys)

## Getting Started

```dart

import 'package:flutter/foundation.dart' as foundation;

EmojiPicker(
    onEmojiSelected: (Category category, Emoji emoji) {
        // Do something when emoji is tapped (optional)
    },
    onBackspacePressed: () {
        // Do something when the user taps the backspace button (optional)
        // Set it to null to hide the Backspace-Button
    },
    textEditingController: textEditingController, // pass here the same [TextEditingController] that is connected to your input field, usually a [TextFormField]
    controller: emojiPickerController, // (Optional) Allows you to control and maintain state of category tabs
    config: Config(
        height: 256, // Set `null` to unconstrain emoji picker
        bgColor: const Color(0xFFF2F2F2),
        checkPlatformCompatibility: true,
        emojiViewConfig: EmojiViewConfig(
        // Issue: https://github.com/flutter/flutter/issues/28894
        emojiSizeMax: 28 *
        (foundation.defaultTargetPlatform == TargetPlatform.iOS
            ?  1.20
            :  1.0),
        ),
        viewOrderConfig: const ViewOrderConfig(
            top: EmojiPickerItem.categoryBar,
            middle: EmojiPickerItem.emojiView,
            bottom: EmojiPickerItem.searchBar,
        ),
        skinToneConfig: const SkinToneConfig(),
        categoryViewConfig: const CategoryViewConfig(),
        bottomActionBarConfig: const BottomActionBarConfig(),
        searchViewConfig: const SearchViewConfig(),
    ),
)

```

## Examples

All examples can be found [here](https://github.com/Fintasys/emoji_picker_flutter/tree/master/example/lib)

1. Default

   <img src="https://raw.githubusercontent.com/Fintasys/emoji_picker_flutter/version-2.0/screenshot/example_custom_font_android.png" width="300">

2. Custom Font (Display all emoji correctly in the style of the font, additional ~15mb e.g. with Google Fonts) - Might causes performance issues on iOS (see [issue 205](https://github.com/Fintasys/emoji_picker_flutter/issues/205))

   <img src="https://raw.githubusercontent.com/Fintasys/emoji_picker_flutter/version-2.0/screenshot/example_custom_font_android_2.png" width="300">

3. WhatsApp like customization

   <img src="https://raw.githubusercontent.com/Fintasys/emoji_picker_flutter/version-2.0/screenshot/example_whatsapp_emoji_view.png" width="300"> <img src="https://raw.githubusercontent.com/Fintasys/emoji_picker_flutter/version-2.0/screenshot/example_whatsapp_search_view.png" width="300">

\*All screenshots from Android. iOS displays by default most emoji correctly.

## Config

| property                   | description                                                                                                                                     | default                       |
| -------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------- |
| height                     | Height of Emoji Picker (set to `null` to make widget unconstrained)                                                                             | 256                           |
| viewOrderConfig            | The exact order in which category view, emoji view and bottom bar appear                                                                        | const ViewOrderConfig()       |
| checkPlatformCompatibility | Whether to filter out glyphs that platform cannot render with the default font (Android).                                                       | true                          |
| emojiSet                   | Function returning the emoji set for `locale`. Use `getEmojiSetFromAllLocales` for all languages (see Localization).                            | getEnglishEmojiSet            |
| emojiTextStyle             | Text style to apply to individual emoji icons. Can be used to define custom emoji font either with GoogleFonts library or bundled with the app. | null                          |
| customBackspaceIcon        | Custom Icon for Backspace button                                                                                                                | null                          |
| customSearchIcon           | Custom Icon for Search button                                                                                                                   | null                          |
| backspaceButtonLabel       | Label screen readers announce for the Backspace button                                                                                          | null (app language)           |
| searchButtonTooltip        | Tooltip of the Search button, also announced by screen readers                                                                                  | null (app language)           |
| emojiViewConfig            | Emoji view config                                                                                                                               | const EmojiViewConfig()       |
| skinToneConfig             | Skin tone config                                                                                                                                | const SkinToneConfig          |
| categoryViewConfig         | Category view config                                                                                                                            | const CategoryViewConfig      |
| bottomActionBarConfig      | Bottom action bar config                                                                                                                        | const BottomActionBarConfig() |
| searchViewConfig           | Search View config                                                                                                                              | const SearchViewConfig        |

## Emoji View Config

| property                  | description                                                                                           | default                                                                                                |
| ------------------------- | ----------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| columns                   | Number of emojis per row                                                                              | 7                                                                                                      |
| emojiSizeMax              | Width and height the emoji will be maximal displayed                                                  | 32.0                                                                                                   |
| backgroundColor           | The background color of the emoji view                                                                | const Color(0xFFEBEFF2)                                                                                |
| verticalSpacing           | Vertical spacing between emojis                                                                       | 0                                                                                                      |
| horizontalSpacing         | Horizontal spacing between emojis                                                                     | 0                                                                                                      |
| gridPadding               | The padding of GridView                                                                               | EdgeInsets.zero                                                                                        |
| recentsLimit              | Limit of recently used emoji that will be saved                                                       | 28                                                                                                     |
| replaceEmojiOnLimitExceed | Replace latest emoji on recents list on limit exceed                                                  | false                                                                                                  |
| noRecents                 | A widget (usually [Text]) to be displayed if no recent emojis to display. Needs to be `const` Widget! | Text('No Recents', style: TextStyle(fontSize: 20, color: Colors.black26), textAlign: TextAlign.center) |
| loadingIndicator          | A widget to display while emoji picker is initializing. Needs to be `const` Widget!                   | SizedBox.shrink()                                                                                      |
| buttonMode                | Choose between Material and Cupertino button style                                                    | ButtonMode.MATERIAL                                                                                    |

## SkinTone Config

| property              | description                                                          | default      |
| --------------------- | -------------------------------------------------------------------- | ------------ |
| enabled               | Enable feature to select a skin tone of certain emoji's              | true         |
| dialogBackgroundColor | The background color of the skin tone dialog                         | Colors.white |
| indicatorColor        | Color of the small triangle next to multiple skin tone emoji         | Colors.grey  |
| rememberSkinTone      | Remember the last selected skin tone and re-apply it as the default  | false        |

### Remembering a chosen skin tone

By default the grid, recents and search render the base (default) glyph. Set
`rememberSkinTone: true` to have the picker persist the last tone chosen via the
long-press picker (stored in `SharedPreferences`) and re-apply it as the default
for every skin-tone-capable emoji on the next launch. Selecting the base
(no-tone) glyph clears the remembered tone.

```dart
SkinToneConfig(
  rememberSkinTone: true,
),
```

## Category View Config

| property                 | description                                                                                                | default                     |
| ------------------------ | ---------------------------------------------------------------------------------------------------------- | --------------------------- |
| tabBarHeight             | Height of category tab bar                                                                                 | 46.0                        |
| tabIndicatorAnimDuration | Duration of tab indicator to animate to next category                                                      | Duration(milliseconds: 300) |
| initCategory             | The initial Category that will be selected                                                                 | Category.RECENT             |
| recentTabBehavior        | Show extra tab with recently / popular used emoji                                                          | RecentTabBehavior.RECENT    |
| extraTab                 | Add extra tab to category tab bar for backspace or search button                                           | CategoryExtraTab.NONE       |
| backgroundColor          | Background color of category tab bar                                                                       | const Color(0xFFEBEFF2)     |
| indicatorColor           | The color of the category indicator                                                                        | Colors.blue                 |
| iconColor                | The color of the category icons                                                                            | Colors.grey                 |
| iconColorSelected        | The color of the category icon when selected                                                               | Colors.blue                 |
| backspaceColor           | The color of the backspace icon button                                                                     | Colors.blue                 |
| categoryIcons            | Determines the icon to display for each Category. You can change icons by setting them in the constructor. | CategoryIcons()             |
| categoryLabels           | Labels screen readers announce for each Category                                                           | CategoryLabels()            |
| customCategoryView       | Customize the category widget                                                                              | null                        |

## Bottom Action Bar Config

| property              | description                                  | default      |
| --------------------- | -------------------------------------------- | ------------ |
| showBackspaceButton   | Show backspace button in bottom action bar   | true         |
| showSearchViewButton  | Show search-view button in bottom action bar | true         |
| backgroundColor       | Background color of bottom action bar        | Colors.blue  |
| buttonIconColor       | Icon color of buttons                        | Colors.white |
| inputTextStyle        | Custom TextStyle of TextField for input text | null         |
| hintTextStyle         | Custom TextStyle of TextField for hint       | null         |
| customBottomActionBar | Customize the bottom action bar widget       | null         |

## Search View Config

| property          | description                           | default                 |
| ----------------- | ------------------------------------- | ----------------------- |
| backgroundColor   | Background color of search view       | const Color(0xFFEBEFF2) |
| buttonColor       | Fill color of hide search view button | Colors.transparent      |
| buttonIconColor   | Icon color of hide search view button | Colors.black26          |
| hintText          | Custom hint text                      | 'Search'                |
| backButtonTooltip | Tooltip of hide search view button    | null (app language)     |
| customSearchView  | Customize search view widget          | null                    |

## Backspace-Button

Backspace button is enabled by default on the bottom action bar. If you prefer to have the backspace button inside the category tab bar, you can enable it inside the `CategoryViewConfig` and then `extraTab` to `CategoryExtraTab.BACKSPACE`.
You can listen to the Backspace tap event by registering a callback inside `onBackspacePressed: () { }`. This will make it easier for your user to remove an added Emoji without showing the keyboard. Check out the example for more details about usage.

Bottom Backspace Button

<img src="https://github.com/Fintasys/emoji_picker_flutter/blob/version-2.0/screenshot/backspace_bottom.png?raw=true" width="300">

Top Backspace Button

<img src="https://user-images.githubusercontent.com/11667234/182386154-b4b2435f-3a85-454d-a671-f857e5a1c7bd.png" width="300">

## Custom view

The appearance is completely customizable by setting `customWidget` property. If properties in Config are not enough you can inherit from `EmojiPickerView` (recommended but not necessary) to make further adjustments.

```dart

class CustomView extends EmojiPickerView {
  CustomView(Config config, EmojiViewState state, VoidCallback showSearchBar,
      {super.key})
      : super(
          config,
          state,
          showSearchBar,
        );

  @override
  _CustomViewState createState() => _CustomViewState();
}

class _CustomViewState extends State<CustomView> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    // Access widget.config, widget.state and widget.showSearchBar
    return Container();
  }
}



EmojiPicker(
    onEmojiSelected: (category, emoji) {/* ...*/},
    config: Config(/* ...*/),
    customWidget: (config, state, showSearchView) => CustomView(
        config,
        state,
        showSearchView,
    ),
)

```

Each component can also be completely customized individually:

- `SearchViewConfig` -> `customSearchView`

- `CategoryViewConfig` -> `customCategoryView`

- `BottomActionBarConfig` -> `customBottomActionBar`

## Localization

The package bundles the following languages: da, de, en, es, fi, fr, hi, is, it, ja, ko, nb, nl, nn, pl, pt, ru, sv, zh. Norwegian Bokmål also accepts `no` as an alias for `nb`.

By default the EmojiPicker only uses the English emoji set (`getEnglishEmojiSet`), so only English is compiled into your app. To pick the language from `locale` automatically, opt in to all bundled languages with `getEmojiSetFromAllLocales`:

```dart
Config(
    locale: const Locale("ja"),
    emojiSet: getEmojiSetFromAllLocales,
)
```

`getEmojiSetFromAllLocales` references every bundled language, so all of them end up in your app (about 2 MB). To keep the app small, provide your own function that returns only the languages you need. Emoji sets that are not referenced anywhere are tree-shaken from release builds (English is always included, since the picker falls back to it):

```dart
EmojiPicker(
    config: Config(
         locale: const Locale("ja"),
         emojiSet: _getEmojiLocale,
    ),
)

List<CategoryEmoji> _getEmojiLocale(Locale locale) {
  switch (locale.languageCode) {
    case "ja":
      return emojiSetJapanese;
    case "de":
      return emojiSetGerman;
    default:
      return emojiSetEnglish;
  }
}
```

To support additional languages, generate or translate an emoji set file (see `lib/locales`) and return it from your `emojiSet` function as shown above. See `automation/README.md` for reproducible generation from pinned Unicode CLDR data.

Example for using `/automation/create_emoji_set.sh` for generating translation in terminal (requires Python 3 and the Dart SDK):

1. Fork the repository and open the directory from your terminal
2. Run command below

```
cd automation && ./create_emoji_set.sh pt Portuguese
```

To bundle a new language with the package, also add it to the `locales` list in `automation/generate_all_locales.sh` and run `./generate_all_locales.sh --index-only`.

Feel free to create an issue if you think a specific language should be supported by default.

If you prefer to use the old EmojiSet (version 3 and below), you can return `defaultEmojiSet`.

### Labels for screen readers

The buttons and category tabs have translated labels:

- Buttons use the texts of `MaterialLocalizations`, so they follow the locale of your app, not `Config.locale`. Add `GlobalMaterialLocalizations.delegates` from `material_ui` and your `supportedLocales` to your `MaterialApp` to get them translated.
- Category tabs use `Config.locale`, or the locale of your app if `Config.locale` is English (the default). They are translated to all languages listed above, and use English for any other language.

You can replace each text. Set a tooltip to an empty string to remove it:

```dart
Config(
  backspaceButtonLabel: 'Remove last emoji',
  searchButtonTooltip: 'Search emoji',
  categoryViewConfig: const CategoryViewConfig(
    categoryLabels: CategoryLabels(smileys: 'Faces'),
  ),
  searchViewConfig: const SearchViewConfig(
    backButtonTooltip: 'Back to all emoji',
  ),
)
```

## EmojiPickerController

The `EmojiPickerController` provides programmatic control over the emoji picker's category selection. This is particularly useful when you need to:

- Persist the selected category across widget rebuilds (e.g., theme changes)
- Change the category programmatically
- Listen to category changes
- Synchronize category state with other parts of your app

### Basic Usage

```dart
// Create a controller
final controller = EmojiPickerController();

// Or with an initial category
final controller = EmojiPickerController(initialCategory: Category.SMILEYS);

// Use with EmojiPicker
EmojiPicker(
  controller: controller,
  textEditingController: textController,
  config: Config(
    // ... your config
  ),
)

// Change category programmatically
controller.setCategory(Category.ANIMALS);

// Listen to category changes
controller.addListener(() {
  print('Category changed to: ${controller.currentCategory.name}');
});

// Don't forget to dispose
controller.dispose();
```

See a full controller usage example in [here](https://github.com/Fintasys/emoji_picker_flutter/blob/master/example/lib/main_controller_example.dart).

## Extended usage with EmojiPickerUtils

Find usage example [here](https://github.com/Fintasys/emoji_picker_flutter/blob/master/example/lib/main_key.dart)

```dart

// Get recently used emoji
final recentEmojis = await EmojiPickerUtils().getRecentEmojis();

// Search for related emoticons based on keywords
final filterEmojiEntities = await EmojiPickerUtils().searchEmoji("face", defaultEmojiSet);

// Add an emoji to recently used list or increase its counter
final newRecentEmojis = await EmojiPickerUtils().addEmojiToRecentlyUsed(key: key, emoji: emoji);
// Important: Needs same key instance of type GlobalKey<EmojiPickerState> here and for the EmojiPicker-Widget in order to work properly

// Highlight emojis with custom style spans
final textSpans = EmojiPickerUtils().setEmojiTextStyle('text', emojiStyle: style);

// Clear list of recent Emojis
EmojiPickerUtils().clearRecentEmojis(key: key);

```

### Search in the selected language and English

English keywords can optionally be searched alongside the selected locale:

```dart
Config(
  locale: const Locale('de'),
  emojiSet: getEmojiSetFromAllLocales, // or your own function returning emojiSetGerman
  searchViewConfig: const SearchViewConfig(includeEnglishKeywords: true),
)
```

For example, `Herz` and `heart` both find heart emojis in German. Results keep
localized metadata and are limited to the active emoji set, including custom
sets and platform compatibility filtering. The option defaults to `false`.
Custom search views extending `SearchViewState` use it through
`onTextInputChanged`. For direct calls, pass `includeEnglishKeywords: true` to
`EmojiPickerUtils().searchEmoji`.

## Feel free to contribute to this package!! 🙇‍♂️

Always happy if anyone wants to help to improve this package!

## If you need any features

Please open an issue so that we can discuss your feature request 🙏

---

<center>Made with 💙 in Tokyo</center>
