import 'package:flutter/material.dart';

import '../models/user_settings.dart';
import '../services/api_service.dart';
import '../widgets/dropdown_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // ── STATE VARIABLES ─────────────────────────────

  String alertLevel = "Spoiling";
  String alertTiming = "1 day before";
  String alertFreq = "Daily";

  bool alertsEnabled = true;

  double updateHours = 6;

  bool expanded1 = false;
  bool expanded2 = false;
  bool expanded3 = false;
  bool expanded4 = false;

  bool _isLoading = true;

  // ── DISPLAY ─────────────────────────────────────

  String get updateDisplay => "${updateHours.toInt()} hours";

  // ── INIT ────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // ── LOAD FROM BACKEND ───────────────────────────

  Future<void> _loadSettings() async {
    try {
      final settings = await ApiService.instance.getSettings();

      setState(() {
        alertLevel = settings.alertLevel;
        alertTiming = settings.alertTiming;
        alertFreq = settings.alertFrequency;
        updateHours = settings.updateFrequencyHours.toDouble();

        _isLoading = false;
      });
    } catch (e) {
      print("Failed to load settings: $e");
      _isLoading = false;
    }
  }

  // ── SAVE TO BACKEND ─────────────────────────────

  Future<void> _updateSettings() async {
    final settings = UserSettings(
      alertLevel: alertLevel,
      alertTiming: alertTiming,
      alertFrequency: alertFreq,
      updateFrequencyHours: updateHours.toInt(),
    );

    try {
      await ApiService.instance.updateSettings(settings);
      print("Settings updated");
    } catch (e) {
      print("Failed to update settings: $e");
    }
  }

  // ── UI ──────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// ALERT LEVEL
          DropdownTile(
            title: "Alert Level",
            subtitle: alertLevel,
            expanded: expanded1,
            onTap: () => setState(() => expanded1 = !expanded1),
            options: ["Spoiled", "Spoiling", "Attention"],
            selected: alertLevel,
            onChanged: (v) async {
              setState(() => alertLevel = v);
              await _updateSettings();
            },
          ),

          /// ALERT TIMING
          DropdownTile(
            title: "Alert Timing",
            subtitle: alertTiming,
            expanded: expanded2,
            onTap: () => setState(() => expanded2 = !expanded2),
            options: ["Same day", "1 day before", "2 days before"],
            selected: alertTiming,
            onChanged: (v) async {
              setState(() => alertTiming = v);
              await _updateSettings();
            },
          ),

          /// ALERT FREQUENCY
          DropdownTile(
            title: "Alert Frequency",
            subtitle: alertFreq,
            expanded: expanded3,
            onTap: () => setState(() => expanded3 = !expanded3),
            options: ["Once", "Daily"],
            selected: alertFreq,
            onChanged: (v) async {
              setState(() => alertFreq = v);
              await _updateSettings();
            },
          ),

          /// SWITCH
          SwitchListTile(
            title: const Text("Sticker Maintenance Reminder"),
            value: alertsEnabled,
            activeThumbColor: Colors.purple,
            onChanged: (v) async {
              setState(() => alertsEnabled = v);
              await _updateSettings();
            },
          ),

          /// IMAGE UPDATE FREQUENCY
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  title: const Text("Image Update Frequency"),
                  subtitle: Text(updateDisplay),
                  trailing: Icon(
                    expanded4
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                  onTap: () {
                    setState(() {
                      expanded4 = !expanded4;
                    });
                  },
                ),

                if (expanded4)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "4–6 hours is best",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Slider(
                          value: updateHours,
                          min: 1,
                          max: 24,
                          divisions: 23,
                          activeColor: Colors.purple,
                          label: updateDisplay,
                          onChanged: (value) async {
                            setState(() {
                              updateHours = value;
                            });
                            await _updateSettings();
                          },
                        ),

                        const Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text("1 hr"),
                            Text("1 day"),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          /// INFO
          ListTile(
            title: const Text("How Freshness is Determined?"),
            onTap: () => _showInfo(
              context,
              "The system monitors overall freshness of the vegetable tray via visual indicators. It does not track individual items.",
            ),
          ),

          ListTile(
            title: const Text("Data & Privacy"),
            onTap: () => _showInfo(
              context,
              "Images are used only for freshness analysis and improving predictions.",
            ),
          ),
        ],
      ),
    );
  }

  // ── INFO POPUP ──────────────────────────────────

  void _showInfo(BuildContext context, String text) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}