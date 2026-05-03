import 'dart:convert';
import 'package:flutter/services.dart';

class DataPoint {
  final String day;
  final int value;

  DataPoint(this.day, this.value);
}

class GraphingService {
  static Future<List<DataPoint>> fetchData() async {
    try {
      final jsonString =
      await rootBundle.loadString('assets/data/spoilage_data.json');

      final Map<String, dynamic> jsonData = json.decode(jsonString);

      final List<dynamic> points = jsonData['points'];

      return points
          .map((e) => DataPoint(
        e['day'] as String,
        e['value'] as int,
      ))
          .toList();
    } catch (e) {
      print("GRAPH SERVICE ERROR: $e");
      rethrow;
    }
  }
}