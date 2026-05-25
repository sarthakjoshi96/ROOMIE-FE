import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/listing.dart';
import 'widgets/listing_image.dart';
import 'widgets/rating_label.dart';
import 'widgets/wishlist_button.dart';

/// Full property detail: hero, key features, description, highlights and the
/// Call / Message / Review action bar.
class PropertyDetailsScreen extends StatelessWidget {
  const PropertyDetailsScreen({super.key, required this.listing});

  final Listing listing;

  static const int _highlightsPreview = 3;

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.comingSoon)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          _Hero(onBack: () => context.pop()),
          Padding(
            padding: AppDimensions.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: AppDimensions.spaceLg),
                Text(listing.title, style: AppTextStyles.headlineMedium),
                const SizedBox(height: AppDimensions.spaceXxs),
                Text(listing.location, style: AppTextStyles.bodyLarge),
                const SizedBox(height: AppDimensions.spaceSm),
                Row(
                  children: <Widget>[
                    RatingLabel(
                      rating: listing.rating,
                      reviewCount: listing.reviewCount,
                    ),
                    if (listing.isVerified) ...<Widget>[
                      const SizedBox(width: AppDimensions.spaceMd),
                      const _VerifiedBadge(),
                    ],
                  ],
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                _Features(features: listing.features),
                const SizedBox(height: AppDimensions.spaceLg),
                const Divider(color: AppColors.cardBorder, height: 1),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(AppStrings.aboutProperty, style: AppTextStyles.titleLarge),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(listing.description, style: AppTextStyles.bodyLarge),
                const SizedBox(height: AppDimensions.spaceLg),
                Text(AppStrings.highlights, style: AppTextStyles.titleLarge),
                const SizedBox(height: AppDimensions.spaceSm),
                _Highlights(
                  highlights: listing.highlights,
                  preview: _highlightsPreview,
                ),
                const SizedBox(height: AppDimensions.spaceXl),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _ActionBar(
        onCall: () => _comingSoon(context),
        onMessage: () => _comingSoon(context),
        onReview: () => _comingSoon(context),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        const ListingImage(
          width: double.infinity,
          height: AppDimensions.propertyHeroHeight,
          borderRadius: BorderRadius.zero,
        ),
        Positioned(
          left: 12,
          right: 12,
          top: 0,
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _CircleButton(icon: Icons.arrow_back_rounded, onTap: onBack),
                const WishlistButton(onImage: true),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: AppColors.background,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textPrimary),
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  const _VerifiedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.verified_rounded,
              size: 16, color: AppColors.success),
          const SizedBox(width: 4),
          Text(
            AppStrings.verifiedProperty,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.success,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Features extends StatelessWidget {
  const _Features({required this.features});

  final List<Amenity> features;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          for (final Amenity a in features)
            Padding(
              padding: const EdgeInsets.only(right: AppDimensions.spaceLg),
              child: SizedBox(
                width: 64,
                child: Column(
                  children: <Widget>[
                    Icon(a.icon, color: AppColors.primary),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      a.label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Highlights extends StatelessWidget {
  const _Highlights({required this.highlights, required this.preview});

  final List<String> highlights;
  final int preview;

  @override
  Widget build(BuildContext context) {
    final List<String> shown = highlights.take(preview).toList();
    final int extra = highlights.length - shown.length;

    return Wrap(
      spacing: AppDimensions.spaceLg,
      runSpacing: AppDimensions.spaceSm,
      children: <Widget>[
        for (final String h in shown)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.check_rounded,
                  size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(h, style: AppTextStyles.bodyMedium),
            ],
          ),
        if (extra > 0)
          Text(
            '+$extra ${AppStrings.moreSuffix}',
            style: AppTextStyles.link,
          ),
      ],
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.onCall,
    required this.onMessage,
    required this.onReview,
  });

  final VoidCallback onCall;
  final VoidCallback onMessage;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Row(
          children: <Widget>[
            OutlinedButton.icon(
              onPressed: onCall,
              icon: const Icon(Icons.call_rounded, size: 18),
              label: const Text(AppStrings.call),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                minimumSize: const Size(0, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: ElevatedButton(
                onPressed: onMessage,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 52),
                ),
                child: const Text(AppStrings.message),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: ElevatedButton(
                onPressed: onReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.reviewAction,
                  minimumSize: const Size(0, 52),
                ),
                child: const Text(AppStrings.review),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
