import 'dart:convert'; // Required for decoding JSON data.
import 'package:flutter/material.dart'; // Imports the core Flutter material library.
import 'package:flutter/services.dart'; // Needed to access platform services like the asset bundle.

// A class that manages the app's localization by loading and providing translations.
// It extends ChangeNotifier so that it can notify listening widgets when the language changes.
class JsonLocalizations extends ChangeNotifier {
  // A private variable to store the current language code (e.g., 'en', 'es').
  // It defaults to English ('en').
  String _currentLangCode = 'en';

  // A map to hold all the translation data loaded from the JSON file.
  // The structure will be like: {'en': {'welcome': 'Welcome'}, 'es': {'welcome': 'Bienvenido'}}
  Map<String, dynamic> _allTranslations = {};

  // A public getter to safely access the current language code from outside the class.
  String get currentLangCode => _currentLangCode;

  // Asynchronously loads the main language JSON file from the assets.
  // This should be called once when the application starts.
  Future<void> loadJson() async {
    // Use rootBundle to load the string content of the specified asset file.
    final jsonString =
    await rootBundle.loadString('assets/lang/language.json');

    // Decode the JSON string into a Dart Map.
    _allTranslations = json.decode(jsonString);

    // Notify any widgets that are listening to this provider.
    // This is generally not essential here but is good practice if loading could change state.
    notifyListeners();
  }

  // Sets the current language of the application.
  void setLanguage(String langCode) {
    // If the selected language is already the current one, do nothing.
    if (_currentLangCode == langCode) return;

    // Update the internal language code.
    _currentLangCode = langCode;

    // Notify all listening widgets that the state has changed.
    // This will cause widgets using the 't' function to rebuild with the new language.
    notifyListeners();
  }

  // The primary translation function. It takes a key and returns the translated string.
  String t(String key) {
    // Look up the map for the current language, then look up the key within that map.
    // If _allTranslations['en'] doesn't exist, or if the key isn't found, it returns null.
    // The null-coalescing operator '??' then provides the original key as a fallback value.
    // This prevents the app from crashing if a translation is missing.
    return _allTranslations[_currentLangCode]?[key] ?? key;
  }
}
