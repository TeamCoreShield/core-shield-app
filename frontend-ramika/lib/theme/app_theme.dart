import 'package:material_ui/material_ui.dart';

// Encapsulates the shared color palette.
class AppColors {
  static const primary = Color(0xFF4BDFC9);
  static const accent = Color(0xFFFF9280);
  static const card = Color(0xFF182126);
  static const background = Color(0xFF0B1114);
  static const heading = Color(0xFFE6EFFD);
  static const text = Color(0xFFBBC9DB);
  static const border = Color(0xFF29343B);

  // Keep existing screen references connected to the shared palette.
  static const navy = heading;
  static const darkNavy = card;
  static const teal = primary;
  static const aqua = primary;
  static const blue = accent;
  static const lightAqua = card;
  static const secondary = text;
  static const white = card;
}

// Encapsulates the shared font families and heading styles.
class AppTypography {
  static const headingFontFamily = 'Montserrat';
  static const bodyFontFamily = 'Inter';

  static TextStyle heading({
    required double size,
    FontWeight weight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: headingFontFamily,
      color: AppColors.heading,
      fontSize: size,
      fontWeight: weight,
    );
  }
}

// Applies the shared dark theme and typography.
class AppTheme {
  static ThemeData get darkTheme {
    final baseTextTheme = ThemeData.dark().textTheme.apply(
      fontFamily: AppTypography.bodyFontFamily,
      bodyColor: AppColors.text,
      displayColor: AppColors.heading,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: AppTypography.bodyFontFamily,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.card,
        onPrimary: AppColors.background,
        onSecondary: AppColors.background,
        onSurface: AppColors.heading,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: AppTypography.heading(size: 57),
        displayMedium: AppTypography.heading(size: 45),
        displaySmall: AppTypography.heading(size: 36),
        headlineLarge: AppTypography.heading(size: 32),
        headlineMedium: AppTypography.heading(size: 28),
        headlineSmall: AppTypography.heading(size: 24),
        titleLarge: AppTypography.heading(size: 22),
        titleMedium: AppTypography.heading(size: 16),
        titleSmall: AppTypography.heading(size: 14),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.heading,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        hintStyle: const TextStyle(color: AppColors.text),
        prefixIconColor: AppColors.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.card,
        contentTextStyle: TextStyle(color: AppColors.heading),
      ),
    );
  }
}
