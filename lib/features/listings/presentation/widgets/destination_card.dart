import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/destination.dart';
import 'listing_image.dart';

/// Popular-destination tile: image with the place name and stay count below.
class DestinationCard extends StatelessWidget {
  const DestinationCard({super.key, required this.destination, this.onTap});

  final Destination destination;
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
            Text(destination.name, style: AppTextStyles.titleMedium),
            Text(
              '${groupThousands(destination.stayCount)}${AppStrings.staysCountSuffix}',
              style: AppTextStyles.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
