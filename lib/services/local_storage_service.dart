import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const _pendingKey = 'pending_sleep_time';

  Future<void> savePendingSleepTime(DateTime time) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pendingKey, time.toIso8601String());
  }

  Future<DateTime?> getPendingSleepTime() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_pendingKey);
    if (value == null) return null;
    return DateTime.parse(value);
  }

  Future<void> clearPendingSleepTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pendingKey);
  }
}