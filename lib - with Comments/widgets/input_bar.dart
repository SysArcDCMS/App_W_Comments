import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../settings/color_theme.dart'; // Imports color constants for themes.
import '../settings/json_localizations.dart'; // Manages localization and translations.
import '../settings/theme_notifier.dart'; // Manages the app's current theme state.
import '../settings/app_themes.dart'; // Provides ThemeData and theme definitions.

// InputBar is a stateful widget that provides a text field and a send button.
class InputBar extends StatefulWidget {
  // A callback function that is triggered when the user sends a message.
  final Function(String) onSendMessage;

  const InputBar({super.key, required this.onSendMessage});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  // A controller to manage the text inside the TextField.
  final TextEditingController _textController = TextEditingController();

  // Clean up the controller when the widget is removed from the widget tree to prevent memory leaks.
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Handles the logic for sending a message.
  void _sendMessage() {
    // Get the text from the controller and remove leading/trailing whitespace.
    final text = _textController.text.trim();
    // Only send the message if the text is not empty.
    if (text.isNotEmpty) {
      widget.onSendMessage(text); // Call the parent widget's callback.
      _textController.clear(); // Clear the text field after sending.
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use a Consumer to listen for theme changes and rebuild the UI accordingly.
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, _) {
        final theme = themeNotifier.currentTheme;
        // Watch for language changes to update the hint text.
        final t = context.watch<JsonLocalizations>();

        // Declare local color variables that will be set based on the theme.
        late Color textColor;
        late Color sendButtonColor;

        // Set colors based on the current theme.
        if (theme == AppTheme.dark) {
          textColor = DarkThemeColors.primaryText;
          sendButtonColor = DarkThemeColors.appBarBackground;
        } else if (theme == AppTheme.light) {
          textColor = LightThemeColors.primaryText;
          sendButtonColor = LightThemeColors.appBarBackground;
        } else {
          // For the default theme, get the bot-specific colors.
          // Note: This is hardcoded to botIndex 0.
          final botColors = AppThemes.botColors(0);
          textColor = DefaultThemeColors.defaultIcon;
          sendButtonColor = botColors.appBar;
        }

        return Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              // The text input field takes up the remaining space.
              Expanded(
                child: TextField(
                  controller: _textController,
                  style: TextStyle(color: textColor), // Set the input text color.
                  decoration: InputDecoration(
                    // Use translated hint text.
                    hintText: t.t('whats_mind'),
                    hintStyle: TextStyle(color: textColor), // Style the hint text.
                    // Define the border style when the field is not focused.
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: textColor,
                        width: 1,
                      ),
                    ),
                    // Define the border style when the field is focused.
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: textColor,
                        width: 2,
                      ),
                    ),
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  // Allow sending the message by pressing the 'enter' or 'submit' key.
                  onSubmitted: (value) => _sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              // The send button.
              FloatingActionButton(
                onPressed: _sendMessage,
                mini: true, // Make the button smaller than a standard FAB.
                backgroundColor: sendButtonColor, // Set the button's background color.
                child: Icon(
                  Icons.send,
                  color: textColor, // Set the icon color.
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
