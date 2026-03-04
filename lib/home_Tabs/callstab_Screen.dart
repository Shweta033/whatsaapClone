import 'package:flutter/material.dart';

import '../models/statuscall_model.dart';
import '../states/app_state.dart';
import '../utills/formatter_screen.dart';

class CallsTabScreen extends StatelessWidget {
  const CallsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ListView.separated(
      itemCount: state.calls.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = state.calls[index];
        return ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(item.imageUrl)),
          title: Text(item.title),
          subtitle: Row(
            children: [
              Icon(
                _stateIcon(item.state),
                size: 14,
                color: _stateColor(item.state),
              ),
              const SizedBox(width: 4),
              Text(dayOrTime(item.time)),
            ],
          ),
          trailing: Icon(
            item.type == CallType.video ? Icons.videocam : Icons.call,
            color: const Color(0xFF128C7E),
          ),
        );
      },
    );
  }

  IconData _stateIcon(CallState state) {
    switch (state) {
      case CallState.completed:
        return Icons.call_made;
      case CallState.rejected:
        return Icons.call_end;
      case CallState.missed:
        return Icons.call_received;
    }
  }

  Color _stateColor(CallState state) {
    switch (state) {
      case CallState.completed:
        return Colors.green;
      case CallState.rejected:
        return Colors.orange;
      case CallState.missed:
        return Colors.red;
    }
  }
}
