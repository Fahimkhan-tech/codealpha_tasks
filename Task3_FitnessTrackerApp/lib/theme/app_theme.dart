import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central design tokens for the app — a dark, box-forward dashboard
/// aesthetic. Every section is a clearly bordered card so the UI reads
/// as distinct, tappable modules rather than a flat wash of color.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0B1220);
  static const Color surface = Color(0xFF141B2E);
  static const Color surfaceRaised = Color(0xFF1A2338);
  static const Color border = Color(0xFF262F47);

  static const Color textPrimary = Color(0xFFF4F6FB);
  static const Color textMuted = Color(0xFF8B93A8);

  // One accent per tracked metric — mirrors the "activity ring" mental
  // model people already know from fitness wearables, tuned bright
  // enough to hold contrast against the dark background.
  static const Color calories = Color(0xFFFF7A5C); // coral
  static const Color steps = Color(0xFFA8E063); // lime
  static const Color minutes = Color(0xFF5B9CFF); // sky
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.calories,
        brightness: Brightness.dark,
        surface: AppColors.surface,
      ),
    );

    final displayFont = GoogleFonts.outfitTextTheme(base.textTheme);
    final bodyFont = GoogleFonts.interTextTheme(base.textTheme);

    return base.copyWith(
      textTheme: bodyFont.copyWith(
        headlineSmall: displayFont.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.5,
        ),
        titleLarge: displayFont.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: displayFont.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleSmall: displayFont.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: bodyFont.bodyLarge?.copyWith(color: AppColors.textPrimary),
        bodyMedium: bodyFont.bodyMedium?.copyWith(color: AppColors.textPrimary),
        bodySmall: bodyFont.bodySmall?.copyWith(color: AppColors.textMuted),
        labelLarge: bodyFont.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: Colors.transparent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.calories,
          foregroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.surfaceRaised,
      ),
      datePickerTheme: const DatePickerThemeData(
        backgroundColor: AppColors.surfaceRaised,
      ),
    );
  }

  /// A monospace style reserved for large numeric readouts (ring centers,
  /// hero stats) — gives the dashboard a "sport computer" feel distinct
  /// from ordinary body text.
  static TextStyle statNumber({double size = 32, Color? color}) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.textPrimary,
      letterSpacing: -1,
    );
  }

  /// Standard "boxed card" decoration used across the dashboard so every
  /// section reads as a clearly bounded module.
  static BoxDecoration boxCard({Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.border),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.25),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
