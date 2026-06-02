import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'listing_image.dart';

/// Party-venue event category tile (Wedding, Birthday, …): image + label.
class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: AppDimensions.destinationCardWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ListingImage(
              width: AppDimensions.destinationCardWidth,
              height: AppDimensions.destinationCardHeight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Text(label, style: AppTextStyles.titleMedium),
          ],
        ),
      ),
    );
  }
}
