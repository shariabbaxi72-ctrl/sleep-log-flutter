// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import '../providers/sleep_controller.dart';
// import '../providers/theme_provider.dart';
// import '../theme/app_theme.dart';
// import 'sleep_schedule_screen.dart';
// import 'history_screen.dart';
// import 'graph_screen.dart';
//
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(sleepControllerProvider);
//
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text('Sleep Tracker'),
//           actions: [
//             Consumer(
//               builder: (context, ref, _) {
//                 final mode = ref.watch(themeModeProvider);
//                 final isDark = mode == ThemeMode.dark;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: GestureDetector(
//                     onTap: () => ref.read(themeModeProvider.notifier).state = isDark ? ThemeMode.light : ThemeMode.dark,
//                     child: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: const LinearGradient(colors: [AppColors.gradientStart, AppColors.gradientEnd]),
//                         boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.6), blurRadius: 12, spreadRadius: 1)],
//                       ),
//                       child: Icon(isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded, color: Colors.white, size: 20),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//
//
//
//          body : RefreshIndicator(
//         onRefresh: () => ref.read(sleepControllerProvider.notifier).loadData(),
//         child: ListView(
//           padding: const EdgeInsets.all(20),
//           children: [
//             if (state.pendingSleepTime != null)
//               Container(
//                 margin: const EdgeInsets.only(bottom: 20),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: AppColors.secondary.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.bedtime, color: AppColors.secondary),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         'Currently sleeping since ${DateFormat('hh:mm a').format(state.pendingSleepTime!)}',
//                         style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             _dashboardButton(
//               context,
//               title: 'Sleep Schedule',
//               subtitle: state.pendingSleepTime == null ? 'Start tracking your sleep' : 'Tap to wake up',
//               icon: Icons.bedtime_rounded,
//               color: AppColors.primary,
//               onTap: () => Navigator.push(
//                   context, MaterialPageRoute(builder: (_) => const SleepScheduleScreen())),
//             ),
//             const SizedBox(height: 16),
//             _dashboardButton(
//               context,
//               title: 'Sleep History',
//               subtitle: '${state.history.length} entries recorded',
//               icon: Icons.history_rounded,
//               color: AppColors.secondary,
//               onTap: () =>
//                   Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
//             ),
//             const SizedBox(height: 16),
//             _dashboardButton(
//               context,
//               title: 'Sleep Graph',
//               subtitle: 'Avg ${state.avgHours.toStringAsFixed(1)}h last 7 days',
//               icon: Icons.bar_chart_rounded,
//               color: const Color(0xFFB388FF),
//               onTap: () =>
//                   Navigator.push(context, MaterialPageRoute(builder: (_) => const GraphScreen())),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _dashboardButton(
//       BuildContext context, {
//         required String title,
//         required String subtitle,
//         required IconData icon,
//         required Color color,
//         required VoidCallback onTap,
//       }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [color, color.withOpacity(0.65)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 14, offset: const Offset(0, 8))],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration:
//               BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
//               child: Icon(icon, color: Colors.white, size: 28),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
//                   const SizedBox(height: 4),
//                   Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
//                 ],
//               ),
//             ),
//             const Icon(Icons.chevron_right_rounded, color: Colors.white70),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/sleep_controller.dart';
import '../providers/theme_provider.dart';
import '../theme/app_theme.dart';
import 'sleep_schedule_screen.dart';
import 'history_screen.dart';
import 'graph_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // ✅ Jab bhi app background se wapas aaye (resume), fresh data load karo
    if (state == AppLifecycleState.resumed) {
      ref.read(sleepControllerProvider.notifier).loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sleepControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sleep Tracker'),
        actions: [
          Consumer(
            builder: (context, ref, _) {
              final mode = ref.watch(themeModeProvider);
              final isDark = mode == ThemeMode.dark;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => ref.read(themeModeProvider.notifier).state = isDark ? ThemeMode.light : ThemeMode.dark,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(colors: [AppColors.gradientStart, AppColors.gradientEnd]),
                      boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.6), blurRadius: 12, spreadRadius: 1)],
                    ),
                    child: Icon(isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded, color: Colors.white, size: 20),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: state.error != null && state.history.isEmpty
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off_rounded, size: 60, color: AppColors.textSecondary),
              const SizedBox(height: 16),
              Text(state.error!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => ref.read(sleepControllerProvider.notifier).loadData(),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              ),
            ],
          ),
        ),
      )
          : RefreshIndicator(
        onRefresh: () => ref.read(sleepControllerProvider.notifier).loadData(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (state.pendingSleepTime != null)
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.bedtime, color: AppColors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Currently sleeping since ${DateFormat('hh:mm a').format(state.pendingSleepTime!)}',
                        style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            _dashboardButton(
              context,
              title: 'Sleep Schedule',
              subtitle: state.pendingSleepTime == null ? 'Start tracking your sleep' : 'Tap to wake up',
              icon: Icons.bedtime_rounded,
              color: AppColors.primary,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SleepScheduleScreen())),
            ),
            const SizedBox(height: 16),
            _dashboardButton(
              context,
              title: 'Sleep History',
              subtitle: '${state.history.length} entries recorded',
              icon: Icons.history_rounded,
              color: AppColors.secondary,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
            ),
            const SizedBox(height: 16),
            _dashboardButton(
              context,
              title: 'Sleep Graph',
              subtitle: 'Avg ${state.avgHours.toStringAsFixed(1)}h last 7 days',
              icon: Icons.bar_chart_rounded,
              color: const Color(0xFFB388FF),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GraphScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardButton(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color, color.withOpacity(0.65)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 14, offset: const Offset(0, 8))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white70),
          ],
        ),
      ),
    );
  }
}
