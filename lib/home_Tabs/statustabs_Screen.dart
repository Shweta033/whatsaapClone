import 'package:flutter/material.dart';

import '../states/app_state.dart';
import '../utills/formatter_screen.dart';

class StatusTabScreen extends StatelessWidget {
  const StatusTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return ListView(
      children: [
        ListTile(
          leading: Stack(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(state.currentUser.avatarUrl),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.add, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
          title: const Text('My Status'),
          subtitle: const Text('Tap to add status update'),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Text(
            'Recent updates',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        ...state.statusUpdates.map(
          (item) => ListTile(
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFF25D366),
              child: CircleAvatar(
                radius: 21,
                backgroundImage: NetworkImage(item.imageUrl),
              ),
            ),
            title: Text(item.userName),
            subtitle: Text(dayOrTime(item.createdAt)),
          ),
        ),
      ],
    );
  }
}
