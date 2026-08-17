import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A single, self-contained circular progress gauge for one metric.
/// Unlike nested concentric rings, each metric gets its own separate
/// circle with its own emoji, value, and label directly attached —
/// so there's no ambiguity about which number belongs to which ring.
class MetricRing extends StatelessWidget {
  final String emoji;
  final String label;
  final int current;
  final int goal;
  final Color color;
  final double size;

  const MetricRing({
    super.key,
    required this.emoji,
    required this.label,
    required this.current,
    required this.goal,
    required this.color,
    this.size = 96,
  });

  @override
  Widget build(BuildContext context) {
    final progress = goal == 0 ? 0.0 : (current / goal).clamp(0.0, 1.0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => SizedBox(
                  width: size,
                  height: size,
                  child: CircularProgressIndicator(
                    value: value,
                    strokeWidth: 8,
                    strokeCap: StrokeCap.round,
                    backgroundColor: color.withValues(alpha: 0.14),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 2),
                  Text(
                    '$current',
                    style: AppTheme.statNumber(size: 18),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'of $goal',
          style: const TextStyle(fontSize: 10, color: Colors.white54),
        ),
      ],
    );
  }
}