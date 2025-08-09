import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'restaurant_theme_extension.dart';

class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        // Kebar Restaurant Primary Colors
        primary: AppColors.primaryOrange,
        primaryContainer: AppColors.lightOrange.withValues(alpha: 0.2),
        onPrimary: AppColors.white,
        onPrimaryContainer: AppColors.darkOrange,

        // Secondary Colors (Warm Yellow for accents)
        secondary: AppColors.warmYellow,
        secondaryContainer: AppColors.warmYellow.withValues(alpha: 0.2),
        onSecondary: AppColors.deepBrown,
        onSecondaryContainer: AppColors.deepBrown,

        // Tertiary Colors (Deep Brown for text/navigation)
        tertiary: AppColors.deepBrown,
        tertiaryContainer: AppColors.deepBrown.withValues(alpha: 0.1),
        onTertiary: AppColors.white,
        onTertiaryContainer: AppColors.deepBrown,

        // Surface Colors (Warm restaurant feel)
        surface: AppColors.surfaceColor,
        surfaceContainerHighest: AppColors.lightGray,
        onSurface: AppColors.deepBrown,
        onSurfaceVariant: AppColors.darkGray,
        surfaceTint: AppColors.primaryOrange,

        // Error Colors
        error: AppColors.errorRed,
        errorContainer: AppColors.errorRed.withValues(alpha: 0.1),
        onError: AppColors.white,
        onErrorContainer: AppColors.errorRed,

        // Outline Colors
        outline: AppColors.mediumGray,
        outlineVariant: AppColors.lightGray,

        // Inverse Colors
        inversePrimary: AppColors.lightOrange,
        inverseSurface: AppColors.deepBrown,
        onInverseSurface: AppColors.surfaceColor,

        // System Colors
        scrim: AppColors.black,
        shadow: AppColors.black,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: const TextStyle(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          height: 1.12,
        ),
        displayMedium: const TextStyle(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.16,
        ),
        displaySmall: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.22,
        ),
        headlineLarge: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.25,
        ),
        headlineMedium: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.29,
        ),
        headlineSmall: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.33,
        ),
        titleLarge: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.27,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          height: 1.5,
        ),
        titleSmall: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
        ),
        bodyLarge: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          height: 1.5,
        ),
        bodyMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          height: 1.43,
        ),
        bodySmall: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          height: 1.33,
        ),
        labelLarge: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
        ),
        labelMedium: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.33,
        ),
        labelSmall: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.45,
        ),
      ),
      extensions: const [
        RestaurantThemeExtension.light,
      ],
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        // Kebar Restaurant Primary Colors (darker variants for dark theme)
        primary: AppColors.lightOrange,
        primaryContainer: AppColors.darkOrange,
        onPrimary: AppColors.deepBrown,
        onPrimaryContainer: AppColors.surfaceColor,

        // Secondary Colors (Warm Yellow for accents)
        secondary: AppColors.warmYellow,
        secondaryContainer: AppColors.warmYellow.withValues(alpha: 0.3),
        onSecondary: AppColors.deepBrown,
        onSecondaryContainer: AppColors.surfaceColor,

        // Tertiary Colors (Deep Brown for text/navigation)
        tertiary: AppColors.lightGray,
        tertiaryContainer: AppColors.darkGray,
        onTertiary: AppColors.deepBrown,
        onTertiaryContainer: AppColors.lightGray,

        // Surface Colors (Dark restaurant feel)
        surface: AppColors.deepBrown,
        surfaceContainerHighest: AppColors.darkGray,
        onSurface: AppColors.surfaceColor,
        onSurfaceVariant: AppColors.lightGray,
        surfaceTint: AppColors.lightOrange,

        // Error Colors
        error: AppColors.errorRed.withValues(alpha: 0.8),
        errorContainer: AppColors.errorRed.withValues(alpha: 0.2),
        onError: AppColors.white,
        onErrorContainer: AppColors.surfaceColor,

        // Outline Colors
        outline: AppColors.mediumGray,
        outlineVariant: AppColors.darkGray,

        // Inverse Colors
        inversePrimary: AppColors.primaryOrange,
        inverseSurface: AppColors.surfaceColor,
        onInverseSurface: AppColors.deepBrown,

        // System Colors
        scrim: AppColors.black,
        shadow: AppColors.black,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: const TextStyle(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          height: 1.12,
          color: AppColors.surfaceColor,
        ),
        displayMedium: const TextStyle(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.16,
          color: AppColors.surfaceColor,
        ),
        displaySmall: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.22,
          color: AppColors.surfaceColor,
        ),
        headlineLarge: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.25,
          color: AppColors.surfaceColor,
        ),
        headlineMedium: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.29,
          color: AppColors.surfaceColor,
        ),
        headlineSmall: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.33,
          color: AppColors.surfaceColor,
        ),
        titleLarge: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.27,
          color: AppColors.surfaceColor,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          height: 1.5,
          color: AppColors.surfaceColor,
        ),
        titleSmall: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
          color: AppColors.surfaceColor,
        ),
        bodyLarge: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          height: 1.5,
          color: AppColors.surfaceColor,
        ),
        bodyMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          height: 1.43,
          color: AppColors.surfaceColor,
        ),
        bodySmall: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          height: 1.33,
          color: AppColors.surfaceColor,
        ),
        labelLarge: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
          color: AppColors.surfaceColor,
        ),
        labelMedium: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.33,
          color: AppColors.surfaceColor,
        ),
        labelSmall: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.45,
          color: AppColors.surfaceColor,
        ),
      ),
      extensions: const [
        RestaurantThemeExtension.dark,
      ],
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
