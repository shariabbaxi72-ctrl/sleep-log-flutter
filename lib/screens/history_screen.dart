import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/sleep_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/sleep_chart.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sleepControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sleep History')),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: () => ref.read(sleepControllerProvider.notifier).loadData(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Last 7 Days',
                      style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  SleepChart(summary: state.weeklySummary),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('All Entries',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            if (state.history.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: Center(child: Text('No entries yet', style: TextStyle(color: AppColors.textSecondary))),
              ),
            ...state.history.map((e) => Dismissible(
              key: Key(e.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.delete_rounded, color: Colors.white),
              ),
              onDismissed: (_) => ref.read(sleepControllerProvider.notifier).deleteEntry(e.id),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.nightlight_round, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(DateFormat('EEEE, dd MMM').format(e.wakeTime),
                              style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(
                            '${DateFormat('hh:mm a').format(e.sleepTime)} → ${DateFormat('hh:mm a').format(e.wakeTime)}',
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Text('${e.totalHours}h',
                        style:
                        const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}