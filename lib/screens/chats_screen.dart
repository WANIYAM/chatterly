import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/chat_model.dart';
import '../theme/app_theme.dart';
import '../widgets/chat_tile.dart';
import '../widgets/contact_avatar.dart';
import '../widgets/status_avatar.dart';
import 'chat_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<ChatModel> _filteredChats = SampleData.chats;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterChats(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _filteredChats = SampleData.chats;
      } else {
        _filteredChats = SampleData.chats
            .where((chat) =>
                chat.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Total unread messages (2 + 1 = 3 unread)
  int get _unreadMessagesCount =>
      SampleData.chats.fold(0, (sum, chat) => sum + chat.unreadCount);

  int get _onlineCount =>
      SampleData.chats.where((chat) => chat.isOnline).length + 1;

  void _openNewChatSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.warmIvory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Start New Chat', style: AppTheme.sectionHeading),
              const SizedBox(height: 12),
              ...SampleData.chats.map(
                (chat) => ListTile(
                  leading: ContactAvatar(
                    imageUrl: chat.imageUrl,
                    name: chat.name,
                    size: 42,
                    isOnline: chat.isOnline,
                  ),
                  title: Text(chat.name, style: AppTheme.contactName),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(chat: chat),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth * 0.045;

    return Scaffold(
      backgroundColor: AppTheme.warmIvory,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: FloatingActionButton(
          onPressed: _openNewChatSheet,
          backgroundColor: AppTheme.deepViolet,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.rate_review_outlined,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        // SingleChildScrollView makes the ENTIRE page scroll smoothly
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // 1. TOP APP BAR
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppTheme.cardWhite,
                      shape: BoxShape.circle,
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.chat_bubble,
                            color: AppTheme.deepViolet,
                            size: 22,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text('Chatterly', style: AppTheme.mainHeading),
                  const Spacer(),
                  const ContactAvatar(
                    imageUrl: SampleData.currentUserAvatar,
                    name: SampleData.currentUserName,
                    size: 40,
                    isOnline: true,
                    showBorder: true,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.cardWhite,
                      shape: BoxShape.circle,
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.more_vert,
                        color: AppTheme.charcoal,
                        size: 20,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Chatterly v1.0 • Local Mode'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // 2. SEARCH BAR
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardWhite,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: AppTheme.softShadow,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterChats,
                  style: const TextStyle(color: AppTheme.charcoal),
                  decoration: InputDecoration(
                    hintText: 'Search chats or friends...',
                    hintStyle: AppTheme.messageBody,
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppTheme.mutedGrey,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              _filterChats('');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 3. STORIES HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Stories', style: AppTheme.sectionHeading),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.softMint,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: AppTheme.onlineGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$_onlineCount online',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.charcoal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 4. HORIZONTAL STORIES LIST
              SizedBox(
                height: 88,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: SampleData.stories.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return StatusAvatar(
                        name: 'You',
                        imageUrl: SampleData.currentUserAvatar,
                        isOwnStory: true,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Add a status update (simulated)'),
                            ),
                          );
                        },
                      );
                    }
                    final story = SampleData.stories[index - 1];
                    return StatusAvatar(
                      name: story.userName,
                      imageUrl: story.imageUrl,
                      isViewed: story.isViewed,
                      isOnline: story.isOnline,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Viewing ${story.userName}'s story"),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 14),

              // 5. MESSAGES HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Messages', style: AppTheme.sectionHeading),
                  Text(
                    '$_unreadMessagesCount unread',
                    style: AppTheme.supportingText.copyWith(
                      color: AppTheme.deepViolet,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 6. MESSAGES LIST (shrinkWrap lets the outer SingleChildScrollView scroll it)
              if (_filteredChats.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No matching chats found',
                      style: AppTheme.messageBody,
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 85),
                  itemCount: _filteredChats.length,
                  itemBuilder: (context, index) {
                    final chat = _filteredChats[index];
                    return ChatTile(
                      chat: chat,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChatScreen(chat: chat),
                          ),
                        );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}