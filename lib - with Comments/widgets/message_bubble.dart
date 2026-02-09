import 'package:flutter/material.dart';
import '../models/chat_message.dart'; // Imports the data model for a chat message.


// A stateless widget that displays a single chat message in a styled bubble.
class MessageBubble extends StatelessWidget {
  // The message data to be displayed (text, sender, etc.).
  final ChatMessage message;
  // An integer value representing the color for the AI's message bubble.
  final int bubbleai;
  // An integer value representing the color for the user's message bubble.
  final int bubbleuser;

  const MessageBubble({ Key? key,// Use super.key for modern Flutter constructors.
    required this.message,
    required this.bubbleai,
    required this.bubbleuser
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // The Align widget positions its child (the bubble) to the left or right.
    return Align(
      // If the message is from the user, align right. Otherwise, align left.
      alignment:
      message.isUserMessage ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        // Align the sender's name text to match the bubble's alignment.
        crossAxisAlignment: message.isUserMessage
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          // Display the sender's name above the bubble.
          Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0),
            child: Text(
              message.senderName,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 4), // A small space between the name and the bubble.

          // The main container for the message bubble.
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // Set the bubble's color based on whether it's a user or AI message.
              // The integer color values are passed in from the parent widget.
              color: message.isUserMessage
                  ? Color(bubbleuser)
                  : Color(bubbleai),
              // Give the bubble rounded corners.
              borderRadius: BorderRadius.circular(18),
            ),
            // Display the actual message text inside the bubble.
            child: Text(
              message.text,
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ],
      ),
    );
  }
}
