import 'package:flutter/material.dart';
import '../widgets/alert_card.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text("Alerts", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          AlertCard("High Ethylene Detected"),
          AlertCard("Temperature Rise Detected"),
          SizedBox(height: 20),
          Text("History", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          AlertCard("Ethylene spike detected"),
          AlertCard("Humidity drop detected"),
        ],
      ),
    );
  }
}
