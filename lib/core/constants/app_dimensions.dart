import 'package:flutter/widgets.dart';

/// Spacing, sizing and radius tokens on a 4pt grid. Tune layout app-wide here.
abstract final class AppDimensions {
  AppDimensions._();

  // ── Spacing scale ──────────────────────────────────────────────────────────
  static const double spaceXxs = 4;
  static const double spaceXs = 8;
  static const double spaceSm = 12;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double spaceXxl = 48;

  /// Standard horizontal page gutter.
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 24);

  // ── Radii ────────────────────────────────────────────────────────────────-
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 28;

  // ── Controls ───────────────────────────────────────────────────────────────
  static const double buttonHeight = 56;
  static const double inputHeight = 58;

  // ── Brand wordmark ─────────────────────────────────────────────────────────
  static const double brandFontSize = 40;
  static const double splashBrandFontSize = 46;

  // ── OTP cells ──────────────────────────────────────────────────────────────
  static const double otpCellWidth = 48;
  static const double otpCellHeight = 56;

  // ── Icons ────────────────────────────────────────────────────────────────-
  static const double iconSm = 18;
  static const double iconMd = 24;
  static const double iconLg = 32;

  // ── Misc ───────────────────────────────────────────────────────────────────
  static const double pageIndicatorDotSize = 8;
  static const double featureBadgeSize = 36;

  // ── Catalog ────────────────────────────────────────────────────────────────
  static const double bottomNavHeight = 64;
  static const double quickFilterSize = 56;
  static const double destinationCardWidth = 152;
  static const double destinationCardHeight = 112;
  static const double propertyCardWidth = 220;
  static const double propertyCardImageHeight = 130;
  static const double listingThumbSize = 104;
  static const double propertyHeroHeight = 300;
}
