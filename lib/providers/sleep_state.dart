import '../models/sleep_entry.dart';
import '../models/daily_summary.dart';

class SleepState {
  final List<SleepEntry> history;
  final List<DailySummary> weeklySummary;
  final DateTime? pendingSleepTime;
  final bool loading;
  final String? error;

  SleepState({
    this.history = const [],
    this.weeklySummary = const [],
    this.pendingSleepTime,
    this.loading = true,
    this.error,
  });

  double get avgHours {
    if (weeklySummary.isEmpty) return 0;
    return weeklySummary.map((e) => e.totalHours).reduce((a, b) => a + b) /
        weeklySummary.length;
  }

  SleepState copyWith({
    List<SleepEntry>? history,
    List<DailySummary>? weeklySummary,
    DateTime? pendingSleepTime,
    bool clearPending = false,
    bool? loading,
    String? error,
    bool clearError = false,
  }) {
    return SleepState(
      history: history ?? this.history,
      weeklySummary: weeklySummary ?? this.weeklySummary,
      pendingSleepTime: clearPending ? null : (pendingSleepTime ?? this.pendingSleepTime),
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}