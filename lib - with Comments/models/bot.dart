import 'package:flutter/material.dart';

// Defines the data structure (or model) for a single chatbot character.
class Bot {
  // A unique integer to identify the bot, often used for indexing themes.
  final int index;
  // The internal, non-display name of the bot (e.g., "Haven").
  final String name;
  // A map of language codes to the bot's translated title (e.g., {'en': 'Mental Health Assistant'}).
  final Map<String, String> titles;
  // The system instructions given to the AI to define its personality and role.
  final String prompt;
  // The icon used to represent the bot in the UI.
  final IconData icon;
  // The integer value of the color for this bot's specific chat background.
  final int background;
  // The integer value of the color for this bot's app bar.
  final int appbar;
  // The integer value of the color for this bot's selection card background.
  final int cardBackground;
  // The integer value of the color for the circle behind the icon on the card.
  final int cardCircleBg;
  // The integer value of the color for the user's message bubbles in this bot's chat.
  final int bubbleuser;
  // The integer value of the color for the AI's message bubbles in this bot's chat.
  final int bubbleai;
  // The localization key used to fetch the bot's title from a translation file.
  final String titleKey;

  // The constructor requires all properties to be initialized when a new Bot is created.
  Bot({
    required this.index,
    required this.name,
    required this.titles,
    required this.prompt,
    required this.icon,
    required this.background,
    required this.appbar,
    required this.cardBackground,
    required this.cardCircleBg,
    required this.bubbleuser,
    required this.bubbleai,
    required this.titleKey,
  });
}
