import 'dart:async';
import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../models/notification_item.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late Future<NotificationsData> _notificationsFuture;
  late Timer _timer;

  final String deviceId = "TEST_DEV_001"; // 🔥 change later when needed

  @override
  void initState() {
    super.initState();
    _loadNotifications();
// 🔁 Auto refresh every 5 seconds
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
    _loadNotifications();
    });
  }

  void _loadNotifications() {
    setState(() {
      _notificationsFuture =
          ApiService.instance.getNotifications(deviceId);
    });
  }

  Future<void> _refresh() async {
    _loadNotifications();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NotificationsData>(
      future: _notificationsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
        return Scaffold(
        appBar: AppBar(title: const Text("Notifications")),
        body: Center(child: Text("Error: ${snapshot.error}")),
        );
        }

        final notifications = snapshot.data!.notifications;

        final alerts = notifications
            .where((n) => n.type == "critical" || n.type == "warning")
            .toList();

        final history =
        notifications.where((n) => n.type == "info").toList();

        return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple,
        elevation: 0,
        ),
        body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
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
        ),
        );
      },
    );

  }

// ── UI COMPONENTS ─────────────────────────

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

  Widget _cardGroup(List<NotificationItem> items) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Text("No notifications"),
      );
    }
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

  Widget _notificationTile(NotificationItem data) {
    IconData icon;
    Color iconColor;
    switch (data.type) {
    case "critical":
    icon = Icons.error_outline;
    iconColor = Colors.red;
    break;
    case "warning":
    icon = Icons.warning_amber_rounded;
    iconColor = Colors.orange;
    break;
    default:
    icon = Icons.notifications;
    iconColor = Colors.blue;
    }

    return Padding(
    padding: const EdgeInsets.all(14),
    child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Icon(icon, color: iconColor, size: 26),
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
    data.message,
    style: const TextStyle(color: Colors.black87),
    ),
    const SizedBox(height: 6),
    Text(
    data.timestamp,
    style: const TextStyle(
    fontSize: 12,
    color: Colors.grey,
    ),
    ),
    ],
    ),
    ),

    const SizedBox(width: 10),

    ClipRRect(
    borderRadius: BorderRadius.circular(8),
    child: Image.asset(
    "assets/veggies.png",
    width: 60,
    height: 60,
    fit: BoxFit.cover,
    ),
    ),
    ],
    ),
    );


  }
}

