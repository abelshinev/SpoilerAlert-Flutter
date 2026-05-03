import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final String status;
  final double confidence;

  const StatusCard({super.key, required this.status,required this.confidence});

  @override
  Widget build(BuildContext context) {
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
