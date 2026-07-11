# 🌙 Sleep Tracker — Flutter App

A mobile sleep tracking app built with **Flutter**. Log your sleep and wake times, view your history, and track your sleep patterns with a weekly graph.

This is the **frontend** of the Sleep Tracker project. The backend (Node.js + Express + MongoDB) lives in a separate repository: [sleep-log-backend](https://github.com/shariabbaxi72-ctrl/sleep-log-backend).

---

## 📱 Features

- **Sleep Schedule Flow** — Tap "Start Sleep" when going to bed (the time is saved locally even if the app is closed), then "Wake Up" when you rise. Total sleep duration is calculated automatically.
- **Sleep History** — Full list of all sleep entries with date, sleep time, wake time, and total hours. Swipe to delete.
- **Sleep Graph** — Last 7 days visualized as a bar chart. Multiple sleep sessions on the same day are summed into a single daily total.
- **Dark / Light Theme Toggle** — Glowing gradient toggle button in the app bar.
- **Animated Splash Screen** — Branded intro animation on launch.
- **Real-time State Management** — Powered by Riverpod; data refreshes automatically when the app resumes from the background.
- **Offline-Resilient** — Handles network drops gracefully with a retry option instead of crashing.

---

## 🏗️ Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart) |
| State Management | flutter_riverpod |
| Local Storage | shared_preferences |
| Charts | fl_chart |
| HTTP Client | http |
| Fonts | google_fonts |

---

## 📂 Project Structure

```
lib/
├── models/
│   ├── sleep_entry.dart          # Sleep entry data model
│   └── daily_summary.dart        # Daily aggregated summary model
├── services/
│   ├── api_service.dart          # HTTP calls to the backend API
│   └── local_storage_service.dart # Persists "currently sleeping" state
├── providers/
│   ├── sleep_state.dart          # App state shape
│   ├── sleep_controller.dart     # Riverpod StateNotifier (business logic)
│   └── theme_provider.dart       # Dark/Light theme toggle state
├── theme/
│   └── app_theme.dart            # Colors and ThemeData
├── widgets/
│   └── sleep_chart.dart          # Reusable bar chart widget
├── screens/
│   ├── splash_screen.dart        # Animated intro screen
│   ├── home_screen.dart          # Dashboard with 3 main actions
│   ├── sleep_schedule_screen.dart # Start Sleep / Wake Up flow
│   ├── history_screen.dart       # Full entry list + chart
│   └── graph_screen.dart         # Dedicated graph view
└── main.dart
```

---

## ⚙️ Setup

### Prerequisites
- Flutter SDK installed
- Android Studio or VS Code with the Flutter extension
- A physical device or emulator

### Installation

```bash
git clone https://github.com/shariabbaxi72-ctrl/sleep-log-flutter.git
cd sleep-log-flutter
flutter pub get
```

### Configure the Backend URL

In `lib/services/api_service.dart`, set `baseUrl` to point to your backend:

```dart
static const String baseUrl = 'https://your-backend-url.com/api/sleep';
```

- **Android Emulator + local backend**: use `http://10.0.2.2:5000/api/sleep`
- **Physical device + local backend (same WiFi)**: use your PC's local IP, e.g. `http://192.168.1.8:5000/api/sleep`
- **Deployed backend** (recommended): use the live URL, e.g. `https://sleep-log-api.bonto.run/api/sleep` — this works from any network, no WiFi matching required

### Run the App

```bash
flutter run
```

### Build a Release APK

```bash
flutter build apk --release
```

The APK will be generated at:
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🔑 Notes

- **`userId` is currently hardcoded** as `demo_user` for single-user testing. For multiple real users, the backend and app would need proper authentication (e.g. Firebase Auth or JWT) so each user's data stays isolated.
- **`SharedPreferences` is device-local** — each fresh install starts with no "currently sleeping" state, which is the expected behavior.
- Make sure `AndroidManifest.xml` includes the internet permission for release builds to work:
  ```xml
  <uses-permission android:name="android.permission.INTERNET" />
  ```

---

## 🐛 Common Issues

| Problem | Fix |
|---|---|
| "Connection failed" on a fresh release APK | Check `AndroidManifest.xml` has the `INTERNET` permission |
| Times shown are off by a few hours | Ensure dates are converted with `.toUtc()` when sending and `.toLocal()` when displaying |
| Backend takes a few seconds to respond after being idle | Normal on free-tier hosting (cold start) — the app has a timeout buffer built in |
| App shows stale data after being backgrounded | Already handled via `WidgetsBindingObserver`, which reloads data on resume |

---

## 📄 License

Built for personal/educational use. Feel free to fork and adapt.