enum ChatType { direct, group }

enum MessageType { text, image, voice, file }

enum MessageStatus { sent, delivered, seen }

class ChatRoom {
  const ChatRoom({
    required this.id,
    required this.type,
    required this.title,
    required this.imageUrl,
    required this.memberIds,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
  });

  final String id;
  final ChatType type;
  final String title;
  final String imageUrl;
  final List<String> memberIds;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  ChatRoom copyWith({
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
  }) {
    return ChatRoom(
      id: id,
      type: type,
      title: title,
      imageUrl: imageUrl,
      memberIds: memberIds,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.createdAt,
    required this.status,
  });

  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final MessageType type;
  final DateTime createdAt;
  final MessageStatus status;
}
