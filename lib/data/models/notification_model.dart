class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String time;
  final String avatarUrl;
  final bool isRead;
  final String type; // 'recent', 'earlier', 'archived'

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.avatarUrl,
    this.isRead = false,
    this.type = 'recent',
  });
}
