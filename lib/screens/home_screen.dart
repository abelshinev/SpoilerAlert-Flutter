import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../widgets/status_card.dart';
import '../services/graphing_service.dart';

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📸 Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/homepage.jpg",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 16),

              // 📊 Status Card
              StatusCard(status: status),

              const SizedBox(height: 20),

              // 📈 Title
              const Text(
                "Trend Graph",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),

              const SizedBox(height: 8),

              // 📉 Graph
              FutureBuilder<List<DataPoint>>(
                future: GraphingService.fetchData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SizedBox(
                      height: 120,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (snapshot.hasError) {
                    print("GRAPH ERROR: ${snapshot.error}");
                    return const Text("Error loading graph");
                  }

                  final data = snapshot.data!;

                  return SizedBox(
                    height: 160,
                    child: LineChart(
                      LineChartData(
                        minY: 0,
                        maxY: 4,
                        gridData: FlGridData(show: true),
                        borderData: FlBorderData(show: false),

                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                int index = value.toInt();
                                if (index < 0 || index >= data.length) {
                                  return const SizedBox();
                                }
                                return Text(data[index].day);
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              reservedSize: 70,
                              getTitlesWidget: (value, meta) {
                                switch (value.toInt()) {
                                  case 0:
                                    return const Text("Fresh");
                                  case 1:
                                    return const Text("Attention");
                                  case 2:
                                    return const Text("Spoiling");
                                  case 3:
                                    return const Text("Spoiled");
                                  default:
                                    return const SizedBox();
                                }
                              },
                            ),
                          ),
                        ),

                        lineBarsData: [
                          LineChartBarData(
                            spots: List.generate(
                              data.length,
                                  (i) => FlSpot(
                                i.toDouble(),
                                data[i].value.toDouble(),
                              ),
                            ),
                            isCurved: true,
                            gradient: const LinearGradient(
                              colors: [
                                Colors.green,
                                Colors.yellow,
                                Colors.orange,
                                Colors.red,
                              ],
                            ),
                            barWidth: 3,
                            dotData: FlDotData(show: false),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // 🔧 Device Status
              const Text(
                "Device Status",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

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
      ),
    );
  }
}