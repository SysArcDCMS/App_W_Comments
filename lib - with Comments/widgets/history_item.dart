import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/chat_screen.dart'; // The screen to navigate to for chatting.
import '../settings/theme_notifier.dart'; // The theme state manager.
import '../settings/color_theme.dart'; // Color definitions for themes.
import '../settings/app_themes.dart'; // ThemeData definitions.

// A widget that represents a single item in the chat history list.
class HistoryItem extends StatelessWidget {
  // The unique ID of the chat document in Firestore.
  final String chatId;
  // The display title of the bot (e.g., "Legal Counsel").
  final String title;
  // The internal name of the bot (e.g., "Mochi").
  final String name;
  // These color parameters are passed but not used, as colors are determined by the theme inside build().
  final int cardBackground;
  final int cardCircleBg;
  // The icon for the bot.
  final IconData icon;
  // The index of the bot, used for theming.
  final int botIndex;
  // The system prompt for the bot.
  final String prompt;
  // The localization key for the bot's title.
  final String titleKey;

  const HistoryItem({
    super.key,
    required this.chatId,
    required this.title,
    required this.titleKey,
    required this.name,
    required this.cardBackground, // This parameter is unused.
    required this.cardCircleBg,   // This parameter is unused.
    required this.icon,
    required this.prompt,
    required this.botIndex
  });

  @override
  Widget build(BuildContext context) {
    // Access the current theme from the provider.
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final currentTheme = themeNotifier.currentTheme;

    // Declare local variables for colors that will be determined by the theme.
    late Color cardBackgroundColor; // Renamed to avoid conflict with the unused parameter.
    late Color cardCircleBgColor;   // Renamed to avoid conflict.
    late Color iconColor;
    late Color nametxt;
    late Color primarytxt;

    // Set the colors based on the current application theme.
    if (currentTheme == AppTheme.light) {
      cardBackgroundColor = LightThemeColors.cardBackground;
      cardCircleBgColor = LightThemeColors.cardCircleBg;
      iconColor = LightThemeColors.activeIcon;
      nametxt = LightThemeColors.nameText;
      primarytxt = LightThemeColors.primaryText;
    } else if (currentTheme == AppTheme.dark) {
      cardBackgroundColor = DarkThemeColors.cardBackground;
      cardCircleBgColor = DarkThemeColors.cardCircleBg;
      iconColor = DarkThemeColors.activeIcon;
      nametxt = DarkThemeColors.nameText;
      primarytxt = DarkThemeColors.primaryText;
    } else {
      // For the default theme, get the bot-specific color palette.
      final botColors = AppThemes.botColors(botIndex);
      cardBackgroundColor = botColors.cardBackground;
      cardCircleBgColor = botColors.cardCircleBg;
      iconColor = DefaultThemeColors.activeIcon;
      nametxt = DefaultThemeColors.nameText;
      primarytxt = DefaultThemeColors.primaryText;
    }

    // FutureBuilder fetches data asynchronously from Firestore.
    return FutureBuilder<DocumentSnapshot>(
      // The future we want to resolve: getting the chat document.
      future: FirebaseFirestore.instance.collection('chats').doc(chatId).get(),
      builder: (context, snapshot) {
        // If the snapshot has no data or the document doesn't exist, return an empty widget.
        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const SizedBox.shrink(); // Use shrink to take up no space.
        }

        // Extract data from the document snapshot.
        final data = snapshot.data!;
        // Get the botIndex stored with the chat to ensure consistency.
        final int fetchedBotIndex = data['botIndex'] as int;

        // Process the creation timestamp.
        String createdTime = '';
        final ts = data['createdAt'] as Timestamp?;
        if (ts != null) {
          final d = ts.toDate();
          // Format the date and time into a user-friendly string.
          createdTime =
          '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} '
              '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
        }

        // GestureDetector makes the entire item tappable.
        return GestureDetector(
          onTap: () {
            // When tapped, navigate to the ChatScreen for this specific chat.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatScreen(
                  title: title,
                  name: name,
                  titleKey: titleKey,
                  systemPrompt: prompt,
                  chatId: chatId, // Pass the specific chatId to load the conversation.
                  botIndex: fetchedBotIndex, // Pass the fetched botIndex for correct theming.
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBackgroundColor, // Apply the theme-based background color.
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                // Circular container for the bot's icon.
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: cardCircleBgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                  ),
                ),
                const SizedBox(width: 12),
                // Column for the text content (title and timestamp).
                Expanded( // Use Expanded to prevent overflow if text is long.
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primarytxt,
                        ),
                        overflow: TextOverflow.ellipsis, // Prevent long titles from overflowing.
                      ),
                      // Only display the timestamp text if it was successfully formatted.
                      if (createdTime.isNotEmpty)
                        Text(
                          createdTime,
                          style: TextStyle(
                            color: nametxt.withOpacity(0.8), // Make it slightly less prominent.
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
