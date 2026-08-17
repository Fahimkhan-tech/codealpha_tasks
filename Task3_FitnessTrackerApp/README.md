# CodeAlpha_FitnessTrackerApp 🏋️

A simple, clean **Fitness Tracker App** built with **Flutter**, developed as part of the **CodeAlpha App Development Internship**.

## ✨ Features

- 📊 **Dashboard/summary screen** showing today's progress at a glance
- 🚶 Track **steps**, **calories burned**, and **workout minutes** against daily goals
- ➕ **Manually log** fitness activities — exercise type, duration, calories, and steps
- 📈 **Weekly bar chart** visualizing calories burned over the last 7 days
- 🟩 **Animated progress bars** for each daily metric
- 🗑️ Swipe to delete a logged activity
- 💾 Data saved locally so it persists across app restarts
- 🎨 Clean, minimal Material 3 UI with light/dark mode support

## 🛠️ Tech Stack

- **Flutter** (Dart)
- `shared_preferences` — local data persistence
- `fl_chart` — weekly progress bar chart
- `intl` — date formatting
- `uuid` — unique entry IDs

## 📂 Project Structure

```
lib/
├── main.dart                      # App entry point & theming
├── models/
│   ├── workout_entry.dart         # Fitness activity data model
│   └── fitness_goals.dart         # Daily goal targets
├── services/
│   └── fitness_storage.dart       # Local storage (load/save entries)
├── screens/
│   ├── dashboard_screen.dart      # Main dashboard: progress, chart, activity log
│   └── add_entry_screen.dart      # Form to log a new activity
└── widgets/
    ├── progress_card.dart         # Animated progress bar card
    ├── weekly_progress_chart.dart # 7-day calories bar chart
    └── entry_tile.dart            # Swipe-to-delete activity list item
```

## 🚀 Getting Started

1. Make sure you have [Flutter installed](https://docs.flutter.dev/get-started/install).
2. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/CodeAlpha_FitnessTrackerApp.git
   cd CodeAlpha_FitnessTrackerApp
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```
   Or, to run in Chrome:
   ```bash
   flutter config --enable-web
   flutter create .
   flutter pub get
   flutter run -d chrome
   ```

## 📸 Demo

_Add a screen recording / GIF here before posting to LinkedIn._

## 🎓 About

This project was built for **Task 3: Fitness Tracker App** under the **App Development** track of the **CodeAlpha Internship Program**.

---

#codealpha #flutter #appdevelopment #internship
