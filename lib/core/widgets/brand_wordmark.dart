import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../theme/app_text_styles.dart';

/// The "StayX" wordmark — [AppStrings.brandPrefix] in [color] followed by the
/// accented [AppStrings.brandAccent]. Brand text comes from constants, so a
/// rebrand is a one-file change.
class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key, this.fontSize, this.color, this.accentColor});

  final double? fontSize;
  final Color? color;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final double size = fontSize ?? AppDimensions.brandFontSize;
    final Color base = color ?? AppColors.textOnDark;
    final Color accent = accentColor ?? AppColors.accent;

    return Text.rich(
      TextSpan(
        children: <TextSpan>[
          TextSpan(
            text: AppStrings.brandPrefix,
            style: AppTextStyles.brand(size: size, color: base),
          ),
          TextSpan(
            text: AppStrings.brandAccent,
            style: AppTextStyles.brand(size: size, color: accent),
          ),
        ],
      ),
    );
  }
}
