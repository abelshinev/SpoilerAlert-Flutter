import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../services/api_service.dart';
import '../models/freshness_status.dart';
import '../models/trend_data.dart';
import '../widgets/status_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<FreshnessStatus> _statusFuture;
  late Future<TrendData> _trendFuture;
  late Future _deviceFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _statusFuture = ApiService.instance.getFreshnessStatus();
    _trendFuture = ApiService.instance.getTrend();
    _deviceFuture = ApiService.instance.getDeviceStatus();
  }

  Future<void> _refresh() async {
    setState(() {
      _loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Spoiler Alert"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 📸 IMAGE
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

                /// 🔥 STATUS (FROM BACKEND)
                FutureBuilder<FreshnessStatus>(
                  future: _statusFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 80,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (snapshot.hasError) {
                      return Text("Status Error: ${snapshot.error}");
                    }

                    final data = snapshot.data!;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      StatusCard(
                      status: data.status,
                      confidence: data.confidence,
                    ),

                        const SizedBox(height: 6),

                        Text(
                          "Confidence: ${(data.confidence * 100).toStringAsFixed(0)}%",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                /// 📊 GRAPH TITLE
                const Text(
                  "Trend Graph",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),

                const SizedBox(height: 8),

                /// 📈 GRAPH (FROM BACKEND)
                FutureBuilder<TrendData>(
                  future: _trendFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 160,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (snapshot.hasError) {
                      return Text("Graph Error: ${snapshot.error}");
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
                                  if (index < 0 ||
                                      index >= data.points.length) {
                                    return const SizedBox();
                                  }
                                  return Text(data.points[index].day);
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
                                data.points.length,
                                    (i) => FlSpot(
                                  i.toDouble(),
                                  data.points[i].value.toDouble(),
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

                /// 🔧 DEVICE STATUS
                FutureBuilder(
                  future: _deviceFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    }

                    if (snapshot.hasError) {
                      return const Text("Device status unavailable");
                    }

                    final device = snapshot.data!;

                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.circle,
                            color: device.isOnline
                                ? Colors.green
                                : Colors.red,
                            size: 10,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            device.isOnline
                                ? "Monitoring Active"
                                : "Device Offline",
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}