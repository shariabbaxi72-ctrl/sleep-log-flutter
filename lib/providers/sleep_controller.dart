import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import 'sleep_state.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
final localStorageProvider = Provider<LocalStorageService>((ref) => LocalStorageService());

final sleepControllerProvider =
StateNotifierProvider<SleepController, SleepState>((ref) {
  return SleepController(
    ref.read(apiServiceProvider),
    ref.read(localStorageProvider),
  );
});

class SleepController extends StateNotifier<SleepState> {
  final ApiService _api;
  final LocalStorageService _local;

  SleepController(this._api, this._local) : super(SleepState()) {
    _init();
  }

  Future<void> _init() async {
    final pending = await _local.getPendingSleepTime();
    state = state.copyWith(pendingSleepTime: pending);
    await loadData();
  }

  Future<void> loadData() async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final history = await _api.getHistory();
      final weekly = await _api.getWeeklySummary();
      state = state.copyWith(history: history, weeklySummary: weekly, loading: false, clearError: true);
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: 'Connection failed. Check your WiFi/cable and backend server.',
      );
    }
  }

  Future<void> startSleep(DateTime time) async {
    await _local.savePendingSleepTime(time);
    state = state.copyWith(pendingSleepTime: time);
  }

  Future<void> cancelSleep() async {
    await _local.clearPendingSleepTime();
    state = state.copyWith(clearPending: true);
  }

  Future<void> wakeUp(DateTime wakeTime) async {
    if (state.pendingSleepTime == null) return;
    await _api.addEntry(state.pendingSleepTime!, wakeTime);
    await _local.clearPendingSleepTime();
    state = state.copyWith(clearPending: true);
    await loadData();
  }

  Future<void> deleteEntry(String id) async {
    await _api.deleteEntry(id);
    await loadData();
  }
}