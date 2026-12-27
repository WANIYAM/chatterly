import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../models/status_model.dart';

class SampleData {
  static const String currentUserName = 'Alex Morgan';
  static const String currentUserAvatar =
      'https://i.pravatar.cc/150?img=47';

  // Horizontal "Stories" row (matches reference screenshot)
  static final List<StatusModel> stories = [
    StatusModel(
      id: 's1',
      userName: 'Maya',
      imageUrl: 'https://i.pravatar.cc/150?img=5',
      statusImage: 'https://picsum.photos/400/700?random=1',
      isViewed: false,
      isOnline: true,
    ),
    StatusModel(
      id: 's2',
      userName: 'Leo',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      statusImage: 'https://picsum.photos/400/700?random=2',
      isViewed: false,
      isOnline: true,
    ),
    StatusModel(
      id: 's3',
      userName: 'Chloe',
      imageUrl: 'https://i.pravatar.cc/150?img=9',
      statusImage: 'https://picsum.photos/400/700?random=3',
      isViewed: false,
      isOnline: true,
    ),
    StatusModel(
      id: 's4',
      userName: 'Sam',
      imageUrl: 'https://i.pravatar.cc/150?img=11',
      statusImage: 'https://picsum.photos/400/700?random=4',
      isViewed: true,
      isOnline: false,
    ),
    StatusModel(
      id: 's5',
      userName: 'Nina',
      imageUrl: 'https://i.pravatar.cc/150?img=32',
      statusImage: 'https://picsum.photos/400/700?random=5',
      isViewed: false,
      isOnline: true,
    ),
  ];

  // Conversations list (matches reference screenshot)
  static final List<ChatModel> chats = [
    ChatModel(
      id: 'c1',
      name: 'Maya Lin',
      imageUrl: 'https://i.pravatar.cc/150?img=5',
      lastMessage: 'Sent you the Figma notes for Monday!',
      time: '10:42 AM',
      unreadCount: 2,
      isOnline: true,
    ),
    ChatModel(
      id: 'c2',
      name: 'Leo Vance',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      lastMessage: 'Matcha latte run after studio?',
      time: '9:18 AM',
      unreadCount: 1,
      isOnline: true,
    ),
    ChatModel(
      id: 'c3',
      name: 'Chloe Park',
      imageUrl: 'https://i.pravatar.cc/150?img=9',
      lastMessage: 'Haha yes, the rounded bubbles look so cute!',
      time: 'Yesterday',
      unreadCount: 0,
      isOnline: true,
      isLastMessageRead: true,
    ),
    ChatModel(
      id: 'c4',
      name: 'Sam Rivera',
      imageUrl: 'https://i.pravatar.cc/150?img=11',
      lastMessage: "Let's test the ListView scroll tonight.",
      time: 'Yesterday',
      unreadCount: 0,
      isOnline: false,
      isLastMessageRead: false,
    ),
    ChatModel(
      id: 'c5',
      name: 'Nina Patel',
      imageUrl: 'https://i.pravatar.cc/150?img=32',
      lastMessage: 'Dropped the pastel slides in our folder.',
      time: 'Tue',
      unreadCount: 0,
      isOnline: true,
      isLastMessageRead: true,
    ),
  ];

  // Sample messages for opening any chat
  static Map<String, List<MessageModel>> initialMessages = {
    'c1': [
      MessageModel(
        id: 'm1',
        text: 'Hey! Did you get a chance to review the UI palette?',
        time: DateTime.now().subtract(const Duration(minutes: 25)),
        isSentByMe: false,
        isRead: true,
      ),
      MessageModel(
        id: 'm2',
        text: 'Yes! Warm Ivory and Deep Violet look super clean.',
        time: DateTime.now().subtract(const Duration(minutes: 15)),
        isSentByMe: true,
        isRead: true,
      ),
      MessageModel(
        id: 'm3',
        text: 'Sent you the Figma notes for Monday!',
        time: DateTime.now().subtract(const Duration(minutes: 5)),
        isSentByMe: false,
        isRead: false,
      ),
    ],
  };
}