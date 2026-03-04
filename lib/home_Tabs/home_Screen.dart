import 'package:flutter/material.dart';
import 'package:whatsaapclone/home_Tabs/setting_screen.dart';
import 'package:whatsaapclone/home_Tabs/statustabs_Screen.dart';
import 'callstab_Screen.dart';
import 'chatsdeatiled_screen.dart';
import 'chatstabs_screen.dart';

class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _index = 0;

  static const _tabs = [ChatsTabScreen(), StatusTabScreen(), CallsTabScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpotChat'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'settings') {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'new_group', child: Text('New Group')),
              PopupMenuItem(
                value: 'new_broadcast',
                child: Text('New Broadcast'),
              ),
              PopupMenuItem(value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: _tabs[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat), label: 'Chats'),
          NavigationDestination(
            icon: Icon(Icons.circle_outlined),
            label: 'Status',
          ),
          NavigationDestination(icon: Icon(Icons.call), label: 'Calls'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(_index == 2 ? Icons.add_ic_call : Icons.chat),
      ),
    );
  }
}
