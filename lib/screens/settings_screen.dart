import 'package:flutter/material.dart';
import '../widgets/dropdown_tile.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          DropdownTile(
            title: "Alert Level",
            subtitle: alertLevel,
            expanded: expanded1,
            onTap: () => setState(() => expanded1 = !expanded1),
            options: ["Spoiled", "Spoiling", "Attention"],
            selected: alertLevel,
            onChanged: (v) => setState(() => alertLevel = v),
          ),

          SwitchListTile(
            title: const Text("Sticker Maintenance Reminder"),
            value: alertsEnabled,
            onChanged: (v) => setState(() => alertsEnabled = v),
          ),
        ],
      ),
    );
  }
}