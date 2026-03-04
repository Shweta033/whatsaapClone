import 'package:flutter/material.dart';

import '../models/chat_model.dart';
import '../states/app_state.dart';
import '../utills/formatter_screen.dart';
import 'chatsdeatiled_screen.dart';

class ChatsTabScreen extends StatelessWidget {
  const ChatsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final chats = state.chats;

    if (chats.isEmpty) {
      return const Center(child: Text('No chats yet'));
    }

    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ListTile(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ChatDetailScreen(chat: chat)),
            );
          },
          leading: CircleAvatar(backgroundImage: NetworkImage(chat.imageUrl)),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  chat.title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                dayOrTime(chat.lastMessageTime),
                style: TextStyle(
                  color: chat.unreadCount > 0 ? Colors.teal : Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          subtitle: Row(
            children: [
              if (chat.type == ChatType.group)
                const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(Icons.group, size: 16),
                ),
              Expanded(
                child: Text(chat.lastMessage, overflow: TextOverflow.ellipsis),
              ),
              if (chat.unreadCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFF25D366),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Text(
                    '${chat.unreadCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
