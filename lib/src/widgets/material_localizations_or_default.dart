import 'package:material_ui/material_ui.dart';

/// Returns the [MaterialLocalizations] of the app, or the English defaults if
/// it has none, e.g. because it is not based on [MaterialApp]
MaterialLocalizations materialLocalizationsOrDefault(BuildContext context) =>
    Localizations.of<MaterialLocalizations>(context, MaterialLocalizations) ??
    const DefaultMaterialLocalizations();
