import 'package:flutter/material.dart';
import 'app_themes.dart'; // Imports the enum and ThemeData definitions.

// A class that manages the application's current theme.
// It extends ChangeNotifier to notify listening widgets whenever the theme changes.
class ThemeNotifier extends ChangeNotifier {
  // A private variable that holds the current theme state.
  // It is initialized to the default character-based theme.
  AppTheme _currentTheme = AppTheme.defaultTheme;

  // A public getter to allow widgets to read the current theme enum value.
  AppTheme get currentTheme => _currentTheme;

  // A public getter that returns the appropriate ThemeData object based on the current theme.
  // The MaterialApp widget will use this to style the entire app.
  ThemeData get themeData {
    switch (_currentTheme) {
      case AppTheme.light:
        return AppThemes.lightTheme; // Return the light theme configuration.
      case AppTheme.dark:
        return AppThemes.darkTheme; // Return the dark theme configuration.
      case AppTheme.defaultTheme:
      default: // The default case handles defaultTheme and any other potential (but undefined) values.
        return AppThemes.defaultTheme; // Return the default character-based theme configuration.
    }
  }

  // A public method to change the current theme.
  void setTheme(AppTheme theme) {
    // Update the internal state to the new theme.
    _currentTheme = theme;
    // Notify all listening widgets that the theme has changed, so they can rebuild.
    notifyListeners();
  }
}
