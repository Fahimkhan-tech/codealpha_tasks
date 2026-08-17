import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/workout_entry.dart';
import '../theme/app_theme.dart';

/// A bar chart showing total calories burned for each of the last 7 days
/// (oldest to newest, ending with today).
class WeeklyProgressChart extends StatelessWidget {
  final List<WorkoutEntry> entries;

  const WeeklyProgressChart({super.key, required this.entries});

  List<_DayTotal> _buildLastSevenDays() {
    final now = DateTime.now();
    final days = List.generate(7, (i) => now.subtract(Duration(days: 6 - i)));

    return days.map((day) {
      final total = entries
          .where((e) => e.isSameDay(day))
          .fold<int>(0, (sum, e) => sum + e.caloriesBurned);
      return _DayTotal(day: day, calories: total);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final data = _buildLastSevenDays();
    final maxCalories = data.map((d) => d.calories).fold<int>(
          0,
          (a, b) => a > b ? a : b,
        );
    final chartMax = (maxCalories < 100 ? 100 : maxCalories) * 1.25;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
      decoration: AppTheme.boxCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📈', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                'This Week',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const Spacer(),
              Text(
                '🔥 kcal / day',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: BarChart(
              BarChartData(
                maxY: chartMax,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 26,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= data.length) {
                          return const SizedBox.shrink();
                        }
                        const weekdayLabels = [
                          'M',
                          'T',
                          'W',
                          'T',
                          'F',
                          'S',
                          'S',
                        ];
                        final label =
                            weekdayLabels[data[index].day.weekday - 1];
                        final isToday = data[index].day.day ==
                                DateTime.now().day &&
                            data[index].day.month == DateTime.now().month;
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            label,
                            style: AppTheme.statNumber(
                              size: 11,
                              color: isToday
                                  ? AppColors.textPrimary
                                  : AppColors.textMuted,
                            ).copyWith(
                              fontWeight:
                                  isToday ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: List.generate(data.length, (i) {
                  final isToday = data[i].day.day == DateTime.now().day &&
                      data[i].day.month == DateTime.now().month &&
                      data[i].day.year == DateTime.now().year;
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: data[i].calories.toDouble(),
                        color: isToday
                            ? AppColors.calories
                            : AppColors.calories.withValues(alpha: 0.25),
                        width: 20,
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayTotal {
  final DateTime day;
  final int calories;

  _DayTotal({required this.day, required this.calories});
}
