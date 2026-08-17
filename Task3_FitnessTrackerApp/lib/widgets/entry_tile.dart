import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/workout_entry.dart';
import '../theme/app_theme.dart';

/// A row displaying a single logged workout/activity, with a delete action.
class EntryTile extends StatelessWidget {
  final WorkoutEntry entry;
  final VoidCallback onDelete;

  const EntryTile({
    super.key,
    required this.entry,
    required this.onDelete,
  });

  /// Maps an exercise type to a representative emoji — used as the
  /// tile's leading icon instead of a generic Material icon.
  static String emojiForExercise(String type) {
    final lower = type.toLowerCase();
    if (lower.contains('run')) return '🏃';
    if (lower.contains('cycl') || lower.contains('bike')) return '🚴';
    if (lower.contains('walk')) return '🚶';
    if (lower.contains('yoga')) return '🧘';
    if (lower.contains('swim')) return '🏊';
    if (lower.contains('gym') || lower.contains('weight')) return '🏋️';
    if (lower.contains('hike')) return '🥾';
    if (lower.contains('dance')) return '💃';
    if (lower.contains('box')) return '🥊';
    return '💪';
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFB33A2A),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Text('🗑️', style: TextStyle(fontSize: 18)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: AppTheme.boxCard(),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.steps.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.steps.withValues(alpha: 0.25)),
              ),
              child: Text(
                emojiForExercise(entry.exerciseType),
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.exerciseType,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${entry.durationMinutes} min  ·  ${entry.caloriesBurned} kcal'
                    '${entry.steps > 0 ? '  ·  ${entry.steps} steps' : ''}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Text(
              DateFormat('MMM d').format(entry.date),
              style: AppTheme.statNumber(size: 11, color: AppColors.textMuted)
                  .copyWith(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
