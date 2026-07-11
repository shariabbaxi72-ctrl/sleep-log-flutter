import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/sleep_controller.dart';
import '../theme/app_theme.dart';

class SleepScheduleScreen extends ConsumerWidget {
  const SleepScheduleScreen({super.key});

  // Sleep time pick karne ke liye — hamesha "abhi" ke din pe
  Future<DateTime?> _pickSleepTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(data: AppTheme.darkTheme, child: child!),
    );
    if (time == null) return null;
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, time.hour, time.minute);
  }

  // Wake time pick karne ke liye — sleep time se compare karke sahi date lagata hai
  Future<DateTime?> _pickWakeTime(BuildContext context, DateTime sleepTime) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(data: AppTheme.darkTheme, child: child!),
    );
    if (time == null) return null;

    // ✅ Pehle sleep time wale din pe wake time banao
    DateTime wake = DateTime(sleepTime.year, sleepTime.month, sleepTime.day, time.hour, time.minute);

    // ✅ Agar wake time, sleep time se pehle/same aa raha hai, matlab ye agle din ka hai
    if (!wake.isAfter(sleepTime)) {
      wake = wake.add(const Duration(days: 1));
    }

    return wake;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sleepControllerProvider);
    final pending = state.pendingSleepTime;

    return Scaffold(
      appBar: AppBar(title: const Text('Sleep Schedule')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(28),
                decoration: const BoxDecoration(
                  color: AppColors.cardDark,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  pending == null ? Icons.bedtime_outlined : Icons.wb_sunny_rounded,
                  size: 64,
                  color: pending == null ? AppColors.primary : AppColors.secondary,
                ),
              ),
              const SizedBox(height: 28),
              if (pending == null) ...[
                const Text('Ready to sleep?',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                const Text('Select the time you are going to sleep',
                    style: TextStyle(color: AppColors.textSecondary), textAlign: TextAlign.center),
                const SizedBox(height: 32),
                _actionButton(
                  label: 'Start Sleep',
                  icon: Icons.nightlight_round,
                  color: Colors.white,
                  onPressed: () async {
                    final time = await _pickSleepTime(context);
                    if (time != null) {
                      await ref.read(sleepControllerProvider.notifier).startSleep(time);
                    }
                  },
                ),
              ] else ...[
                const Text('Sleeping since', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                const SizedBox(height: 6),
                Text(DateFormat('hh:mm a, dd MMM').format(pending),
                    style: const TextStyle(color: AppColors.textPrimary, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                _actionButton(
                  label: 'Wake Up',
                  icon: Icons.wb_sunny_rounded,
                  color: AppColors.secondary,
                  onPressed: () async {
                    final time = await _pickWakeTime(context, pending);
                    if (time != null) {
                      await ref.read(sleepControllerProvider.notifier).wakeUp(time);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(content: Text('Sleep entry saved ✅')));
                        Navigator.pop(context);
                      }
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => ref.read(sleepControllerProvider.notifier).cancelSleep(),
                  child: const Text('Cancel this session', style: TextStyle(color: AppColors.textSecondary)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionButton(
      {required String label, required IconData icon, required Color color, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}