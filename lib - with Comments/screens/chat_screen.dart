import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../models/chat_message.dart'; // Data model for a single chat message.
import '../screens/choice_screen.dart'; // The main screen to navigate back to.
import '../settings/color_theme.dart'; // Defines color constants for themes.
import '../settings/json_localizations.dart'; // For handling translations.
import '../widgets/message_bubble.dart'; // Widget to display a single message bubble.
import '../widgets/input_bar.dart'; // The text input field and send button widget.
import '../widgets/side_menu.dart'; // The slide-out side menu.
import '../services/gemini_service.dart'; // Service to communicate with the Gemini API.
import '../settings/theme_notifier.dart'; // State manager for the app's theme.
import '../settings/app_themes.dart'; // Defines the different app themes.

// ChatScreen is a stateful widget that displays a conversation with a single bot.
class ChatScreen extends StatefulWidget {
  final String title; // The display title of the bot.
  final String name; // The internal name/identifier for the bot.
  final String systemPrompt; // The initial instruction given to the AI model.
  final String? chatId; // The ID of the chat document in Firestore (if it exists).
  final int? botIndex; // The index of the bot, used for theming.
  final String titleKey; // The localization key for the title.

  const ChatScreen({
    super.key,
    required this.title,
    required this.titleKey,
    required this.name,
    required this.systemPrompt,
    this.chatId,
    this.botIndex,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late final String chatId; // The unique ID for this specific chat session.
  final List<ChatMessage> messages = []; // A list to hold all messages in the conversation.
  final ScrollController scrollController = ScrollController(); // To control the scroll position of the message list.
  bool _isLoading = false; // Flag to show a loading indicator while the AI is thinking.
  bool _chatCreated = false; // Flag to track if the chat document has been created in Firestore.

  @override
  void initState() {
    super.initState();

    // Check if a chatId was passed. If so, we're loading an existing chat.
    if (widget.chatId != null && widget.chatId!.isNotEmpty) {
      chatId = widget.chatId!;
      _chatCreated = true; // Mark the chat as already created.
      _loadPreviousMessages(); // Load the history.
    } else {
      // If no chatId is passed, it's a new chat. Generate a new document ID.
      chatId = _firestore.collection('chats').doc().id;
    }
  }

  // Fetches messages from Firestore for an existing chat.
  Future<void> _loadPreviousMessages() async {
    final snapshot = await _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: false) // Get messages in chronological order.
        .get();

    // Map the Firestore documents to ChatMessage objects.
    final loadedMessages = snapshot.docs.map((doc) {
      final data = doc.data();
      return ChatMessage(
        text: data['text'] ?? '',
        role: data['role'] ?? 'model',
        timestamp: (data['timestamp'] as Timestamp).toDate(),
        senderName: data['senderName'] ?? 'Unknown',
      );
    }).toList();

    // Update the state to display the loaded messages.
    setState(() {
      messages.addAll(loadedMessages);
    });

    // Scroll to the end of the list to show the latest messages.
    scrollToBottom();
  }

  // Adds a message to the UI and saves it to Firestore.
  void addMessage(String text, String role, String senderName) async {
    // Add the message to the local list to update the UI immediately.
    setState(() {
      messages.add(ChatMessage(
        text: text,
        role: role,
        timestamp: DateTime.now(),
        senderName: senderName,
      ));
    });

    scrollToBottom();

    final chatRef = _firestore.collection('chats').doc(chatId);

    // If this is the first message of a new chat, create the main chat document.
    if (!_chatCreated) {
      await chatRef.set({
        'botName': widget.name,
        'botTitleKey': widget.titleKey,
        'botIndex': widget.botIndex ?? 0,
        'createdAt': FieldValue.serverTimestamp(), // Use server time for consistency.
      });
      // The <caret> was here. This seems to be an incomplete feature for storing language settings.
      await chatRef.collection('language').add({

      });

      _chatCreated = true; // Mark the chat as created to prevent this block from running again.
    }

    // Add the new message to the 'messages' sub-collection in Firestore.
    await chatRef.collection('messages').add({
      'text': text,
      'role': role,
      'timestamp': FieldValue.serverTimestamp(),
      'senderName': senderName,
    });
  }

  // Smoothly animates the message list to the bottom.
  void scrollToBottom() {
    // Schedule a callback for after the frame is rendered to ensure layout is complete.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Handles the logic when the user presses the 'send' button.
  Future<void> handleSend(String text) async {
    // Add the user's message to the UI and Firestore.
    addMessage(text, "user", "You");

    setState(() => _isLoading = true); // Show the loading indicator.

    try {
      // Send the entire conversation history and system prompt to the Gemini service.
      final aiResponse = await GeminiService.sendMultiTurnMessage(
        messages,
        systemPrompt: widget.systemPrompt,
      );

      // Add the AI's response to the UI and Firestore.
      addMessage(aiResponse, "model", widget.name);
    } catch (e) {
      // If there's an error, display it as a message from the model.
      addMessage('❌ Error: $e', "model", "model");
    } finally {
      // Hide the loading indicator, whether the call succeeded or failed.
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use a Consumer to rebuild the widget when the theme changes.
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, _) {
        final theme = themeNotifier.currentTheme;
        final t = context.watch<JsonLocalizations>(); // For translations.
        late Color background, appBarColor, bubbleUser, bubbleAI;

        // Dynamically set colors based on the current theme.
        if (theme == AppTheme.dark) {
          background = DarkThemeColors.mainBackground;
          appBarColor = DarkThemeColors.appBarBackground;
          bubbleUser = DarkThemeColors.myBubble;
          bubbleAI = DarkThemeColors.aiBubble;
        } else if (theme == AppTheme.light) {
          background = LightThemeColors.mainBackground;
          appBarColor = LightThemeColors.appBarBackground;
          bubbleUser = LightThemeColors.myBubble;
          bubbleAI = LightThemeColors.aiBubble;
        } else {
          // Use bot-specific colors for the default theme.
          final botColors = AppThemes.botColors(widget.botIndex ?? 0);
          background = botColors.background;
          appBarColor = botColors.appBar;
          bubbleUser = botColors.userBubble;
          bubbleAI = botColors.aiBubble;
        }

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Navigate back to the choice screen.
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChoiceScreen()),
                );
              },
            ),
            // Use a consumer for the title to update it when language changes.
            title: Consumer<JsonLocalizations>(
              builder: (context, t, _) {
                return Text(t.t(widget.titleKey)); // Use titleKey for translation
              },
            ),
            backgroundColor: appBarColor,
            actions: [
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => openSideMenu(context),
              ),
            ],
          ),
          backgroundColor: background,
          body: Column(
            children: [
              Expanded(
                // If there are no messages, show a welcome/prompt message.
                child: messages.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.chat, size: 100, color: Colors.grey),
                      const SizedBox(height: 16),
                      Text(t.t('start_chat')), // "Start a conversation"
                      Text(
                        t.t('keep_chat'), // "Your chat history is saved..."
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                )
                // Otherwise, build the list of message bubbles.
                    : ListView.builder(
                  controller: scrollController,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    return MessageBubble(
                      message: msg,
                      bubbleuser: bubbleUser.value,
                      bubbleai: bubbleAI.value,
                    );
                  },
                ),
              ),
              // Show the "thinking..." indicator while waiting for the AI response.
              if (_isLoading)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(width: 12),
                      Text(t.t('thinking')), // "Thinking..."
                    ],
                  ),
                ),
              // The text input bar at the bottom.
              InputBar(onSendMessage: handleSend),
            ],
          ),
        );
      },
    );
  }
}
