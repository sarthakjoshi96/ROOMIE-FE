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

/// Horizontal listing row used in search results: thumbnail + details, with
/// price, availability and quick call/message actions.
class PropertyListTile extends StatelessWidget {
  const PropertyListTile({
    super.key,
    required this.listing,
    this.onTap,
    this.onCall,
    this.onMessage,
  });

  final Listing listing;
  final VoidCallback? onTap;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceSm),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: const <BoxShadow>[
            BoxShadow(color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const ListingImage(
              width: AppDimensions.listingThumbSize,
              height: AppDimensions.listingThumbSize,
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          listing.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.titleMedium,
                        ),
                      ),
                      const WishlistButton(size: 20),
                    ],
                  ),
                  Text(
                    listing.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall,
                  ),
                  const SizedBox(height: AppDimensions.spaceXxs),
                  RatingLabel(
                    rating: listing.rating,
                    reviewCount: listing.reviewCount,
                  ),
                  const SizedBox(height: AppDimensions.spaceXs),
                  Row(
                    children: <Widget>[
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
                      const Spacer(),
                      _RoundIconButton(
                        icon: Icons.call_rounded,
                        onTap: onCall ?? onTap,
                      ),
                      const SizedBox(width: AppDimensions.spaceXs),
                      _RoundIconButton(
                        icon: Icons.chat_bubble_outline_rounded,
                        onTap: onMessage ?? onTap,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spaceXxs),
                  if (listing.isAvailable)
                    Text(
                      AppStrings.available,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.available,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: AppColors.chipBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: AppColors.textPrimary),
      ),
    );
  }
}
