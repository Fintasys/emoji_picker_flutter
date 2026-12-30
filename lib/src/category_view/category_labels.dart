import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';

/// Class used to define the label screen readers announce for each [Category]
///
/// The labels default to English. Provide your own to localize them.
class CategoryLabels {
  /// Constructor
  const CategoryLabels({
    this.recent = 'Recent',
    this.smileys = 'Smileys & People',
    this.animals = 'Animals & Nature',
    this.foods = 'Food & Drink',
    this.activities = 'Activities',
    this.travel = 'Travel & Places',
    this.objects = 'Objects',
    this.symbols = 'Symbols',
    this.flags = 'Flags',
  });

  /// Label for [Category.RECENT]
  final String recent;

  /// Label for [Category.SMILEYS]
  final String smileys;

  /// Label for [Category.ANIMALS]
  final String animals;

  /// Label for [Category.FOODS]
  final String foods;

  /// Label for [Category.ACTIVITIES]
  final String activities;

  /// Label for [Category.TRAVEL]
  final String travel;

  /// Label for [Category.OBJECTS]
  final String objects;

  /// Label for [Category.SYMBOLS]
  final String symbols;

  /// Label for [Category.FLAGS]
  final String flags;

  @override
  bool operator ==(other) {
    return (other is CategoryLabels) &&
        other.recent == recent &&
        other.smileys == smileys &&
        other.animals == animals &&
        other.foods == foods &&
        other.activities == activities &&
        other.travel == travel &&
        other.objects == objects &&
        other.symbols == symbols &&
        other.flags == flags;
  }

  @override
  int get hashCode => Object.hash(
    recent,
    smileys,
    animals,
    foods,
    activities,
    travel,
    objects,
    symbols,
    flags,
  );
}
