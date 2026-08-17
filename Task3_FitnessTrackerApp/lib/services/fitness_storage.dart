import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/workout_entry.dart';

/// Handles saving and loading workout entries from local device storage
/// so logged fitness data persists between app launches.
class FitnessStorage {
  static const String _storageKey = 'fitness_entries_data';

  static Future<List<WorkoutEntry>> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_storageKey);

    if (data == null || data.isEmpty) {
      return _sampleEntries();
    }

    final List<dynamic> decoded = jsonDecode(data) as List<dynamic>;
    return decoded
        .map((item) => WorkoutEntry.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveEntries(List<WorkoutEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded =
        jsonEncode(entries.map((entry) => entry.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  /// A few starter entries across the last few days so the dashboard
  /// and weekly chart aren't empty on first launch.
  static List<WorkoutEntry> _sampleEntries() {
    final now = DateTime.now();
    return [
      WorkoutEntry(
        id: '1',
        exerciseType: 'Running',
        durationMinutes: 30,
        caloriesBurned: 280,
        steps: 4200,
        date: now,
      ),
      WorkoutEntry(
        id: '2',
        exerciseType: 'Cycling',
        durationMinutes: 45,
        caloriesBurned: 350,
        steps: 1500,
        date: now.subtract(const Duration(days: 1)),
      ),
      WorkoutEntry(
        id: '3',
        exerciseType: 'Yoga',
        durationMinutes: 20,
        caloriesBurned: 90,
        steps: 300,
        date: now.subtract(const Duration(days: 2)),
      ),
    ];
  }
}
