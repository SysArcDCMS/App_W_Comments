import 'package:flutter/material.dart';

// Defines all the color constants used in the Dark Theme.
class DarkThemeColors {
  // Core palette colors used across the theme.
  static const Color pureWhite = Color(0xFFFFFFFF);  static const Color pureBlack = Color(0xFF121212);
  static const Color darkGray = Color(0xFF1E1E1E);
  static const Color mediumGray = Color(0xFF383838);
  static const Color lightGray = Color(0xFFE5E5E5);
  static const Color softGray = Color(0xFFB3B3B3);
  static const Color dimGray = Color(0xFF666666);
  static const Color mediumDimGray = Color(0xFF999999);

  // Colors specific to the AppBar widget.
  static const Color appBarBackground = Color(0xFF181818);
  static const Color appBarText = pureWhite;
  static const Color appBarIcon = softGray;

  // Colors for background surfaces.
  static const Color mainBackground = pureBlack;
  static const Color chatBackground = pureBlack;
  static const Color cardBackground = darkGray;
  static const Color cardCircleBg = pureBlack;


  // Colors for various text elements.
  static const Color primaryText = lightGray;
  static const Color secondaryText = mediumDimGray;
  static const Color placeholderText = dimGray;
  static const Color nameText = lightGray;

  // Colors for the chat message bubbles.
  static const Color myBubble = mediumGray;
  static const Color myBubbleText = pureWhite;
  static const Color aiBubble = darkGray;
  static const Color aiBubbleText = lightGray;

  // Colors for icons.
  static const Color defaultIcon = softGray;
  static const Color activeIcon = lightGray;
}

// Defines all the color constants used in the Light Theme.
class LightThemeColors {
  // Core palette colors used across the theme.
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color pureBlack = Color(0xFF000000);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFCCCCCC);
  static const Color darkGray = Color(0xFF666666);
  static const Color softGray = Color(0xFF999999);
  static const Color dimGray = Color(0xFFAAAAAA);

  // Colors specific to the AppBar widget.
  static const Color appBarBackground = mediumGray;
  static const Color appBarText = pureBlack;
  static const Color appBarIcon = darkGray;

  // Colors for background surfaces.
  static const Color mainBackground = pureWhite;
  static const Color chatBackground = pureWhite;
  static const Color cardBackground = mediumGray;
  static const Color cardCircleBg = pureWhite;

  // Colors for various text elements.
  static const Color primaryText = pureBlack;
  static const Color secondaryText = softGray;
  static const Color placeholderText = dimGray;
  static const Color nameText = pureBlack;

  // Colors for the chat message bubbles.
  static const Color myBubble = mediumGray;
  static const Color myBubbleText = pureBlack;
  static const Color aiBubble = lightGray;
  static const Color aiBubbleText = pureBlack;

  // Colors for icons.
  static const Color defaultIcon = darkGray;
  static const Color activeIcon = pureBlack;
}

// A data class to hold a complete color scheme for a single bot.
// This allows each bot to have its own unique set of colors for the chat screen.
class BotTheme {
  final Color appBar;
  final Color background;
  final Color userBubble;
  final Color aiBubble;
  final Color cardBackground;
  final Color cardCircleBg;

  const BotTheme({
    required this.appBar,
    required this.background,
    required this.userBubble,
    required this.aiBubble,
    required this.cardBackground,
    required this.cardCircleBg,
  });

  // This is an empty operator overload. It doesn't do anything and can be safely removed.
  void operator [](String other) {}
}

// Defines colors and themes specific to the 'default' or character-based themes.
class DefaultThemeColors {
  // Common base colors.
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color pureBlack = Color(0xFF000000);
  static const Color darkGray = Color(0xFF666666);
  static const Color darkGreen = Color(0xFF54684A);
  static const Color lightPink = Color(0xFFFFC2CC);


  // Text colors for the default theme.
  static const Color primaryText = pureBlack;
  static const Color nameText = darkGreen;

  // Icon colors for the default theme.
  static const Color defaultIcon = darkGray;
  static const Color activeIcon = pureBlack;

  // A predefined list of 'BotTheme' objects. Each item in this list represents
  // a complete, unique color scheme for a chatbot. The app can select one
  // of these based on the bot's index.
  static const List<BotTheme> botThemes = [
    // Theme for Bot 0
    BotTheme(
      appBar: Color(0xFFFFC2CC),
      background: Color(0xFFFFECEF),
      cardBackground: Color(0xFFFFC2CC),
      cardCircleBg: Color(0xFFFFECEF),
      userBubble: Color(0xFFE89AB0),
      aiBubble: Color(0xFFFFDDE6),
    ),
    // Theme for Bot 1
    BotTheme(
      appBar: Color(0xFFFCA9B7),
      background: Color(0xFFFFE6EA),
      cardBackground: Color(0xFFFCA9B7),
      cardCircleBg: Color(0xFFFFE6EA),
      userBubble: Color(0xFFEFB9CC),
      aiBubble: Color(0xFFFFE8F0),
    ),
    // Theme for Bot 2
    BotTheme(
      appBar: Color(0xFFFF869B),
      background: Color(0xFFFFDFE5),
      cardBackground: Color(0xFFFF869B),
      cardCircleBg: Color(0xFFFFDFE5),
      userBubble: Color(0xFFFF99BD),
      aiBubble: Color(0xFFFFDFEB),
    ),
    // Theme for Bot 3
    BotTheme(
      appBar: Color(0xFFFF738B),
      background: Color(0xFFFFD9DF),
      cardBackground: Color(0xFFFF738B),
      cardCircleBg: Color(0xFFFFD9DF),
      userBubble: Color(0xFFE689B0),
      aiBubble: Color(0xFFFFDBE6),
    ),
    // Theme for Bot 4
    BotTheme(
      appBar: Color(0xFFFF5976),
      background: Color(0xFFFFD2DA),
      cardBackground: Color(0xFFFF5976),
      cardCircleBg: Color(0xFFFFD2DA),
      userBubble: Color(0xFFF28CB5),
      aiBubble: Color(0xFFFFDFE9),
    ),
  ];
}
