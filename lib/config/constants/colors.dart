import 'package:flutter/material.dart';

class AppColors {
// Primary Brand Colors
  static const Color primary = Color(0xFF5B5FEF);
  static const Color secondary = Color(0xFF7B61FF);
  static const Color accent = Color(0xFF00C2FF);

// Gradient Colors
  static const Color gradientStart = Color(0xFF5B5FEF);
  static const Color gradientEnd = Color(0xFF7B61FF);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      gradientStart,
      gradientEnd,
    ],
  );

// Light Theme
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1E293B);
  static const Color lightSubText = Color(0xFF64748B);

// Dark Theme
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkText = Color(0xFFF8FAFC);
  static const Color darkSubText = Color(0xFFCBD5E1);

// Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

// Job Status Colors
  static const Color applied = Color(0xFF2563EB);
  static const Color shortlisted = Color(0xFF8B5CF6);
  static const Color interview = Color(0xFFF97316);
  static const Color selected = Color(0xFF16A34A);
  static const Color rejected = Color(0xFFDC2626);

// AI Feature Colors
  static const Color aiPrimary = Color(0xFF9333EA);
  static const Color aiSecondary = Color(0xFF06B6D4);

// Border Colors
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF334155);

// Icon Colors
  static const Color iconLight = Color(0xFF475569);
  static const Color iconDark = Color(0xFFCBD5E1);

// Neutral Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static const Color grey50 = Color(0xFFF8FAFC);
  static const Color grey100 = Color(0xFFF1F5F9);
  static const Color grey200 = Color(0xFFE2E8F0);
  static const Color grey300 = Color(0xFFCBD5E1);
  static const Color grey400 = Color(0xFF94A3B8);
  static const Color grey500 = Color(0xFF64748B);
  static const Color grey600 = Color(0xFF475569);
  static const Color grey700 = Color(0xFF334155);
  static const Color grey800 = Color(0xFF1E293B);
  static const Color grey900 = Color(0xFF0F172A);

// Dashboard Cards
  static const Color resumeScore = Color(0xFF3B82F6);
  static const Color applicationCount = Color(0xFF8B5CF6);
  static const Color interviewCount = Color(0xFFF97316);
  static const Color skillProgress = Color(0xFF10B981);

// Shadow Color
  static Color shadow = Colors.black.withValues(alpha: 0.08);
}