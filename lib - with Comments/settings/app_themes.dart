import 'package:flutter/material.dart';import 'color_theme.dart'; // Imports the color definitions for all themes.

// An enumeration to represent the available themes in the app.
// Using an enum prevents typos and makes theme switching more robust.
enum AppTheme {
  defaultTheme, // The default, character-based theme.
  light,        // The global light theme.
  dark,         // The global dark theme.
}

// A class that holds all theme-related configurations and helper methods.
class AppThemes {
  /// Core Themes for ThemeNotifier

  // Defines the 'default' theme.
  // This theme's colors are based on the specific bot being viewed.
  // It defaults to the colors of the first bot in the list.
  static final ThemeData defaultTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: DefaultThemeColors.botThemes[0].background,
    appBarTheme: AppBarTheme(
      backgroundColor: DefaultThemeColors.botThemes[0].appBar,
      elevation: 0,
      foregroundColor: DefaultThemeColors.pureBlack,
      centerTitle: true,
    ),
    iconTheme: const IconThemeData(color: DefaultThemeColors.darkGray),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: DefaultThemeColors.pureBlack),
    ),
    useMaterial3: true,
  );

  // Defines the 'light' theme for the entire application.
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: LightThemeColors.mainBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: LightThemeColors.appBarBackground,
      foregroundColor: LightThemeColors.appBarText,
      elevation: 0,
      centerTitle: true,
    ),
    iconTheme: const IconThemeData(color: LightThemeColors.appBarIcon),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: LightThemeColors.primaryText),
      bodyMedium: TextStyle(color: LightThemeColors.primaryText),
      bodySmall: TextStyle(color: LightThemeColors.primaryText),
    ),
    cardColor: LightThemeColors.cardBackground,
    useMaterial3: true,
  );

  // Defines the 'dark' theme for the entire application.
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: DarkThemeColors.mainBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: DarkThemeColors.appBarBackground,
      foregroundColor: DarkThemeColors.appBarText,
      elevation: 0,
      centerTitle: true,
    ),
    iconTheme: const IconThemeData(color: DarkThemeColors.appBarIcon),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: DarkThemeColors.primaryText),
      bodyMedium: TextStyle(color: DarkThemeColors.primaryText),
      bodySmall: TextStyle(color: DarkThemeColors.primaryText),
    ),
    cardColor: DarkThemeColors.cardBackground,
    useMaterial3: true,
  );

  /// Helper function to get the specific color set for a bot by its index.
  /// This is used for the 'defaultTheme' to style the chat screen differently for each bot.
  static BotTheme botColors(int botIndex) {
    // Returns the BotTheme object from the predefined list in DefaultThemeColors.
    return DefaultThemeColors.botThemes[botIndex];
  }

  /// Helper function to return a consistent BotTheme color structure
  /// for the global Light and Dark themes. This can be used by widgets
  /// that need direct access to bubble colors, etc.
  static BotTheme themeColors(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return BotTheme(
          appBar: LightThemeColors.appBarBackground,
          background: LightThemeColors.mainBackground,
          cardBackground: LightThemeColors.cardBackground,
          cardCircleBg: LightThemeColors.cardCircleBg,
          userBubble: LightThemeColors.myBubble,
          aiBubble: LightThemeColors.aiBubble,
        );
      case AppTheme.dark:
        return BotTheme(
          appBar: DarkThemeColors.appBarBackground,
          background: DarkThemeColors.mainBackground,
          cardBackground: DarkThemeColors.cardBackground,
          cardCircleBg: DarkThemeColors.cardCircleBg,
          userBubble: DarkThemeColors.myBubble,
          aiBubble: DarkThemeColors.aiBubble,
        );
      case AppTheme.defaultTheme:
      default:
      // As a fallback, return the colors for the very first bot.
        return DefaultThemeColors.botThemes[0];
    }
  }
}
