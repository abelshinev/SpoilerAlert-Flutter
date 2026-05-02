import 'dart:math';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = _generateNotifications(3);
    final history = _generateNotifications(2);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("Alerts"),
            const SizedBox(height: 10),
            _cardGroup(alerts),

            const SizedBox(height: 25),

            _sectionTitle("History"),
            const SizedBox(height: 10),
            _cardGroup(history),
          ],
        ),
      ),
    );
  }

  //// ================= UI PARTS =================

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.purple,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _cardGroup(List<_NotificationData> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: items
            .map((e) => Column(
          children: [
            _notificationTile(e),
            if (e != items.last)
              const Divider(height: 1, thickness: 1),
          ],
        ))
            .toList(),
      ),
    );
  }

  Widget _notificationTile(_NotificationData data) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, color: data.iconColor, size: 26),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.description,
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset("assets/veggies.png",
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
    ),
        ],
      ),
    );
  }

  //// ================= DATA =================

  static final List<_NotificationData> allNotifications = [
    _NotificationData(
      title: "Reminder",
      description:
      "The vegetable tray is moving toward the attention stage. Planning to use the vegetables soon is recommended.",
      icon: Icons.notifications_active_outlined,
      iconColor: Colors.orange,
    ),
    _NotificationData(
      title: "Freshness changing",
      description:
      "Early signs of freshness loss have been observed in the vegetable tray.",
      icon: Icons.notifications_active_outlined,
      iconColor: Colors.orange,
    ),
    _NotificationData(
      title: "Attention needed",
      description:
      "The vegetables in your tray may start spoiling in the next 2 days.",
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.deepOrange,
    ),
    _NotificationData(
      title: "Spoilage Warning",
      description:
      "The vegetable tray is likely spoiling. Please inspect and clean the tray if needed.",
      icon: Icons.error_outline,
      iconColor: Colors.red,
    ),
  ];

  List<_NotificationData> _generateNotifications(int count) {
    final random = Random();
    final shuffled = List<_NotificationData>.from(allNotifications)
      ..shuffle(random);

    return shuffled.take(count).toList();
  }
}

//// ================= MODEL =================

class _NotificationData {
  final String title;
  final String description;
  final IconData icon;
  final Color iconColor;

  _NotificationData({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconColor,
  });
}