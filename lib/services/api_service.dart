import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
from fastapi import Query
import '../models/freshness_status.dart';
import '../models/trend_data.dart';
import '../models/notification_item.dart';
import '../models/user_settings.dart';
import '../models/device_status.dart';

class ApiService {
  // 🔥 UPDATED BASE URL
  static const bool useLocal = true;

  static String get BASE_URL => useLocal
      ? 'http://10.0.2.2:8000'
      : 'https://spoileralert-5ryg.onrender.com';

  static ApiService? _instance;
  static ApiService get instance => _instance ??= ApiService._();
  ApiService._();

  // ── HEADERS ───────────────────────────────────────────────────────────────

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
  };

  // ── ERROR HANDLING ────────────────────────────────────────────────────────

  void _checkStatus(http.Response response) {
    if (response.statusCode >= 400) {
      final body = jsonDecode(response.body);
      throw Exception(body['detail'] ?? 'Something went wrong');
    }
  }

  // ── HOME / FRESHNESS ──────────────────────────────────────────────────────

  Future<FreshnessStatus> getFreshnessStatus() async {
    final url = Uri.parse('$BASE_URL/api/status');

    final response = await http.get(url);

    print("STATUS URL: $url");
    print("STATUS BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Failed to load status');
    }

    return FreshnessStatus.fromJson(jsonDecode(response.body));
  }

  Future<TrendData> getTrend() async {
    final url = Uri.parse('$BASE_URL/api/trend');

    final response = await http.get(url);

    print("TREND URL: $url");
    print("TREND BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Failed to load trend');
    }

    return TrendData.fromJson(jsonDecode(response.body));
  }

  // ── IMAGE → ML ────────────────────────────────────────────────────────────

  Future<void> uploadAndPredict(File imageFile) async {
    final uri = Uri.parse('$BASE_URL/api/predict');

    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

    final streamed = await request.send().timeout(const Duration(seconds: 30));
    final response = await http.Response.fromStream(streamed);

    _checkStatus(response);
  }

  // ── NOTIFICATIONS ─────────────────────────────────────────────────────────

  Future<NotificationsData> getNotifications(String deviceId) async {
    final url = Uri.parse('$BASE_URL/api/notifications?device_id=$deviceId');

    final response = await http.get(url);

    print("NOTIF URL: $url");
    print("NOTIF RESPONSE: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Failed to load notifications');
    }

    return NotificationsData.fromJson(jsonDecode(response.body));
  }

  Future<void> markNotificationRead(String id) async {
    await http.post(
      Uri.parse('$BASE_URL/api/notifications/$id/read'),
      headers: _headers,
    );
  }

  // ── SETTINGS ──────────────────────────────────────────────────────────────

  Future<UserSettings> getSettings() async {
    final response = await http
        .get(
      Uri.parse('$BASE_URL/api/settings'),
      headers: _headers,
    )
        .timeout(const Duration(seconds: 15));

    _checkStatus(response);

    return UserSettings.fromJson(jsonDecode(response.body));
  }

  Future<UserSettings> updateSettings(UserSettings settings) async {
    final response = await http
        .put(
      Uri.parse('$BASE_URL/api/settings'),
      headers: _headers,
      body: jsonEncode(settings.toJson()),
    )
        .timeout(const Duration(seconds: 15));

    _checkStatus(response);

    return UserSettings.fromJson(jsonDecode(response.body));
  }

  // ── DEVICE STATUS ─────────────────────────────────────────────────────────

  Future<DeviceStatus> getDeviceStatus() async {
    final response = await http
        .get(
      Uri.parse('$BASE_URL/api/device-status'),
    )
        .timeout(const Duration(seconds: 15));

    _checkStatus(response);

    return DeviceStatus.fromJson(jsonDecode(response.body));
  }

  // ── IMAGE URL HELPER ──────────────────────────────────────────────────────

  String fullImageUrl(String relativePath) {
    if (relativePath.startsWith('http')) return relativePath;
    return '$BASE_URL$relativePath';
  }
}