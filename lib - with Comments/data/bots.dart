import 'package:flutter/material.dart';
import '../models/bot.dart'; // Imports the data model for a single bot.
import '../services/prompts.dart'; // Imports the system prompts for the AI models.
import '../settings/color_theme.dart'; // Imports the color definitions.

// A final list that holds the configuration for all default chatbots in the app.
final List<Bot> defaultBots = [
  // --- Bot 0: Legal Counsel ---
  Bot(
    index: 0,
    name: 'Verdict',
    titleKey: 'legal_counsel', // Key for localization.
    titles: { // Map of pre-translated titles.
      'en': 'Legal Counsel',
      'ja': '法律顧問',
      'tl': 'Tagapayo sa Batas',
      'ko': '법률 자문',
      'es': 'Asesor legal',
    },
    prompt: Prompts.verdictPrompt, // The AI's system instructions.
    icon: Icons.gavel,
    // The following properties define the bot's unique color theme by pulling
    // from the predefined list in DefaultThemeColors using its index.
    background: DefaultThemeColors.botThemes[0].background.value,
    appbar: DefaultThemeColors.botThemes[0].appBar.value,
    cardBackground: DefaultThemeColors.botThemes[0].cardBackground.value,
    cardCircleBg: DefaultThemeColors.botThemes[0].cardCircleBg.value,
    bubbleuser: DefaultThemeColors.botThemes[0].userBubble.value,
    bubbleai: DefaultThemeColors.botThemes[0].aiBubble.value,
  ),

  // --- Bot 1: Mental Health Assistant ---
  Bot(
    index: 1,
    name: 'Haven',
    titleKey: 'mental_health',
    titles: {
      'en': 'Mental Health Assistant',
      'ja': 'メンタルヘルスアシスタント',
      'tl': 'Tagapayo sa Kalusugang Pangkaisipan',
      'ko': '정신 건강 도우미',
      'es': 'Asistente de salud mental',
    },
    prompt: Prompts.havenPrompt,
    icon: Icons.favorite,
    // Colors for Bot 1's theme.
    background: DefaultThemeColors.botThemes[1].background.value,
    appbar: DefaultThemeColors.botThemes[1].appBar.value,
    cardBackground: DefaultThemeColors.botThemes[1].cardBackground.value,
    cardCircleBg: DefaultThemeColors.botThemes[1].cardCircleBg.value,
    bubbleuser: DefaultThemeColors.botThemes[1].userBubble.value,
    bubbleai: DefaultThemeColors.botThemes[1].aiBubble.value,
  ),

  // --- Bot 2: Financial Advisor ---
  Bot(
    index: 2,
    name: 'Ledger',
    titleKey: 'financial_advisor',
    titles: {
      'en': 'Financial Advisor',
      'ja': 'ファイナンシャルアドバイザー',
      'tl': 'Tagapayo sa Pananalapi',
      'ko': '여행 플래너', // Note: This Korean translation seems incorrect for a financial advisor.
      'es': 'Asesor financiero',
    },
    prompt: Prompts.ledgerPrompt,
    icon: Icons.account_balance,
    // Colors for Bot 2's theme.
    background: DefaultThemeColors.botThemes[2].background.value,
    appbar: DefaultThemeColors.botThemes[2].appBar.value,
    cardBackground: DefaultThemeColors.botThemes[2].cardBackground.value,
    cardCircleBg: DefaultThemeColors.botThemes[2].cardCircleBg.value,
    bubbleuser: DefaultThemeColors.botThemes[2].userBubble.value,
    bubbleai: DefaultThemeColors.botThemes[2].aiBubble.value,
  ),

  // --- Bot 3: Travel Planner ---
  Bot(
    index: 3,
    name: 'Compass',
    titleKey: 'travel_planner',
    titles: {
      'en': 'Travel Planner',
      'ja': '旅行プランナー',
      'tl': 'Tagaplano ng Paglalakbay',
      'ko': '여행 플래너',
      'es': 'Planificador de viajes',
    },
    prompt: Prompts.compassPrompt,
    icon: Icons.explore,
    // Colors for Bot 3's theme.
    background: DefaultThemeColors.botThemes[3].background.value,
    appbar: DefaultThemeColors.botThemes[3].appBar.value,
    cardBackground: DefaultThemeColors.botThemes[3].cardBackground.value,
    cardCircleBg: DefaultThemeColors.botThemes[3].cardCircleBg.value,
    bubbleuser: DefaultThemeColors.botThemes[3].userBubble.value,
    bubbleai: DefaultThemeColors.botThemes[3].aiBubble.value,
  ),

  // --- Bot 4: Baking Specialist ---
  Bot(
    index: 4,
    name: 'Glaze',
    titleKey: 'baking_specialist',
    titles: {
      'en': 'Baking Specialist',
      'ja': 'ベーキングスペシャリスト',
      'tl': 'Espesyalista sa Pagbe-bake',
      'ko': '제빵 전문가',
      'es': 'Especialista en Panadería',
    },
    prompt: Prompts.glazePrompt,
    icon: Icons.bakery_dining,
    // Colors for Bot 4's theme.
    background: DefaultThemeColors.botThemes[4].background.value,
    appbar: DefaultThemeColors.botThemes[4].appBar.value,
    cardBackground: DefaultThemeColors.botThemes[4].cardBackground.value,
    cardCircleBg: DefaultThemeColors.botThemes[4].cardCircleBg.value,
    bubbleuser: DefaultThemeColors.botThemes[4].userBubble.value,
    bubbleai: DefaultThemeColors.botThemes[4].aiBubble.value,
  ),
];
