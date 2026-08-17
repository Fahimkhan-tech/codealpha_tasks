import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/fitness_goals.dart';
import '../models/workout_entry.dart';
import '../services/fitness_storage.dart';
import '../theme/app_theme.dart';
import '../widgets/entry_tile.dart';
import '../widgets/metric_ring.dart';
import '../widgets/weekly_progress_chart.dart';
import 'add_entry_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<WorkoutEntry> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final entries = await FitnessStorage.loadEntries();
    setState(() {
      _entries = entries;
      _isLoading = false;
    });
  }

  Future<void> _persist() async {
    await FitnessStorage.saveEntries(_entries);
  }

  List<WorkoutEntry> get _todayEntries {
    final now = DateTime.now();
    return _entries.where((e) => e.isSameDay(now)).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  int get _todaySteps => _todayEntries.fold(0, (sum, e) => sum + e.steps);
  int get _todayCalories =>
      _todayEntries.fold(0, (sum, e) => sum + e.caloriesBurned);
  int get _todayMinutes =>
      _todayEntries.fold(0, (sum, e) => sum + e.durationMinutes);

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String get _greetingEmoji {
    final hour = DateTime.now().hour;
    if (hour < 12) return '🌅';
    if (hour < 17) return '☀️';
    return '🌙';
  }

  Future<void> _addEntry() async {
    final newEntry = await Navigator.of(context).push<WorkoutEntry>(
      MaterialPageRoute(builder: (_) => const AddEntryScreen()),
    );
    if (newEntry == null) return;

    setState(() => _entries.add(newEntry));
    await _persist();
  }

  Future<void> _deleteEntry(WorkoutEntry entry) async {
    setState(() => _entries.removeWhere((e) => e.id == entry.id));
    await _persist();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${EntryTile.emojiForExercise(entry.exerciseType)} '
              '${entry.exerciseType} removed'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.surfaceRaised,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final theme = Theme.of(context);
    final todayEntries = _todayEntries;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _loadEntries,
        color: AppColors.calories,
        backgroundColor: AppColors.surfaceRaised,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          children: [
            // ---- Greeting header ----
            Row(
              children: [
                Text(_greetingEmoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_greeting, style: theme.textTheme.headlineSmall),
                      Text(
                        DateFormat('EEEE, MMMM d').format(DateTime.now()),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: AppTheme.boxCard(color: AppColors.surfaceRaised),
                  child: Row(
                    children: [
                      const Text('🏋️', style: TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(
                        '${todayEntries.length}',
                        style: AppTheme.statNumber(
                            size: 14, color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ---- Hero: activity rings card ----
            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
              decoration: AppTheme.boxCard(color: AppColors.surfaceRaised),
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text('🔥', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text('Today\'s Progress', style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      )),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      MetricRing(
                        emoji: '🔥',
                        label: 'Calories',
                        current: _todayCalories,
                        goal: FitnessGoals.dailyCaloriesGoal,
                        color: AppColors.calories,
                      ),
                      MetricRing(
                        emoji: '🚶',
                        label: 'Steps',
                        current: _todaySteps,
                        goal: FitnessGoals.dailyStepsGoal,
                        color: AppColors.steps,
                      ),
                      MetricRing(
                        emoji: '⏱️',
                        label: 'Minutes',
                        current: _todayMinutes,
                        goal: FitnessGoals.dailyWorkoutMinutesGoal,
                        color: AppColors.minutes,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ---- Weekly chart ----
            WeeklyProgressChart(entries: _entries),
            const SizedBox(height: 24),

            // ---- Today's activities ----
            Row(
              children: [
                const Text('📝', style: TextStyle(fontSize: 15)),
                const SizedBox(width: 6),
                Text('Today\'s Activities', style: theme.textTheme.titleMedium),
                const Spacer(),
                Text(
                  '${todayEntries.length} logged',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (todayEntries.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32),
                decoration: AppTheme.boxCard(),
                child: Column(
                  children: [
                    const Text('💪', style: TextStyle(fontSize: 36)),
                    const SizedBox(height: 12),
                    Text(
                      'No activity logged yet today.\nTap "Log Activity" to get moving.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              )
            else
              ...todayEntries.map(
                    (entry) => EntryTile(
                  entry: entry,
                  onDelete: () => _deleteEntry(entry),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addEntry,
        backgroundColor: AppColors.calories,
        foregroundColor: AppColors.background,
        icon: const Icon(Icons.add),
        label: const Text('Log Activity'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}