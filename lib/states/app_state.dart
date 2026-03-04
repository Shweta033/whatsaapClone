import 'package:flutter/cupertino.dart';

import '../models/appuser.dart';
import '../models/chat_model.dart';
import '../models/statuscall_model.dart';
import 'demo_state.dart';

class AppState extends ChangeNotifier {
  AppState()
    : currentUser = DemoData.me,
      users = List<AppUser>.from(DemoData.users),
      chats = List<ChatRoom>.from(DemoData.chats),
      statusUpdates = List<StatusUpdate>.from(DemoData.statuses),
      calls = List<CallLog>.from(DemoData.calls),
      _messagesByChat = {
        for (final entry in DemoData.messages.entries)
          entry.key: List<ChatMessage>.from(entry.value),
      };

  AppUser currentUser;
  List<AppUser> users;
  List<ChatRoom> chats;
  List<StatusUpdate> statusUpdates;
  List<CallLog> calls;

  final Map<String, List<ChatMessage>> _messagesByChat;

  List<ChatMessage> messagesFor(String chatId) =>
      List.unmodifiable(_messagesByChat[chatId] ?? const []);

  void updateProfile({required String name, required String about}) {
    currentUser = AppUser(
      id: currentUser.id,
      name: name,
      phone: currentUser.phone,
      avatarUrl: currentUser.avatarUrl,
      about: about,
      isOnline: currentUser.isOnline,
      lastSeen: DateTime.now(),
    );
    users = users.map((u) => u.id == currentUser.id ? currentUser : u).toList();
    notifyListeners();
  }

  void sendMessage({required String chatId, required String text}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return;
    }

    final list = _messagesByChat.putIfAbsent(chatId, () => []);
    final message = ChatMessage(
      id: 'm_${DateTime.now().microsecondsSinceEpoch}',
      chatId: chatId,
      senderId: currentUser.id,
      content: trimmed,
      type: MessageType.text,
      createdAt: DateTime.now(),
      status: MessageStatus.sent,
    );
    list.add(message);

    chats = chats.map((chat) {
      if (chat.id == chatId) {
        return chat.copyWith(
          lastMessage: trimmed,
          lastMessageTime: DateTime.now(),
          unreadCount: 0,
        );
      }
      return chat;
    }).toList()..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));

    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
