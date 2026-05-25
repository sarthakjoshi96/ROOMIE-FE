import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A single "trusted" checklist item: an icon badge plus white label, for use
/// over the dark intro hero.
class FeatureRow extends StatelessWidget {
  const FeatureRow({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceXs),
      child: Row(
        children: <Widget>[
          Container(
            height: AppDimensions.featureBadgeSize,
            width: AppDimensions.featureBadgeSize,
            decoration: BoxDecoration(
              color: AppColors.textOnDark.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconSm,
              color: AppColors.textOnDark,
            ),
          ),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textOnDark),
            ),
          ),
        ],
      ),
    );
  }
}
