import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'spacing.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: AppTextStyles.fontFamily,
      
      // Modern Scroll Physics & Interaction
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      
      // Premium Page Transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      
      // Setting platform to iOS globally for premium bouncing physics everywhere
      platform: TargetPlatform.iOS,

      textTheme: TextTheme(
        displayLarge: AppTextStyles.display.copyWith(
          color: AppColors.primary,
          letterSpacing: -1.5,
          fontWeight: FontWeight.w900,
        ),
        headlineLarge: AppTextStyles.heading.copyWith(
          color: AppColors.primary,
          letterSpacing: -0.5,
        ),
        headlineMedium: AppTextStyles.subheading.copyWith(color: AppColors.primary),
        bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary),
        bodyMedium: AppTextStyles.body.copyWith(color: AppColors.primary),
        bodySmall: AppTextStyles.body.copyWith(color: AppColors.muted),
        labelLarge: AppTextStyles.label.copyWith(
          color: AppColors.primary, 
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
        labelSmall: AppTextStyles.caption.copyWith(color: AppColors.muted),
      ),

      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        tertiary: AppColors.accent,
        surface: AppColors.surface,
        error: AppColors.error,
        onSurface: AppColors.primary,
      ),

      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: AppTextStyles.heading.copyWith(
          color: AppColors.primary,
          fontSize: 20,
        ),
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xl,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
          borderSide: const BorderSide(color: AppColors.accent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
        hintStyle: AppTextStyles.body.copyWith(color: AppColors.muted.withOpacity(0.5)),
      ),
    );
  }
}
