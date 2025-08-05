import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constrants/colors.dart';
import '../../constrants/sizes.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: kColorBackground,
    primaryColor: kColorPrimary,
    fontFamily: GoogleFonts.inter().fontFamily,

    colorScheme: const ColorScheme.light(
      primary: kColorPrimary,
      secondary: kColorAccent,
      surface: kColorSurface,
      background: kColorBackground,
      error: kColorError,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: kColorBackground,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: kColorBackground,
      titleTextStyle: GoogleFonts.inter(
        color: kColorText,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
      iconTheme: const IconThemeData(color: kColorText),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: kSpacingM, vertical: kSpacingM),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusM),
        borderSide: const BorderSide(color: kColorBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusM),
        borderSide: const BorderSide(color: kColorBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusM),
        borderSide: const BorderSide(color: kColorPrimary, width: 2.0),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kColorPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusM)),
        padding: const EdgeInsets.symmetric(vertical: kSpacingM, horizontal: kSpacingL),
        textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: kColorPrimary,
      unselectedItemColor: kColorTextSecondary,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
      elevation: 2.0,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: kColorPrimary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadiusL)),
    ),
  );
}