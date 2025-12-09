import 'package:flutter/material.dart';

class AppTheme {
  // Fresh color scheme - Teal Blue & Coral Orange
  static const Color _primaryColor = Color(0xFF00796B); // Teal
  static const Color _primaryLight = Color(0xFF48A999);
  static const Color _primaryDark = Color(0xFF004C40);

  static const Color _secondaryColor = Color(0xFFFF7043); // Coral
  static const Color _secondaryLight = Color(0xFFFFA270);
  static const Color _secondaryDark = Color(0xFFC63F17);

  static const Color _backgroundLight = Color(0xFFF4F6F8);
  static const Color _surfaceLight = Color(0xFFFFFFFF);
  static const Color _errorLight = Color(0xFFD32F2F);
  static const Color _onPrimaryLight = Color(0xFFFFFFFF);
  static const Color _onSecondaryLight = Color(0xFFFFFFFF);
  static const Color _onBackgroundLight = Color(0xFF000000);
  static const Color _onSurfaceLight = Color(0xFF000000);
  static const Color _onErrorLight = Color(0xFFFFFFFF);

  // Dark theme colors
  static const Color _backgroundDark = Color(0xFF0D0D0D);
  static const Color _surfaceDark = Color(0xFF1A1A1A);
  static const Color _errorDark = Color(0xFFEF9A9A);
  static const Color _onPrimaryDark = Color(0xFFFFFFFF);
  static const Color _onSecondaryDark = Color(0xFFFFFFFF);
  static const Color _onBackgroundDark = Color(0xFFFFFFFF);
  static const Color _onSurfaceDark = Color(0xFFFFFFFF);
  static const Color _onErrorDark = Color(0xFF000000);

  static final ThemeData lightTheme = ThemeData(
    colorScheme: const ColorScheme.light(
      primary: _primaryColor,
      primaryContainer: _primaryDark,
      secondary: _secondaryColor,
      secondaryContainer: _secondaryDark,
      background: _backgroundLight,
      surface: _surfaceLight,
      error: _errorLight,
      onPrimary: _onPrimaryLight,
      onSecondary: _onSecondaryLight,
      onBackground: _onBackgroundLight,
      onSurface: _onSurfaceLight,
      onError: _onErrorLight,
    ),
    scaffoldBackgroundColor: _backgroundLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: _primaryColor,
      foregroundColor: _onPrimaryLight,
      elevation: 4,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontFamily: 'Poppins', fontSize: 32, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontFamily: 'Poppins', fontSize: 28, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontFamily: 'Poppins', fontSize: 24, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontFamily: 'OpenSans', fontSize: 16),
      bodyMedium: TextStyle(fontFamily: 'OpenSans', fontSize: 14),
      bodySmall: TextStyle(fontFamily: 'OpenSans', fontSize: 12),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryLight, width: 2),
      ),
      filled: true,
      fillColor: _surfaceLight,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: _onPrimaryLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _surfaceLight,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: const ColorScheme.dark(
      primary: _primaryLight,
      primaryContainer: _primaryColor,
      secondary: _secondaryLight,
      secondaryContainer: _secondaryColor,
      background: _backgroundDark,
      surface: _surfaceDark,
      error: _errorDark,
      onPrimary: _onPrimaryDark,
      onSecondary: _onSecondaryDark,
      onBackground: _onBackgroundDark,
      onSurface: _onSurfaceDark,
      onError: _onErrorDark,
    ),
    scaffoldBackgroundColor: _backgroundDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: _surfaceDark,
      foregroundColor: _onSurfaceDark,
      elevation: 4,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontFamily: 'Poppins', fontSize: 32, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontFamily: 'Poppins', fontSize: 28, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontFamily: 'Poppins', fontSize: 24, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontFamily: 'OpenSans', fontSize: 16),
      bodyMedium: TextStyle(fontFamily: 'OpenSans', fontSize: 14),
      bodySmall: TextStyle(fontFamily: 'OpenSans', fontSize: 12),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryLight, width: 2),
      ),
      filled: true,
      fillColor: _surfaceDark,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: _onPrimaryDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        textStyle: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _surfaceDark,
    ),
  );
}
