import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Based on video design
  static const Color primaryDark = Color(0xFF0a1128);
  static const Color primaryNavy = Color(0xFF1a2332);
  static const Color primaryCyan = Color(0xFF00d4ff);
  static const Color primaryTeal = Color(0xFF00bcd4);
  
  // Accent Colors
  static const Color accentBlue = Color(0xFF2196F3);
  static const Color accentCyan = Color(0xFF00E5FF);
  
  // Text Colors
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFB0B0B0);
  static const Color textLight = Color(0xFFE0E0E0);
  
  // Background Colors
  static const Color backgroundDark = Color(0xFF0f1419);
  static const Color backgroundCard = Color(0xFF1e2a38);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFf44336);
  static const Color warning = Color(0xFFFF9800);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0a1128),
      Color(0xFF1a2332),
      Color(0xFF0f1f3a),
    ],
  );
  
  static const LinearGradient cyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00d4ff),
      Color(0xFF00bcd4),
      Color(0xFF0097a7),
    ],
  );
  
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF00d4ff),
      Color(0xFF00bcd4),
    ],
  );
  
  // Shadow Colors
  static const Color shadowColor = Color(0x3300d4ff);
  static BoxShadow glowShadow = BoxShadow(
    color: primaryCyan.withOpacity(0.3),
    blurRadius: 20,
    spreadRadius: 2,
  );
}
