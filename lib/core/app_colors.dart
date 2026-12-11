import 'dart:math' as math;

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const primary = Color(0xFFEF2A39);
  static const primaryLight = Color(0xFFFF939B);
  static const textDark = Color(0xFF3C2F2F);
  static const textGrey = Color(0xFF6A6A6A);
  static const fieldFill = Colors.white;
  static const fieldBorder = Color(0xFFEAEAEA);
  static const background = Colors.white;
  static const error = Color(0xFFD32F2F);
  static const success = Color(0xFF2E7D32);
  static const chipGrey = Color(0xFFF3F4F6);
  static const star = Color(0xFFFF9633);
  static const mild = Color(0xFF1CC019);
  static const buttonDark = Color(0xFF3C2F2F);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    transform: GradientRotation(-8.43 * math.pi / 180),
    colors: [primaryLight, primary],
    stops: [0.0066, 0.647],
  );

  static const cardShadow = BoxShadow(
    color: Color(0x21000000),
    offset: Offset(0, 6),
    blurRadius: 17,
  );
}
