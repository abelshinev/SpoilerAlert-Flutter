class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String type;
  final String timestamp;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }
}

class NotificationsData {
  final List<NotificationItem> notifications;

  NotificationsData({required this.notifications});

  factory NotificationsData.fromJson(Map<String, dynamic> json) {
    var list = json['notifications'] as List;
    List<NotificationItem> items =
    list.map((e) => NotificationItem.fromJson(e)).toList();

    return NotificationsData(notifications: items);
  }
}