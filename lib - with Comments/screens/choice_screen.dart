import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../data/bots.dart'; // Imports the list of predefined chatbot characters.
import '../screens/chat_screen.dart'; // The screen for an active chat session.
import '../settings/app_themes.dart'; // Defines the application's themes.
import '../settings/json_localizations.dart'; // Manages localization and translation.
import '../widgets/chat_bot_card.dart'; // The card widget for selecting a bot.
import '../widgets/history_item.dart'; // The widget for a single item in the history list.
import '../widgets/side_menu.dart'; // The side menu widget.
import '../widgets/history_filter_dropdown.dart'; // The dropdown for filtering history.
import '../settings/theme_notifier.dart'; // Manages the app's current theme.

// ChoiceScreen is a stateful widget because it needs to manage the selected history filter.
class ChoiceScreen extends StatefulWidget {
  const ChoiceScreen({super.key});

  @override
  State<ChoiceScreen> createState() => _ChoiceScreenState();
}

class _ChoiceScreenState extends State<ChoiceScreen> {
  // Stores the key of the currently selected filter (e.g., 'all', 'legal_counsel').
  String selectedFilter = 'all';

  // Helper function to determine if a chat record should be shown based on the current filter.
  bool _chatMatchesFilter(String botTitleKey) {
    if (selectedFilter == 'all') return true; // Always show if the filter is 'all'.
    return botTitleKey == selectedFilter; // Otherwise, check for a key match.
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Access the localization provider to get translated strings.
    final t = context.watch<JsonLocalizations>();
    final currentLang = t.currentLangCode;

    // Define the filter options using translated labels from the localization provider.
    final filterOptions = [
      {'key': 'all', 'label': t.t('all')},
      {'key': 'legal_counsel', 'label': t.t('legal_counsel')},
      {'key': 'mental_health', 'label': t.t('mental_health')},
      {'key': 'financial_advisor', 'label': t.t('financial_advisor')},
      {'key': 'travel_planner', 'label': t.t('travel_planner')},
      {'key': 'baking_specialist', 'label': t.t('baking_specialist')},
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false, // Hides the default back button.
        title: Text(
          '🌸  S M A R T   M O C H I  🌸',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontStyle: FontStyle.italic,
            color: theme.appBarTheme.foregroundColor,
          ),
        ),
        centerTitle: true,
        // Conditionally set the AppBar background color or transparency based on the theme.
        backgroundColor: Provider.of<ThemeNotifier>(context).currentTheme ==
            AppTheme.defaultTheme
            ? Colors.transparent
            : Theme.of(context).appBarTheme.backgroundColor,
        elevation: Theme.of(context).appBarTheme.elevation,
        // Apply a gradient background only for the default theme.
        flexibleSpace: Provider.of<ThemeNotifier>(context).currentTheme ==
            AppTheme.defaultTheme
            ? Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFFB9C5),
                const Color(0xFFFF5976),
              ],
            ),
          ),
        )
            : null,
        actions: [
          // Button to open the side menu.
          IconButton(
            icon: Icon(
              Icons.menu,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () => openSideMenu(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // "Who to talk" header, text comes from localization.
            Text(
              t.t('who_to_talk'),
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 20),

            // Horizontal list of chatbot cards.
            SizedBox(
              height: 240,
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  scrollbars: true,
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse, // Allows scrolling by dragging with a mouse.
                  },
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(), // Adds a bounce effect at the ends.
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: defaultBots.length,
                  itemBuilder: (context, index) {
                    final bot = defaultBots[index];
                    // Get the bot's title in the current language, defaulting to English.
                    final botTitle =
                        bot.titles[currentLang] ?? bot.titles['en']!;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: ChatBotCard(
                        name: bot.name,
                        title: botTitle,
                        icon: bot.icon,
                        botIndex: bot.index,
                        onTap: () {
                          // Navigate to the chat screen for the selected bot.
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatScreen(
                                title: botTitle,
                                titleKey: bot.titleKey,
                                name: bot.name,
                                systemPrompt: bot.prompt,
                                botIndex: bot.index,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // History section header with filter dropdown.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  t.t('history'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),

                // Custom dropdown widget for filtering history.
                HistoryFilterDropdown(
                  filters: filterOptions.map((f) => f['label']!).toList(),
                  value: filterOptions
                      .firstWhere((f) => f['key'] == selectedFilter)['label']!,
                  onChanged: (value) {
                    // When a new filter is selected, update the state to trigger a rebuild.
                    setState(() {
                      selectedFilter = filterOptions
                          .firstWhere((f) => f['label'] == value)['key']!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),

            // The list of chat history items.
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                // Listen to the 'chats' collection in Firestore, ordered by creation date.
                stream: FirebaseFirestore.instance
                    .collection('chats')
                    .orderBy('createdAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  // Show a loading spinner while data is being fetched.
                  if (!snapshot.hasData) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).iconTheme.color,
                      ),
                    );
                  }

                  final chats = snapshot.data!.docs;

                  // Apply the selected filter to the fetched chat documents.
                  final filteredChats = chats.where((doc) {
                    final botTitleKey = doc['botTitleKey'] ?? '';
                    return _chatMatchesFilter(botTitleKey);
                  }).toList();

                  // If there are no chats after filtering, show a message.
                  if (filteredChats.isEmpty) {
                    return Center(
                      child: Text(
                        t.t('no_history'),
                        style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                      ),
                    );
                  }

                  // Build the list view with the filtered chat items.
                  return ListView(
                    children: filteredChats.map((doc) {
                      // Find the corresponding bot data from the local list.
                      final bot = defaultBots
                          .firstWhere((b) => b.name == doc['botName']);
                      final botTitle =
                          bot.titles[currentLang] ?? bot.titles['en']!;
                      // Create a HistoryItem widget for each chat document.
                      return HistoryItem(
                        chatId: doc.id,
                        title: botTitle,
                        name: bot.name,
                        icon: bot.icon,
                        prompt: bot.prompt,
                        botIndex: bot.index,
                        titleKey: bot.titleKey,
                        cardBackground: bot.cardBackground,
                        cardCircleBg: bot.cardCircleBg,
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
