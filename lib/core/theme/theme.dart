import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Light palette
  static const lightBackground = Color(0xFFF1EBDD);
  static const lightSurface = Color(0xFFFAF7F0);
  static const lightPrimary = Color(0xFF344638);
  static const lightSecondary = Color(0xFFA47752);
  static const lightText = Color(0xFF273329);
  static const lightMuted = Color(0xFF766E60);

  // Dark palette
  static const darkBackground = Color(0xFF202820);
  static const darkSurface = Color(0xFF2B342C);
  static const darkPrimary = Color(0xFFD0B38B);
  static const darkSecondary = Color(0xFFB99A76);
  static const darkText = Color(0xFFF2EBDD);
  static const darkMuted = Color(0xFFB8B9A9);
}

class AppTheme {
  AppTheme._();

  static const String bodyFont = 'DMSans';
  static const String displayFont = 'CormorantGaramond';

  static ThemeData get lightTheme {
    const scheme = ColorScheme.light(
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightSurface,
      secondary: AppColors.lightSecondary,
      onSecondary: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightText,
      error: Color(0xFFB64C43),
    );

    return _buildTheme(
      scheme: scheme,
      background: AppColors.lightBackground,
      muted: AppColors.lightMuted,
    );
  }

  static ThemeData get darkTheme {
    const scheme = ColorScheme.dark(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkBackground,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkBackground,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText,
      error: Color(0xFFEF8A80),
    );

    return _buildTheme(
      scheme: scheme,
      background: AppColors.darkBackground,
      muted: AppColors.darkMuted,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme scheme,
    required Color background,
    required Color muted,
  }) {
    final baseTextTheme = ThemeData(
      colorScheme: scheme,
      fontFamily: bodyFont,
    ).textTheme;

    final editorialTextTheme = baseTextTheme.copyWith(
      displayLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: 52,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      displayMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 42,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      bodyLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 16,
        color: scheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        color: scheme.onSurface,
      ),
      bodySmall: TextStyle(fontFamily: bodyFont, fontSize: 12, color: muted),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: bodyFont,
      textTheme: editorialTextTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: displayFont,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),

      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: muted.withValues(alpha: 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primary.withValues(alpha: 0.12),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            fontFamily: bodyFont,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      dividerTheme: DividerThemeData(
        color: muted.withValues(alpha: 0.2),
        thickness: 0.7,
      ),
    );
  }
}
