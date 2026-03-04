class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.avatarUrl,
    required this.about,
    required this.isOnline,
    required this.lastSeen,
  });

  final String id;
  final String name;
  final String phone;
  final String avatarUrl;
  final String about;
  final bool isOnline;
  final DateTime lastSeen;
}
