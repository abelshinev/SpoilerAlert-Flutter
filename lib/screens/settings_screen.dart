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

          DropdownTile(
            title: "Alert Level",
            subtitle: alertLevel,
            expanded: expanded1,
            onTap: () => setState(() => expanded1 = !expanded1),
            options: ["Spoiled", "Spoiling", "Attention"],
            selected: alertLevel,
            onChanged: (v) => setState(() => alertLevel = v),
          ),

          DropdownTile(
            title: "Alert Timing",
            subtitle: alertTiming,
            expanded: expanded2,
            onTap: () => setState(() => expanded2 = !expanded2),
            options: ["Same day", "1 day before", "2 days before"],
            selected: alertTiming,
            onChanged: (v) => setState(() => alertTiming = v),
          ),

          DropdownTile(
            title: "Alert Frequency",
            subtitle: alertFreq,
            expanded: expanded3,
            onTap: () => setState(() => expanded3 = !expanded3),
            options: ["Once", "Daily"],
            selected: alertFreq,
            onChanged: (v) => setState(() => alertFreq = v),
          ),

          SwitchListTile(
            title: const Text("Sticker Maintenance Reminder"),
            value: alertsEnabled,
            onChanged: (v) => setState(() => alertsEnabled = v),
          ),
        

          DropdownTile(
            title: "Image Update Frequency",
            subtitle: updateFreq,
            expanded: expanded4,
            onTap: () => setState(() => expanded4 = !expanded4),
            options: ["4 hours", "6 hours", "1 day"],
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
}
