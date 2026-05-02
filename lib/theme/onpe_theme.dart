import 'package:flutter/material.dart';
import 'onpe_colors.dart';

ThemeData buildOnpeTheme() {
  const base = TextTheme(
    titleLarge: TextStyle(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
    ),
    titleMedium: TextStyle(fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(height: 1.35),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: OnpeColors.navy,
      primary: OnpeColors.navy,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: OnpeColors.surfaceGray,
    appBarTheme: const AppBarTheme(
      backgroundColor: OnpeColors.navy,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    dividerTheme: const DividerThemeData(color: Color(0xFFE0E0E0)),
    textTheme: base.apply(
      bodyColor: OnpeColors.textDark,
      displayColor: OnpeColors.textDark,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFEEEEEE),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    ),
  );
}
