import 'package:flutter/material.dart';

class AppSizes {
  // Spacing scale (multiples of 4)
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  // Border radius
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusFull = 100;

  // Shadow
  static BoxShadow cardShadow = BoxShadow(
    color: const Color(0xFF6C4EF5).withOpacity(0.06),
    blurRadius: 16,
    offset: const Offset(0, 4),
  );
}
