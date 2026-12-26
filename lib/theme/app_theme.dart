import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.dark(
      primary: AppColors.gold,
      onPrimary: AppColors.nightBlack,
      secondary: AppColors.softGold,
      onSecondary: AppColors.nightBlack,
      surface: AppColors.panelNavy,
      onSurface: AppColors.parchment,
      error: Color(0xFFFF8A80),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.nightBlack,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColors.softGold,
          fontWeight: FontWeight.bold,
          letterSpacing: 3,
        ),
        titleLarge: TextStyle(
          color: AppColors.softGold,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
        bodyMedium: TextStyle(color: AppColors.parchment),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.softGold,
        elevation: 0,
      ),
    );
  }
}

