import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/listing.dart';

/// Renders a listing's price: a ₹-tier band for party venues, or an exact
/// "₹X,XXX /night" for stays.
class PriceText extends StatelessWidget {
  const PriceText(this.listing, {super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final int? tier = listing.priceTier;
    if (listing.category == ListingCategory.party && tier != null) {
      return Text(
        priceTierSymbols(tier),
        style: AppTextStyles.titleMedium.copyWith(
          color: AppColors.textPrimary,
          letterSpacing: 1,
        ),
      );
    }
    return Text.rich(
      TextSpan(
        text: formatPrice(listing.pricePerNight),
        style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
        children: <InlineSpan>[
          TextSpan(
            text: ' ${AppStrings.perNight}',
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
