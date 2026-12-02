import 'package:material_ui/material_ui.dart';

import 'bloom_colors.dart';
import 'bloom_dimensions.dart';
import 'bloom_typography.dart';

/// Global application themes for Bloom Maternity Care.
class BloomTheme {
  BloomTheme._();

  // Light theme
  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: BloomColors.forest,
          brightness: Brightness.light,
        ).copyWith(
          primary: BloomColors.forest,
          onPrimary: BloomColors.white,
          secondary: BloomColors.sage,
          onSecondary: BloomColors.charcoal,
          tertiary: BloomColors.lavender,
          onTertiary: BloomColors.charcoal,
          surface: BloomColors.pearl,
          onSurface: BloomColors.charcoal,
          error: BloomColors.error,
          onError: BloomColors.white,
          outline: BloomColors.border,
        ),
  );

  // Dark theme
  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: BloomColors.forest,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFFA8C8B5),
          onPrimary: BloomColors.darkBackground,
          secondary: BloomColors.sage,
          onSecondary: BloomColors.charcoal,
          tertiary: BloomColors.lavender,
          onTertiary: BloomColors.charcoal,
          surface: BloomColors.darkBackground,
          onSurface: BloomColors.darkText,
          error: const Color(0xFFFFB4AB),
          onError: const Color(0xFF690005),
          outline: BloomColors.darkBorder,
        ),
  );

  // Shared theme configuration
  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
  }) {
    final bool isDark = brightness == Brightness.dark;

    final Color cardColor = isDark
        ? BloomColors.darkSurface
        : BloomColors.white;

    final Color secondaryText = isDark
        ? const Color(0xFFB5C7BB)
        : BloomColors.textSecondary;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,

      // Typography
      textTheme: TextTheme(
        displayLarge: BloomTypography.displayLarge.copyWith(
          color: colorScheme.primary,
        ),
        displayMedium: BloomTypography.displayMedium.copyWith(
          color: colorScheme.primary,
        ),
        headlineLarge: BloomTypography.headlineLarge.copyWith(
          color: colorScheme.primary,
        ),
        headlineMedium: BloomTypography.headlineMedium.copyWith(
          color: colorScheme.onSurface,
        ),
        titleLarge: BloomTypography.titleLarge.copyWith(
          color: colorScheme.onSurface,
        ),
        titleMedium: BloomTypography.titleMedium.copyWith(
          color: colorScheme.onSurface,
        ),
        bodyLarge: BloomTypography.bodyLarge.copyWith(
          color: colorScheme.onSurface,
        ),
        bodyMedium: BloomTypography.bodyMedium.copyWith(
          color: colorScheme.onSurface,
        ),
        bodySmall: BloomTypography.bodySmall.copyWith(color: secondaryText),
        labelLarge: BloomTypography.labelLarge.copyWith(
          color: colorScheme.primary,
        ),
        labelMedium: BloomTypography.labelMedium.copyWith(color: secondaryText),
      ),

      // App bar
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: BloomDimensions.elevationNone,
        scrolledUnderElevation: BloomDimensions.elevationNone,
        centerTitle: false,
        toolbarHeight: BloomDimensions.appBarHeight,
        titleTextStyle: BloomTypography.titleLarge.copyWith(
          color: colorScheme.onSurface,
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: BloomDimensions.elevationNone,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BloomDimensions.radiusXl),
          side: BorderSide(color: colorScheme.outline),
        ),
      ),

      // Primary buttons
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: const Size(
            BloomDimensions.minTouchTarget,
            BloomDimensions.buttonHeight,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: BloomDimensions.spacingXl,
            vertical: BloomDimensions.spacingMd,
          ),
          textStyle: BloomTypography.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(BloomDimensions.radiusLg),
          ),
        ),
      ),

      // Secondary buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          minimumSize: const Size(
            BloomDimensions.minTouchTarget,
            BloomDimensions.buttonHeight,
          ),
          textStyle: BloomTypography.labelLarge,
          side: BorderSide(color: colorScheme.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(BloomDimensions.radiusLg),
          ),
        ),
      ),

      // Text buttons
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          minimumSize: const Size(
            BloomDimensions.minTouchTarget,
            BloomDimensions.minTouchTarget,
          ),
          textStyle: BloomTypography.labelLarge,
        ),
      ),

      // Input fields
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: cardColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: BloomDimensions.spacingLg,
          vertical: BloomDimensions.spacingLg,
        ),
        hintStyle: BloomTypography.bodyMedium.copyWith(color: secondaryText),
        labelStyle: BloomTypography.bodyMedium.copyWith(color: secondaryText),
        border: _inputBorder(colorScheme.outline),
        enabledBorder: _inputBorder(colorScheme.outline),
        focusedBorder: _inputBorder(
          colorScheme.primary,
          width: BloomDimensions.borderThick,
        ),
        errorBorder: _inputBorder(colorScheme.error),
        focusedErrorBorder: _inputBorder(
          colorScheme.error,
          width: BloomDimensions.borderThick,
        ),
      ),

      // Bottom navigation
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        indicatorColor: isDark ? BloomColors.darkBorder : BloomColors.surface,
        height: BloomDimensions.bottomNavHeight,
        elevation: BloomDimensions.elevationNone,
      ),

      // Icons
      iconTheme: IconThemeData(
        color: colorScheme.primary,
        size: BloomDimensions.iconLg,
      ),

      // Dividers
      dividerTheme: DividerThemeData(
        color: colorScheme.outline,
        thickness: BloomDimensions.borderThin,
        space: BloomDimensions.spacingLg,
      ),
    );
  }

  // Reusable input field border
  static OutlineInputBorder _inputBorder(
    Color color, {
    double width = BloomDimensions.borderThin,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
