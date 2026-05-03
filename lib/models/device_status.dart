class DeviceStatus {
  final bool isOnline;
  final String lastSeen;

  DeviceStatus({
    required this.isOnline,
    required this.lastSeen,
  });

  factory DeviceStatus.fromJson(Map<String, dynamic> json) {
    return DeviceStatus(
      isOnline: json['is_online'] ?? false,
      lastSeen: json['last_seen'] ?? '',
    );
  }
}