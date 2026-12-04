import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Tema global de Diáfono (Fase 1: modo oscuro "Liquid Glass").
abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accentSecondary,
          tertiary: AppColors.accentWarm,
          surface: AppColors.backgroundAlt,
          onSurface: AppColors.textPrimary,
        ),
        textTheme: AppTypography.textTheme,
        splashFactory: InkSparkle.splashFactory,
      );
}
