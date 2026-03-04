import 'package:flutter/material.dart';

import '../states/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 26,
              backgroundImage: NetworkImage(state.currentUser.avatarUrl),
            ),
            title: Text(state.currentUser.name),
            subtitle: Text(state.currentUser.about),
          ),
          const Divider(height: 1),
          const ListTile(
            leading: Icon(Icons.key),
            title: Text('Account'),
            subtitle: Text('Security notifications, number change'),
          ),
          const ListTile(
            leading: Icon(Icons.lock),
            title: Text('Privacy'),
            subtitle: Text('Blocked contacts, disappearing messages'),
          ),
          const ListTile(
            leading: Icon(Icons.notifications_none),
            title: Text('Notifications'),
            subtitle: Text('Message and call tones'),
          ),
          const ListTile(
            leading: Icon(Icons.storage),
            title: Text('Storage and data'),
            subtitle: Text('Network usage, auto-download'),
          ),
          const ListTile(
            leading: Icon(Icons.help_outline),
            title: Text('Help'),
            subtitle: Text('Help center, contact us, privacy policy'),
          ),
        ],
      ),
    );
  }
}
