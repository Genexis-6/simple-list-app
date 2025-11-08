import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:list_app/utils/constants/sizes.dart';
import '../constants/colors.dart';

class KAppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: GoogleFonts.jost().fontFamily,

    // Color Scheme
    colorScheme: ColorScheme.light(
      primary: KColors.blueGray,
      secondary: KColors.blueGrayDark,
      surface: KColors.white,
      error: KColors.error,
      onPrimary: Colors.white,
      onSurface: Colors.black87,
    ),

    // Scaffold & AppBar
    scaffoldBackgroundColor: KColors.lightGray,
    appBarTheme: const AppBarTheme(
      backgroundColor: KColors.white,
      foregroundColor: Colors.black87,
      elevation: 2,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.grey,
    ),

    // Cards & Containers
    cardTheme: CardThemeData(
      color: KColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(KSize.borderRaduisMd)),
    ),

    // Input Fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: KColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: const TextStyle(color: KColors.gray),
      hintStyle: const TextStyle(color: KColors.gray),
      border: _border(KColors.blueGray),
      enabledBorder: _border(KColors.blueGray),
      focusedBorder: _border(KColors.blueGray, width: 2),
      errorBorder: _border(KColors.error),
      focusedErrorBorder: _border(KColors.error, width: 2),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: KColors.blueGrayDark,
        foregroundColor: Colors.white,
        elevation: 4,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(KSize.borderRaduisMd)),
      ),
    ),

    // Text
    textTheme: TextTheme(
      headlineMedium: GoogleFonts.jost(fontSize: 20, fontWeight: FontWeight.w600, color: KColors.darkBg),
      bodyLarge: GoogleFonts.jost(color: Colors.black87),
      bodyMedium: GoogleFonts.jost(color: KColors.darkBg),
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: GoogleFonts.jost().fontFamily,

    colorScheme: ColorScheme.dark(
      primary: KColors.darkBlueGray,
      secondary: KColors.darkBlueGray,
      surface: KColors.darkSurface,
      error: KColors.error,
      onPrimary: Colors.white,
      onSurface: Colors.white70,
    ),

    scaffoldBackgroundColor: KColors.darkBg,
    appBarTheme: AppBarTheme(
      backgroundColor: KColors.darkSurface,
      foregroundColor: Colors.white,
      elevation: 2,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withAlpha(50),
    ),

    cardTheme: CardThemeData(
      color: KColors.darkSurface,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(KSize.borderRaduisMd)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: KColors.darkSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: const TextStyle(color: KColors.darkGray),
      hintStyle: const TextStyle(color: KColors.darkGray),
      border: _border(KColors.darkBlueGray),
      enabledBorder: _border(KColors.darkBlueGray),
      focusedBorder: _border(KColors.darkBlueGray, width: 2),
      errorBorder: _border(KColors.error),
      focusedErrorBorder: _border(KColors.error, width: 2),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: KColors.darkBlueGray,
        foregroundColor: Colors.white,
        elevation: 6,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(KSize.borderRaduisMd)),
      ),
    ),
  );

  static OutlineInputBorder _border(Color color, {double width = 1.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}