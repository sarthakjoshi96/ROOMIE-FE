import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../application/listing_category_provider.dart';
import '../data/listing_repository.dart';
import '../models/listing.dart';
import 'widgets/filter_sheet.dart';
import 'widgets/property_list_tile.dart';

/// "Available Properties" — search results as a list, with a list/map toggle.
class SearchResultsScreen extends ConsumerStatefulWidget {
  const SearchResultsScreen({super.key, this.headerLabel});

  final String? headerLabel;

  @override
  ConsumerState<SearchResultsScreen> createState() =>
      _SearchResultsScreenState();
}

class _SearchResultsScreenState extends ConsumerState<SearchResultsScreen> {
  bool _showMap = false;

  void _openProperty(Listing listing) =>
      context.push(AppRoutes.property, extra: listing);

  @override
  Widget build(BuildContext context) {
    final ListingCategory category = ref.watch(listingCategoryProvider);
    final List<Listing> listings =
        ref.watch(listingRepositoryProvider).search(category: category);
    final bool isParty = category == ListingCategory.party;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
              child: Row(
                children: <Widget>[
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  Expanded(
                    child: Text(
                      widget.headerLabel ?? AppStrings.resultsTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${listings.length} ${isParty ? AppStrings.venuesAvailableSuffix : AppStrings.staysAvailableSuffix}',
                  style: AppTextStyles.bodySmall,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Padding(
              padding: AppDimensions.screenPadding,
              child: Row(
                children: <Widget>[
                  _FilterButton(
                    onTap: () => showListingFilters(
                      context,
                      category: category,
                      placeCount: listings.length,
                    ),
                  ),
                  const Spacer(),
                  _ListMapToggle(
                    showMap: _showMap,
                    onChanged: (bool v) => setState(() => _showMap = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            Expanded(
              child: _showMap
                  ? _MapPlaceholder(listings: listings)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                      itemCount: listings.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppDimensions.spaceMd),
                      itemBuilder: (_, int i) => PropertyListTile(
                        listing: listings[i],
                        onTap: () => _openProperty(listings[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.tune_rounded, size: 18),
      label: const Text(AppStrings.filtersButton),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.inputBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        ),
      ),
    );
  }
}

class _ListMapToggle extends StatelessWidget {
  const _ListMapToggle({required this.showMap, required this.onChanged});

  final bool showMap;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.chipBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _segment(AppStrings.listView, !showMap, () => onChanged(false)),
          _segment(AppStrings.mapView, showMap, () => onChanged(true)),
        ],
      ),
    );
  }

  Widget _segment(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: selected ? AppColors.textOnPrimary : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Static stand-in for the map. A real map (flutter_map + OSM) drops in here.
class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder({required this.listings});

  final List<Listing> listings;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      decoration: BoxDecoration(
        color: AppColors.mapBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: <Widget>[
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(Icons.map_outlined,
                    size: 40, color: AppColors.textSecondary),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(AppStrings.mapComingSoon, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          if (listings.isNotEmpty)
            Positioned(top: 36, left: 28, child: _PricePin(listings[0])),
          if (listings.length > 1)
            Positioned(top: 96, right: 36, child: _PricePin(listings[1])),
          if (listings.length > 2)
            Positioned(bottom: 80, left: 56, child: _PricePin(listings[2])),
          if (listings.length > 3)
            Positioned(bottom: 40, right: 64, child: _PricePin(listings[3])),
        ],
      ),
    );
  }
}

class _PricePin extends StatelessWidget {
  const _PricePin(this.listing);

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.textPrimary,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Text(
        formatPrice(listing.pricePerNight),
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textOnDark,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
