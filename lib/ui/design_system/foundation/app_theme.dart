import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';

// Role-based semantic names consumed by atoms.
// Atoms NEVER reference tokens directly — only through these aliases.
abstract final class AppFoundation {
  static const Color primaryAction = AppColors.brand500;
  static const Color primaryActionHover = AppColors.brand700;
  static const Color destructiveAction = AppColors.error;
  static const Color successState = AppColors.success;

  static const Color pageBackground = AppColors.neutral50;
  static const Color surfaceBackground = AppColors.neutral0;
  static const Color borderColor = AppColors.neutral300;

  static const Color bodyText = AppColors.neutral900;
  static const Color secondaryText = AppColors.neutral500;
  static const Color disabledText = AppColors.neutral500;

  static const Color checkboxActive = AppColors.brand500;
  static const Color chipSelected = AppColors.brand50;
  static const Color chipSelectedBorder = AppColors.brand300;
}

abstract final class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brand500,
        surface: AppFoundation.pageBackground,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppFoundation.pageBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: AppFoundation.surfaceBackground,
        foregroundColor: AppFoundation.bodyText,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headlineSm.copyWith(
          color: AppFoundation.bodyText,
        ),
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: AppFoundation.surfaceBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppFoundation.borderColor),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppFoundation.surfaceBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 4,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppFoundation.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppFoundation.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(
            color: AppFoundation.primaryAction,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppFoundation.destructiveAction),
        ),
        labelStyle: AppTypography.labelMd,
        hintStyle: AppTypography.bodySm,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppFoundation.surfaceBackground,
        selectedItemColor: AppFoundation.primaryAction,
        unselectedItemColor: AppFoundation.secondaryText,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: AppColors.brand500,
            brightness: Brightness.dark,
          ).copyWith(
            surface: const Color(0xFF1A1B1E),
            onSurface: AppColors.neutral50,
            onSurfaceVariant: AppColors.neutral300,
            outline: const Color(0xFF373A40),
            outlineVariant: const Color(0xFF2C2E33),
          ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFF1A1B1E),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF25262B),
        foregroundColor: AppColors.neutral50,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headlineSm.copyWith(
          color: AppColors.neutral50,
        ),
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF25262B),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: Color(0xFF373A40)),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF25262B),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 4,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: Color(0xFF373A40)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: Color(0xFF373A40)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.brand500, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        labelStyle: AppTypography.labelMd.copyWith(color: AppColors.neutral500),
        hintStyle: AppTypography.bodySm.copyWith(color: AppColors.neutral500),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF25262B),
        selectedItemColor: AppColors.brand500,
        unselectedItemColor: AppColors.neutral500,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
