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

  double updateHours = 6; // slider value

  bool alertsEnabled = true;

  bool expanded1 = false;
  bool expanded2 = false;
  bool expanded3 = false;
  bool expanded4 = false;

  String get updateDisplay {
    if (updateHours == 24) return "1 day";
    return "${updateHours.round()} hours";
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Settings"),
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
            onChanged: (v) => setState(() => alertLevel = v),
          ),

          /// ALERT TIMING
          DropdownTile(
            title: "Alert Timing",
            subtitle: alertTiming,
            expanded: expanded2,
            onTap: () => setState(() => expanded2 = !expanded2),
            options: ["Same day", "1 day before", "2 days before"],
            selected: alertTiming,
            onChanged: (v) => setState(() => alertTiming = v),
          ),

          /// ALERT FREQUENCY
          DropdownTile(
            title: "Alert Frequency",
            subtitle: alertFreq,
            expanded: expanded3,
            onTap: () => setState(() => expanded3 = !expanded3),
            options: ["Once", "Daily"],
            selected: alertFreq,
            onChanged: (v) => setState(() => alertFreq = v),
          ),

          /// SWITCH
          SwitchListTile(
            title: const Text("Sticker Maintenance Reminder"),
            value: alertsEnabled,
            activeColor: Colors.purple,
            onChanged: (v) => setState(() => alertsEnabled = v),
          ),

          /// 🔥 NEW: SLIDER VERSION (REPLACES DROPDOWN)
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
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Recommendation text
                        const Text(
                          "4–6 hours is best",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// Slider
                        Slider(
                          value: updateHours,
                          min: 1,
                          max: 24,
                          divisions: 23,
                          activeColor: Colors.purple,
                          label: updateDisplay,
                          onChanged: (value) {
                            setState(() {
                              updateHours = value;
                            });
                          },
                        ),

                        /// Labels
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              "The system monitors overall freshness of the vegetable tray via visual indicators. It does not identify or track individual food items.",
            ),
          ),

          ListTile(
            title: const Text("Data & Privacy"),
            onTap: () => _showInfo(
              context,
              "Images are used only for freshness analysis and improving predictions. They are not shared with third parties.",
            ),
          ),
        ],
      ),
    );
  }
}
