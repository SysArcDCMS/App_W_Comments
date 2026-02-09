import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/app_themes.dart'; // Imports the AppTheme enum.
import '../settings/color_theme.dart'; // Imports the color definitions.
import '../settings/theme_notifier.dart'; // Imports the theme state manager.

// ChatBotCard is a stateless widget that displays a single bot's profile.
class ChatBotCard extends StatelessWidget {
  // The name of the chatbot (e.g., "Mochi").
  final String name;
  // The title/role of the chatbot (e.g., "Legal Counsel").
  final String title;
  // The icon representing the chatbot.
  final IconData icon;
  // The index of the bot, used for theme-specific coloring.
  final int botIndex;
  // The function to call when the user taps the chat button.
  final VoidCallback onTap;

  const ChatBotCard({
    super.key,
    required this.name,
    required this.title,
    required this.icon,
    required this.onTap,
    required this.botIndex,
  });

  @override
  Widget build(BuildContext context) {
    // Watch for changes in the ThemeNotifier to rebuild the widget when the theme changes.
    final themeNotifier = context.watch<ThemeNotifier>();
    final currentTheme = themeNotifier.currentTheme;

    // Declare local variables for the colors that will be determined by the theme.
    late Color cardBackground;
    late Color cardCircleBg;
    late Color iconColor;
    late Color titleColor;
    late Color nametxt;

    // Set the colors based on whether the current theme is dark, light, or the default.
    if (currentTheme == AppTheme.dark) {
      // Use colors defined for the dark theme.
      cardBackground = DarkThemeColors.cardBackground;
      cardCircleBg = DarkThemeColors.cardCircleBg;
      iconColor = DarkThemeColors.activeIcon;
      titleColor = DarkThemeColors.appBarText;
      nametxt = DarkThemeColors.nameText;
    } else if (currentTheme == AppTheme.light) {
      // Use colors defined for the light theme.
      cardBackground = LightThemeColors.cardBackground;
      cardCircleBg = LightThemeColors.cardCircleBg;
      iconColor = LightThemeColors.activeIcon;
      titleColor = LightThemeColors.appBarText;
      nametxt = LightThemeColors.nameText;
    } else {
      // For the default theme, use the bot-specific color scheme.
      // The botIndex is used to retrieve the correct set of colors.
      final botColors = AppThemes.botColors(botIndex);
      cardBackground = botColors.cardBackground;
      cardCircleBg = botColors.cardCircleBg;
      iconColor = DefaultThemeColors.activeIcon;
      titleColor = DefaultThemeColors.primaryText;
      nametxt = DefaultThemeColors.nameText;
    }

    // The main container for the card UI.
    return Container(
      width: 180,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBackground, // Apply the theme-dependent background color.
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // A centered circle containing the bot's icon.
          Center(
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: cardCircleBg, // Theme-dependent circle background.
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32,
                color: iconColor, // Theme-dependent icon color.
              ),
            ),
          ),
          const SizedBox(height: 5),
          // A fixed-size box for the title to ensure consistent layout.
          SizedBox(
            width: 140,
            height: 45,
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: titleColor, // Theme-dependent title color.
              ),
            ),
          ),
          const SizedBox(height: 6),
          // A fixed-size box for the name.
          SizedBox(
            width: 140,
            height: 18,
            child: Text(
              name,
              style: TextStyle(
                color: nametxt, // Theme-dependent name text color.
                fontStyle: FontStyle.italic,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // The Spacer pushes the chat button to the bottom of the card.
          const Spacer(),
          // A tappable area that acts as the "chat" button.
          GestureDetector(
            onTap: onTap, // Execute the passed-in onTap function.
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: cardCircleBg, // Theme-dependent background.
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.chat_bubble_outline,
                color: iconColor, // Theme-dependent icon color.
              ),
            ),
          ),
        ],
      ),
    );
  }
}
