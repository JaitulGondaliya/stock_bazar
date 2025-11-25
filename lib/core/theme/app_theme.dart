import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    const colors = AppColorsExtension(
      primaryBrand: AppPalette.blue600,
      success: AppPalette.green600,
      error: AppPalette.red600,
      warning: AppPalette.yellow600,
      primaryText: AppPalette.slate900,
      secondaryText: AppPalette.slate500,
      surface: AppPalette.slate50, // Using slate50 as surface/background base
      background: AppPalette.slate50,
      border: AppPalette.slate200,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme.light(
        primary: colors.primaryBrand,
        surface: Colors.white, // Cards are white
        onSurface: colors.primaryText,
        error: colors.error,
      ),
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.light().textTheme,
      ).apply(bodyColor: colors.primaryText, displayColor: colors.primaryText),
      cardTheme: const CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: colors.primaryText),
        titleTextStyle: TextStyle(
          color: colors.primaryText,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      extensions: [
        colors.copyWith(surface: Colors.white), // Override surface for cards
      ],
    );
  }

  static ThemeData get darkTheme {
    const colors = AppColorsExtension(
      primaryBrand: AppPalette.blue500,
      success: AppPalette.green500,
      error: AppPalette.red500,
      warning: AppPalette.yellow500,
      primaryText: AppPalette.slate100,
      secondaryText: AppPalette.slate400,
      surface: AppPalette.slate800,
      background: Color(0xFF111827), // Slate 900 for background
      border: AppPalette.slate700,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme.dark(
        primary: colors.primaryBrand,
        surface: colors.surface,
        onSurface: colors.primaryText,
        error: colors.error,
      ),
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme,
      ).apply(bodyColor: colors.primaryText, displayColor: colors.primaryText),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: colors.primaryText),
        titleTextStyle: TextStyle(
          color: colors.primaryText,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      extensions: [colors],
    );
  }
}
