import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/status_card.dart';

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

            StatusCard(status: status),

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
}