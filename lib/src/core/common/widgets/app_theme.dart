import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';

class AppTheme {
  // ---------------------------
  // COMMON TEXT THEME
  // ---------------------------
  static TextTheme _darkText = TextTheme(
    headlineLarge: GoogleFonts.inter(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      letterSpacing: .3,
      color: ColorConstant.textDark,
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: .3,
      color: ColorConstant.textDark,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: ColorConstant.textDark,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: ColorConstant.textSecondary,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: ColorConstant.textSecondary,
    ),
  );

  static TextTheme _lightText = TextTheme(
    headlineLarge: GoogleFonts.inter(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      letterSpacing: .3,
      color: ColorConstant.textLight,
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: .3,
      color: ColorConstant.textLight,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: ColorConstant.textLight,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: ColorConstant.blackColor,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: Colors.grey,
    ),
  );

  // ---------------------------
  // DARK THEME
  // ---------------------------
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    scaffoldBackgroundColor: ColorConstant.darkBackground,

    colorScheme: const ColorScheme.dark(
      primary: ColorConstant.primaryColor,
      secondary: ColorConstant.secondaryColor,
      surface: ColorConstant.darkCard,
    ),

    textTheme: _darkText,

    appBarTheme: AppBarTheme(
      backgroundColor: ColorConstant.darkBackground,
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: GoogleFonts.inter(
        color: ColorConstant.textDark,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // TEXTFIELD STYLE
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorConstant.inputFieldDark,
      labelStyle: const TextStyle(color: ColorConstant.textSecondary),
      hintStyle: const TextStyle(color: ColorConstant.textSecondary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ColorConstant.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ColorConstant.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: ColorConstant.primaryColor,
          width: 1.5,
        ),
      ),
    ),

    // BUTTON STYLE
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConstant.primaryColor,
        foregroundColor: ColorConstant.textDark,
        minimumSize: const Size(double.infinity, 48),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    // BOTTOM NAV BAR
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorConstant.darkCard,
      selectedItemColor: ColorConstant.primaryColor,
      unselectedItemColor: ColorConstant.textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );

  // ---------------------------
  // LIGHT THEME
  // ---------------------------
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: ColorConstant.lightBackground,

    colorScheme: const ColorScheme.light(
      primary: ColorConstant.primaryColor,
      secondary: ColorConstant.secondaryColor,
      surface: ColorConstant.lightCard,
    ),

    textTheme: _lightText,

    appBarTheme: AppBarTheme(
      backgroundColor: ColorConstant.lightBackground,
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: Colors.black),
      titleTextStyle: GoogleFonts.inter(
        color: ColorConstant.textLight,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // TEXTFIELD STYLE
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorConstant.inputFieldLight,
      labelStyle: TextStyle(color: Colors.grey.shade600),
      hintStyle: TextStyle(color: Colors.grey.shade600),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: ColorConstant.primaryColor,
          width: 1.5,
        ),
      ),
    ),

    // BUTTON STYLE
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorConstant.primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorConstant.lightBackground,
      selectedItemColor: ColorConstant.primaryColor,
      unselectedItemColor: Colors.grey.shade600,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}
