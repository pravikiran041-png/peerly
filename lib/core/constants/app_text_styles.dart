import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle heading1 = GoogleFonts.dmSans(
    fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: AppColors.textPrimary
  );
  static TextStyle heading2 = GoogleFonts.dmSans(
    fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.3, color: AppColors.textPrimary
  );
  static TextStyle heading3 = GoogleFonts.dmSans(
    fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary
  );
  static TextStyle bodyLarge = GoogleFonts.dmSans(
    fontSize: 16, fontWeight: FontWeight.w400, height: 1.6, color: AppColors.textPrimary
  );
  static TextStyle bodyMedium = GoogleFonts.dmSans(
    fontSize: 14, fontWeight: FontWeight.w400, height: 1.5, color: AppColors.textPrimary
  );
  static TextStyle bodySmall = GoogleFonts.dmSans(
    fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textPrimary
  );
  static TextStyle label = GoogleFonts.dmSans(
    fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: AppColors.textPrimary
  );
  static TextStyle caption = GoogleFonts.dmSans(
    fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.textMuted
  );
}
