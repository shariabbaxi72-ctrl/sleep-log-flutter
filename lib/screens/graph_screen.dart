import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sleep_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/sleep_chart.dart';

class GraphScreen extends ConsumerWidget {
  const GraphScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sleepControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sleep Graph')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Average: ${state.avgHours.toStringAsFixed(1)}h / night',
                style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(20)),
              child: SleepChart(summary: state.weeklySummary, height: 300),
            ),
          ],
        ),
      ),
    );
  }
}