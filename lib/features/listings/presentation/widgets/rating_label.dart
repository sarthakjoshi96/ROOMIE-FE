import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';

/// "★ 4.8 (120 reviews)" — set [compact] to hide the review count.
class RatingLabel extends StatelessWidget {
  const RatingLabel({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.compact = false,
  });

  final double rating;
  final int reviewCount;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Icon(Icons.star_rounded, size: 18, color: AppColors.rating),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (!compact) ...<Widget>[
          const SizedBox(width: 4),
          Text(
            '($reviewCount ${AppStrings.reviewsSuffix})',
            style: AppTextStyles.bodySmall,
          ),
        ],
      ],
    );
  }
}
