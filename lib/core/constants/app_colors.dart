import 'package:flutter/material.dart';

/// Central color palette for the entire app.
///
/// Change a value here and it propagates everywhere — this is the single source
/// of truth for theming. Onboarding screens use the dark/brand colors; auth
/// screens use the light surface colors.
abstract final class AppColors {
  AppColors._();

  // ── Brand ────────────────────────────────────────────────────────────────
  /// Primary indigo — solid buttons (intro "Next", auth "Continue"/"Verify").
  static const Color primary = Color(0xFF6C47FF);
  static const Color primaryDark = Color(0xFF5A38E0);

  /// Accent magenta — the brand "X" and the end of the brand gradient.
  static const Color accent = Color(0xFFE94B8A);

  /// Brand gradient used on the welcome "Get Started" button & splash backdrop.
  static const List<Color> brandGradient = <Color>[
    Color(0xFF7C5CFF),
    Color(0xFFE94B8A),
  ];

  // ── Dark onboarding surfaces ───────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0E0A1F);
  static const Color darkSurface = Color(0xFF1B1730);
  static const Color darkBorder = Color(0xFF2E2A45);

  // ── Light (auth) surfaces ──────────────────────────────────────────────────
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF6F6FB);
  static const Color inputBorder = Color(0xFFE2E2EC);
  static const Color inputFill = Color(0xFFFAFAFD);

  // ── Text ───────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF15131F);
  static const Color textSecondary = Color(0xFF6B6878);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnDarkMuted = Color(0xCCFFFFFF); // ~80% white
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color link = primary;

  // ── Feedback ─────────────────────────────────────────────────────────────-
  static const Color success = Color(0xFF22B07D);
  static const Color available = success;
  static const Color error = Color(0xFFE5484D);

  // ── Catalog UI ───────────────────────────────────────────────────────────-
  static const Color rating = Color(0xFFFFB400); // star gold
  static const Color cardBorder = Color(0xFFEDEDF3);
  static const Color chipBackground = Color(0xFFF1F0F7);
  static const Color shadow = Color(0x14000000);
  static const Color mapBackground = Color(0xFFE8EEE4);
  static const Color reviewAction = Color(0xFFE5487B);

  // ── Misc ───────────────────────────────────────────────────────────────────
  /// Dark scrim layered over hero photos so text stays legible.
  static const Color heroScrimTop = Color(0x33000000);
  static const Color heroScrimBottom = Color(0xCC0E0A1F);
}
