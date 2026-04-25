import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final screens = const [
    HomeScreen(),
    NotificationsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.purple,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}

//// ================= HOME =================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final statuses = ["Fresh", "Attention", "Spoiling", "Spoiled"];

  @override
  Widget build(BuildContext context) {
    final status = statuses[Random().nextInt(statuses.length)];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Spoiler Alert"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                "https://images.unsplash.com/photo-1542838132-92c53300491e",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            _statusCard(context, status),

            const SizedBox(height: 20),

            const Text("Trend Graph",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple)),

            const SizedBox(height: 8),

            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Text("Graph goes here")),
            ),

            const SizedBox(height: 20),

            const Text("Device Status",
                style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.circle, color: Colors.red, size: 10),
                  SizedBox(width: 8),
                  Text("Monitoring Active"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusCard(BuildContext context, String status) {
    Color color;
    String desc;
    String confidence;

    switch (status) {
      case "Fresh":
        color = Colors.green;
        desc = "Healthy and safe condition.";
        confidence = "High";
        break;
      case "Attention":
        color = Colors.amber;
        desc = "Freshness loss starting.";
        confidence = "Medium";
        break;
      case "Spoiling":
        color = Colors.orange;
        desc = "Approaching spoilage.";
        confidence = "Low";
        break;
      case "Spoiled":
        color = Colors.red;
        desc = "Likely spoiled.";
        confidence = "High";
        break;
      default:
        color = Colors.grey;
        desc = "";
        confidence = "";
    }

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("$status!", style: TextStyle(color: color)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(desc),
                const SizedBox(height: 10),
                Text("Prediction confidence: $confidence"),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Okay"),
              )
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Status", style: TextStyle(color: Colors.white)),
            const SizedBox(height: 6),
            Text(
              "$status!",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//// ================= NOTIFICATIONS =================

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
          _alertCard("High Ethylene Detected"),
          _alertCard("Temperature Rise Detected"),
          SizedBox(height: 20),
          Text("History", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          _alertCard("Ethylene spike detected"),
          _alertCard("Humidity drop detected"),
        ],
      ),
    );
  }
}

class _alertCard extends StatelessWidget {
  final String text;
  const _alertCard(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.orange),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}

//// ================= SETTINGS =================

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String alertLevel = "Spoiling";
  String alertTiming = "1 day before";
  String alertFreq = "Daily";
  String updateFreq = "6 hours";

  bool alertsEnabled = true;
  bool expanded1 = false;
  bool expanded2 = false;
  bool expanded3 = false;
  bool expanded4 = false;
  bool expanded5 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          _dropdownTile(
            title: "Alert Level",
            subtitle: alertLevel,
            expanded: expanded1,
            onTap: () => setState(() => expanded1 = !expanded1),
            children: ["Spoiled", "Spoiling", "Attention"],
            selected: alertLevel,
            onChanged: (v) => setState(() => alertLevel = v),
          ),

          _dropdownTile(
            title: "Alert Timing",
            subtitle: alertTiming,
            expanded: expanded2,
            onTap: () => setState(() => expanded2 = !expanded2),
            children: ["Same day", "1 day before", "2 days before"],
            selected: alertTiming,
            onChanged: (v) => setState(() => alertTiming = v),
          ),

          _dropdownTile(
            title: "Alert Frequency",
            subtitle: alertFreq,
            expanded: expanded3,
            onTap: () => setState(() => expanded3 = !expanded3),
            children: ["Once", "Daily"],
            selected: alertFreq,
            onChanged: (v) => setState(() => alertFreq = v),
          ),

          SwitchListTile(
            title: const Text("Sticker Maintenance Reminder"),
            value: alertsEnabled,
            onChanged: (v) => setState(() => alertsEnabled = v),
          ),

          _dropdownTile(
            title: "Image Update Frequency",
            subtitle: updateFreq,
            expanded: expanded4,
            onTap: () => setState(() => expanded4 = !expanded4),
            children: ["4 hours", "6 hours", "1 day"],
            selected: updateFreq,
            onChanged: (v) => setState(() => updateFreq = v),
          ),

          ListTile(
            title: const Text("How Freshness is Determined?"),
            onTap: () => _showInfo(context, "The System monitors overall freshness of the vegetable tray via visual indicators. It does not identify or track individual food items"),
          ),

          ListTile(
            title: const Text("Data & Privacy"),
            onTap: () => _showInfo(context, "The images are used only for freshness analysis and to improve the prediction model. The images are not shared with third parties."),
          ),
        ],
      ),
    );
  }

  Widget _dropdownTile({
    required String title,
    required String subtitle,
    required bool expanded,
    required VoidCallback onTap,
    required List<String> children,
    required String selected,
    required Function(String) onChanged,
  }) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: Icon(expanded ? Icons.expand_less : Icons.expand_more),
          onTap: onTap,
        ),
        if (expanded)
          Column(
            children: children.map((e) {
              return RadioListTile(
                title: Text(e),
                value: e,
                groupValue: selected,
                onChanged: (v) => onChanged(v.toString()),
              );
            }).toList(),
          ),
      ],
    );
  }

  void _showInfo(BuildContext context, String text) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Okay"),
          )
        ],
      ),
    );
  }
}