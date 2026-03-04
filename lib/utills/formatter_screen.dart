String hhmm(DateTime dt) {
  final hour = dt.hour.toString().padLeft(2, '0');
  final minute = dt.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String dayOrTime(DateTime dt) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(dt.year, dt.month, dt.day);
  if (today == date) {
    return hhmm(dt);
  }
  if (today.difference(date).inDays == 1) {
    return 'Yesterday';
  }
  return '${dt.day}/${dt.month}/${dt.year % 100}';
}
