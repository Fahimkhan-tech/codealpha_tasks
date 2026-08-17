/// Represents a single logged fitness activity (a workout / activity entry).
class WorkoutEntry {
  final String id;
  final String exerciseType;
  final int durationMinutes;
  final int caloriesBurned;
  final int steps;
  final DateTime date;

  WorkoutEntry({
    required this.id,
    required this.exerciseType,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.steps,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'exerciseType': exerciseType,
        'durationMinutes': durationMinutes,
        'caloriesBurned': caloriesBurned,
        'steps': steps,
        'date': date.toIso8601String(),
      };

  factory WorkoutEntry.fromJson(Map<String, dynamic> json) => WorkoutEntry(
        id: json['id'] as String,
        exerciseType: json['exerciseType'] as String,
        durationMinutes: json['durationMinutes'] as int,
        caloriesBurned: json['caloriesBurned'] as int,
        steps: json['steps'] as int,
        date: DateTime.parse(json['date'] as String),
      );

  /// Returns true if this entry's date falls on the same calendar day
  /// as [other].
  bool isSameDay(DateTime other) {
    return date.year == other.year &&
        date.month == other.month &&
        date.day == other.day;
  }
}
