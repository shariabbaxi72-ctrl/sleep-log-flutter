// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../models/sleep_entry.dart';
// import '../models/daily_summary.dart';
//
// class ApiService {
//   static const String baseUrl = 'http://192.168.1.9:5000/api/sleep';
//   static const String userId = 'demo_user';
//
//   Future<SleepEntry> addEntry(DateTime sleepTime, DateTime wakeTime) async {
//     final res = await http.post(
//       Uri.parse('$baseUrl/add'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'userId': userId,
//         'sleepTime': sleepTime.toIso8601String(),
//         'wakeTime': wakeTime.toIso8601String(),
//       }),
//     );
//     if (res.statusCode == 201) {
//       return SleepEntry.fromJson(jsonDecode(res.body));
//     }
//     throw Exception('Failed to add entry');
//   }
//
//   Future<List<SleepEntry>> getHistory() async {
//     final res = await http.get(Uri.parse('$baseUrl/history/$userId'));
//     if (res.statusCode == 200) {
//       List data = jsonDecode(res.body);
//       return data.map((e) => SleepEntry.fromJson(e)).toList();
//     }
//     throw Exception('Failed to load history');
//   }
//
//   Future<List<DailySummary>> getWeeklySummary() async {
//     final res = await http.get(Uri.parse('$baseUrl/weekly-summary/$userId'));
//     if (res.statusCode == 200) {
//       List data = jsonDecode(res.body);
//       return data.map((e) => DailySummary.fromJson(e)).toList();
//     }
//     throw Exception('Failed to load weekly summary');
//   }
//
//   Future<void> deleteEntry(String id) async {
//     final res = await http.delete(Uri.parse('$baseUrl/$id'));
//     if (res.statusCode != 200) throw Exception('Failed to delete');
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sleep_entry.dart';
import '../models/daily_summary.dart';

class ApiService {
  static const String baseUrl = 'https://sleep-log-api.bonto.run/api/sleep';
  static const String userId = 'demo_user';
  static const Duration _timeout = Duration(seconds: 25);

  Future<SleepEntry> addEntry(DateTime sleepTime, DateTime wakeTime) async {
    final localDate =
        '${wakeTime.year}-${wakeTime.month.toString().padLeft(2, '0')}-${wakeTime.day.toString().padLeft(2, '0')}';

    final res = await http
        .post(
      Uri.parse('$baseUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'sleepTime': sleepTime.toUtc().toIso8601String(), // ✅ fix: .toUtc() add kiya
        'wakeTime': wakeTime.toUtc().toIso8601String(),   // ✅ fix: .toUtc() add kiya
        'localDate': localDate,
      }),
    )
        .timeout(_timeout);
    if (res.statusCode == 201) return SleepEntry.fromJson(jsonDecode(res.body));
    throw Exception('Failed to add entry');
  }
  Future<List<SleepEntry>> getHistory() async {
    final res = await http.get(Uri.parse('$baseUrl/history/$userId')).timeout(_timeout);
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => SleepEntry.fromJson(e)).toList();
    }
    throw Exception('Failed to load history');
  }

  Future<List<DailySummary>> getWeeklySummary() async {
    final res = await http.get(Uri.parse('$baseUrl/weekly-summary/$userId')).timeout(_timeout);
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => DailySummary.fromJson(e)).toList();
    }
    throw Exception('Failed to load weekly summary');
  }

  Future<void> deleteEntry(String id) async {
    final res = await http.delete(Uri.parse('$baseUrl/$id')).timeout(_timeout);
    if (res.statusCode != 200) throw Exception('Failed to delete');
  }
}