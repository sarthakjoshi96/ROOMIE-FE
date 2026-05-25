import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Centralized text styles, built on Poppins. To switch the app's typeface,
/// change the single `GoogleFonts.poppins` call in [_font].
abstract final class AppTextStyles {
  AppTextStyles._();

  static TextStyle _font({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double height = 1.3,
    double? letterSpacing,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // ── Headings ───────────────────────────────────────────────────────────────
  static TextStyle get displayLarge =>
      _font(size: 32, weight: FontWeight.w700, height: 1.15);
  static TextStyle get headlineLarge =>
      _font(size: 28, weight: FontWeight.w700, height: 1.2);
  static TextStyle get headlineMedium =>
      _font(size: 24, weight: FontWeight.w600, height: 1.25);
  static TextStyle get titleLarge => _font(size: 20, weight: FontWeight.w600);
  static TextStyle get titleMedium => _font(size: 16, weight: FontWeight.w600);

  // ── Body ───────────────────────────────────────────────────────────────────
  static TextStyle get bodyLarge =>
      _font(size: 16, color: AppColors.textSecondary, height: 1.45);
  static TextStyle get bodyMedium =>
      _font(size: 14, color: AppColors.textSecondary, height: 1.45);
  static TextStyle get bodySmall =>
      _font(size: 12, color: AppColors.textSecondary, height: 1.4);

  // ── Labels / buttons ───────────────────────────────────────────────────────
  static TextStyle get button =>
      _font(size: 16, weight: FontWeight.w600, color: AppColors.textOnPrimary);
  static TextStyle get link =>
      _font(size: 14, weight: FontWeight.w600, color: AppColors.link);

  // ── Brand wordmark ─────────────────────────────────────────────────────────
  static TextStyle brand({required double size, required Color color}) =>
      _font(size: size, weight: FontWeight.w800, color: color, letterSpacing: -0.5);
}
