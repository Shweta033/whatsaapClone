import '../models/appuser.dart';
import '../models/chat_model.dart';
import '../models/statuscall_model.dart';

class DemoData {
  static final me = AppUser(
    id: 'u1',
    name: 'You',
    phone: '+91 90000 00001',
    avatarUrl: 'https://i.pravatar.cc/150?img=11',
    about: 'Hey there! I am using SpotChat.',
    isOnline: true,
    lastSeen: DateTime(2026, 3, 4, 12, 30),
  );

  static final users = [
    me,
    AppUser(
      id: 'u2',
      name: 'Rahul Sharma',
      phone: '+91 90000 00002',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      about: 'Coffee and code.',
      isOnline: true,
      lastSeen: DateTime(2026, 3, 4, 12, 28),
    ),
    AppUser(
      id: 'u3',
      name: 'Priya Verma',
      phone: '+91 90000 00003',
      avatarUrl: 'https://i.pravatar.cc/150?img=32',
      about: 'Travel | Design | Food',
      isOnline: false,
      lastSeen: DateTime(2026, 3, 4, 11, 10),
    ),
    AppUser(
      id: 'u4',
      name: 'Family Group',
      phone: '',
      avatarUrl:
          'https://images.unsplash.com/photo-1511895426328-dc8714191300?w=400',
      about: 'Family first.',
      isOnline: false,
      lastSeen: DateTime(2026, 3, 3, 22, 10),
    ),
  ];

  static final chats = [
    ChatRoom(
      id: 'c1',
      type: ChatType.direct,
      title: 'Rahul Sharma',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      memberIds: const ['u1', 'u2'],
      lastMessage: 'Kal milte hain, docs ready hain.',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 8)),
      unreadCount: 2,
    ),
    ChatRoom(
      id: 'c2',
      type: ChatType.direct,
      title: 'Priya Verma',
      imageUrl: 'https://i.pravatar.cc/150?img=32',
      memberIds: const ['u1', 'u3'],
      lastMessage: 'Photo bhej dena please.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
      unreadCount: 0,
    ),
    ChatRoom(
      id: 'c3',
      type: ChatType.group,
      title: 'Family Group',
      imageUrl:
          'https://images.unsplash.com/photo-1511895426328-dc8714191300?w=400',
      memberIds: const ['u1', 'u2', 'u3'],
      lastMessage: 'Dinner 9 PM sharp.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 6)),
      unreadCount: 5,
    ),
  ];

  static final messages = <String, List<ChatMessage>>{
    'c1': [
      ChatMessage(
        id: 'm1',
        chatId: 'c1',
        senderId: 'u2',
        content: 'Bhai wireframe mil gaya?',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm2',
        chatId: 'c1',
        senderId: 'u1',
        content: 'Haan, abhi bhejta hoon.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(minutes: 22)),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm3',
        chatId: 'c1',
        senderId: 'u2',
        content: 'Kal milte hain, docs ready hain.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
        status: MessageStatus.delivered,
      ),
    ],
    'c2': [
      ChatMessage(
        id: 'm4',
        chatId: 'c2',
        senderId: 'u3',
        content: 'Trip photos sort kar li?',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm5',
        chatId: 'c2',
        senderId: 'u1',
        content: 'Aaj raat bhej dunga.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(
          const Duration(hours: 2, minutes: 30),
        ),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm6',
        chatId: 'c2',
        senderId: 'u3',
        content: 'Photo bhej dena please.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.sent,
      ),
    ],
    'c3': [
      ChatMessage(
        id: 'm7',
        chatId: 'c3',
        senderId: 'u2',
        content: 'Maa ka birthday gift decide?',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(hours: 7)),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm8',
        chatId: 'c3',
        senderId: 'u3',
        content: 'Main cake order kar rahi hun.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(
          const Duration(hours: 6, minutes: 40),
        ),
        status: MessageStatus.seen,
      ),
      ChatMessage(
        id: 'm9',
        chatId: 'c3',
        senderId: 'u2',
        content: 'Dinner 9 PM sharp.',
        type: MessageType.text,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        status: MessageStatus.delivered,
      ),
    ],
  };

  static final statuses = [
    StatusUpdate(
      id: 's1',
      userId: 'u2',
      userName: 'Rahul Sharma',
      imageUrl:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=700',
      caption: 'Office setup complete',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    StatusUpdate(
      id: 's2',
      userId: 'u3',
      userName: 'Priya Verma',
      imageUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=700',
      caption: 'Road trip mode on',
      createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 20)),
    ),
  ];

  static final calls = [
    CallLog(
      id: 'cl1',
      title: 'Rahul Sharma',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      type: CallType.voice,
      state: CallState.missed,
      time: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    CallLog(
      id: 'cl2',
      title: 'Priya Verma',
      imageUrl: 'https://i.pravatar.cc/150?img=32',
      type: CallType.video,
      state: CallState.completed,
      time: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
  ];
}
