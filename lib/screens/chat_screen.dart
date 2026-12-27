import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_avatar.dart';

class ChatScreen extends StatelessWidget {
  final ChatModel chat;

  const ChatScreen({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.warmIvory,
      appBar: AppBar(
        backgroundColor: AppTheme.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.charcoal),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            ContactAvatar(
              imageUrl: chat.imageUrl,
              name: chat.name,
              size: 38,
              isOnline: chat.isOnline,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(chat.name, style: AppTheme.contactName),
                Text(
                  chat.isOnline ? 'Online' : 'Offline',
                  style: AppTheme.timestamp,
                ),
              ],
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          'Chat with ${chat.name}\n(We will build full bubbles & sending next!)',
          textAlign: TextAlign.center,
          style: AppTheme.messageBody,
        ),
      ),
    );
  }
}