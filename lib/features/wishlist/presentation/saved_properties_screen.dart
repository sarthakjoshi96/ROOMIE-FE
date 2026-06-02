import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';
import '../../listings/data/listing_repository.dart';
import '../../listings/models/listing.dart';
import '../../listings/presentation/widgets/listing_image.dart';
import '../../listings/presentation/widgets/price_text.dart';

/// Wishlist tab — the user's saved/shortlisted properties.
class SavedPropertiesScreen extends ConsumerWidget {
  const SavedPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Listing> saved = ref.watch(listingRepositoryProvider).saved();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const SizedBox(height: AppDimensions.spaceSm),
            Center(
              child: Text(
                AppStrings.savedPropertiesTitle,
                style: AppTextStyles.titleLarge,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                itemCount: saved.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: AppDimensions.spaceLg, color: Colors.transparent),
                itemBuilder: (_, int i) => _SavedTile(
                  listing: saved[i],
                  onTap: () =>
                      context.push(AppRoutes.property, extra: saved[i]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: PrimaryButton(
                label: AppStrings.viewSavedProperties,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.comingSoon)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedTile extends StatelessWidget {
  const _SavedTile({required this.listing, required this.onTap});

  final Listing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      child: Row(
        children: <Widget>[
          const ListingImage(width: 80, height: 80),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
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
                const SizedBox(height: AppDimensions.spaceXxs),
                PriceText(listing),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
