import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/listing.dart';
import 'listing_image.dart';
import 'rating_label.dart';
import 'wishlist_button.dart';

/// Vertical listing card used in horizontal carousels (e.g. "Recommended").
class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key, required this.listing, this.onTap});

  final Listing listing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: AppDimensions.propertyCardWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Stack(
              children: <Widget>[
                ListingImage(
                  width: AppDimensions.propertyCardWidth,
                  height: AppDimensions.propertyCardImageHeight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                ),
                const Positioned(
                  top: AppDimensions.spaceXs,
                  right: AppDimensions.spaceXs,
                  child: WishlistButton(onImage: true, size: 18),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Text(
              listing.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleMedium,
            ),
            Text(
              listing.location,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Row(
              children: <Widget>[
                RatingLabel(
                  rating: listing.rating,
                  reviewCount: listing.reviewCount,
                  compact: true,
                ),
                const Spacer(),
                Text.rich(
                  TextSpan(
                    text: formatPrice(listing.pricePerNight),
                    style: AppTextStyles.titleMedium
                        .copyWith(color: AppColors.textPrimary),
                    children: <InlineSpan>[
                      TextSpan(
                        text: ' ${AppStrings.perNight}',
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
