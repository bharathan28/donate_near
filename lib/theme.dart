import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color richRed = Color(0xFFE63946);
  static const Color deepBlue = Color(0xFF2D6DEB);
  static const Color softBlue = Color(0xFFA8D0F0);
  static const Color lightPink = Color(0xFFFFD6D6);
  static const Color mediumGray = Color(0xFF293145);
  static const Color white = Color(0xFFFFFFFF);
}

final ThemeData appTheme = ThemeData(
  fontFamily: GoogleFonts.inter().fontFamily,
  scaffoldBackgroundColor: AppColors.white,
  primaryColor: AppColors.richRed,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.deepBlue,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(color: AppColors.mediumGray, fontSize: 20, fontWeight: FontWeight.w700),
    bodyLarge: TextStyle(color: AppColors.mediumGray, fontSize: 16),
    bodyMedium: TextStyle(color: AppColors.mediumGray.withOpacity(0.9), fontSize: 14),
    labelLarge: TextStyle(color: AppColors.mediumGray, fontWeight: FontWeight.w600),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: AppColors.deepBlue,
    unselectedItemColor: AppColors.mediumGray,
    backgroundColor: Colors.white,
    showUnselectedLabels: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.richRed,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
);
