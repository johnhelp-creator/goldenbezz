import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF000000);
  static const Color card = Color(0xFF1A1A1A);
  static const Color cardDark = Color(0xFF111111);
  static const Color gold = Color(0xFFD4A017);
  static const Color goldLight = Color(0xFFE8B84B);
  static const Color goldDark = Color(0xFFB8860B);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color divider = Color(0xFF2A2A2A);
  static const Color redDark = Color(0xFF5C1010);
  static const Color navBackground = Color(0xFF0D0D0D);
}

class AppTextStyles {
  static TextStyle heading1(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary);

  static TextStyle heading2(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary);

  static TextStyle heading3(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary);

  static TextStyle body(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.textPrimary);

  static TextStyle bodySecondary(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondary);

  static TextStyle gold(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.gold);

  static TextStyle goldLarge(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.gold);

  static TextStyle button(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.background);

  static TextStyle label(BuildContext context) =>
      GoogleFonts.rajdhani(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary);
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.gold,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.gold,
      secondary: AppColors.goldLight,
      surface: AppColors.card,
      background: AppColors.background,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.rajdhani(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      iconTheme: const IconThemeData(color: AppColors.gold),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.navBackground,
      selectedItemColor: AppColors.gold,
      unselectedItemColor: AppColors.textSecondary,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.gold, width: 1),
      ),
      hintStyle: const TextStyle(color: AppColors.textSecondary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    useMaterial3: false,
  );
}
