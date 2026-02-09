// Defines the data structure (or model) for a single message in a chat conversation.
class ChatMessage {
  // The actual text content of the message.
  final String text;
  // The role of the sender, typically "user" or "model" (for the AI).
  final String role;
  // The exact date and time when the message was created.
  final DateTime timestamp;
  // The display name of the sender (e.g., "You" or the bot's name).
  final String senderName;

  // The constructor requires all properties to be provided when a new ChatMessage is created.
  ChatMessage({
    required this.text,
    required this.role,
    required this.timestamp,
    required this.senderName,
  });

  // A convenience getter that returns true if the message is from the user.
  // This is used to determine styling and alignment in the UI.
  bool get isUserMessage => role == "user";
}
