class StatusUpdate {
  const StatusUpdate({
    required this.id,
    required this.userId,
    required this.userName,
    required this.imageUrl,
    required this.caption,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String userName;
  final String imageUrl;
  final String caption;
  final DateTime createdAt;
}

enum CallType { voice, video }

enum CallState { missed, completed, rejected }

class CallLog {
  const CallLog({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.type,
    required this.state,
    required this.time,
  });

  final String id;
  final String title;
  final String imageUrl;
  final CallType type;
  final CallState state;
  final DateTime time;
}
