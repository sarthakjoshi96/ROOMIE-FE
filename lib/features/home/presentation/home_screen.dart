import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/main_tab_provider.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../listings/application/listing_category_provider.dart';
import '../../listings/data/listing_repository.dart';
import '../../listings/models/destination.dart';
import '../../listings/models/listing.dart';
import '../../listings/presentation/widgets/category_card.dart';
import '../../listings/presentation/widgets/destination_card.dart';
import '../../listings/presentation/widgets/property_card.dart';

/// Home tab — the Stays / Party Venues browse surface. The selected category is
/// shared via [listingCategoryProvider] so Search and Results stay in sync.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ListingRepository repo = ref.watch(listingRepositoryProvider);
    final ListingCategory category = ref.watch(listingCategoryProvider);
    final bool isParty = category == ListingCategory.party;
    final List<Listing> listings = repo.search(category: category);

    void openSearch() => ref.read(mainTabIndexProvider.notifier).state = 1;
    void openResults(String label) =>
        context.push(AppRoutes.results, extra: label);
    void openProperty(Listing l) =>
        context.push(AppRoutes.property, extra: l);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppDimensions.spaceXl),
          children: <Widget>[
            const SizedBox(height: AppDimensions.spaceMd),
            const Padding(
              padding: AppDimensions.screenPadding,
              child: _HomeHeader(),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            Padding(
              padding: AppDimensions.screenPadding,
              child: _CategoryToggle(
                value: category,
                onChanged: (ListingCategory c) =>
                    ref.read(listingCategoryProvider.notifier).state = c,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Padding(
              padding: AppDimensions.screenPadding,
              child: _HomeSearchBar(
                hint: isParty
                    ? AppStrings.homeSearchHintVenues
                    : AppStrings.homeSearchHint,
                onTap: openSearch,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Padding(
              padding: AppDimensions.screenPadding,
              child: _QuickFilters(onTap: openSearch),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            Padding(
              padding: AppDimensions.screenPadding,
              child: _SectionHeader(
                title: isParty
                    ? AppStrings.popularCategories
                    : AppStrings.popularDestinations,
                onViewAll: () => openResults(
                  isParty
                      ? AppStrings.popularCategories
                      : AppStrings.popularDestinations,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            SizedBox(
              height: 174,
              child: isParty
                  ? _CategoryCarousel(
                      categories: repo.partyCategories(),
                      onTap: openResults,
                    )
                  : _DestinationCarousel(
                      destinations: repo.popularDestinations(),
                      onTap: openResults,
                    ),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            Padding(
              padding: AppDimensions.screenPadding,
              child: _SectionHeader(
                title: isParty
                    ? AppStrings.popularVenues
                    : AppStrings.recommendedForYou,
                onViewAll: () => openResults(
                  isParty
                      ? AppStrings.popularVenues
                      : AppStrings.recommendedForYou,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            SizedBox(
              height: 224,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: AppDimensions.screenPadding,
                itemCount: listings.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppDimensions.spaceMd),
                itemBuilder: (_, int i) => PropertyCard(
                  listing: listings[i],
                  onTap: () => openProperty(listings[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DestinationCarousel extends StatelessWidget {
  const _DestinationCarousel({required this.destinations, required this.onTap});

  final List<Destination> destinations;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: AppDimensions.screenPadding,
      itemCount: destinations.length,
      separatorBuilder: (_, __) => const SizedBox(width: AppDimensions.spaceSm),
      itemBuilder: (_, int i) => DestinationCard(
        destination: destinations[i],
        onTap: () => onTap(destinations[i].name),
      ),
    );
  }
}

class _CategoryCarousel extends StatelessWidget {
  const _CategoryCarousel({required this.categories, required this.onTap});

  final List<String> categories;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: AppDimensions.screenPadding,
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(width: AppDimensions.spaceSm),
      itemBuilder: (_, int i) => CategoryCard(
        label: categories[i],
        onTap: () => onTap(categories[i]),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Icon(Icons.menu_rounded, size: AppDimensions.iconLg),
        const SizedBox(width: AppDimensions.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '${AppStrings.greetingPrefix}${AppStrings.greetingFallbackName} 👋',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.titleLarge,
              ),
              Text(
                AppStrings.greetingSubtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
        const _NotificationBell(),
      ],
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Icon(Icons.notifications_none_rounded, size: AppDimensions.iconLg),
        Positioned(
          top: 0,
          right: 0,
          child: CircleAvatar(radius: 4, backgroundColor: AppColors.accent),
        ),
      ],
    );
  }
}

class _CategoryToggle extends StatelessWidget {
  const _CategoryToggle({required this.value, required this.onChanged});

  final ListingCategory value;
  final ValueChanged<ListingCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.chipBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        children: <Widget>[
          Expanded(child: _segment(ListingCategory.stay, AppStrings.tabStays)),
          Expanded(
            child: _segment(ListingCategory.party, AppStrings.tabPartyVenues),
          ),
        ],
      ),
    );
  }

  Widget _segment(ListingCategory category, String label) {
    final bool selected = value == category;
    return GestureDetector(
      onTap: () => onChanged(category),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(colors: AppColors.brandGradient)
              : null,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        ),
        child: Text(
          label,
          style: AppTextStyles.titleMedium.copyWith(
            color: selected ? AppColors.textOnPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _HomeSearchBar extends StatelessWidget {
  const _HomeSearchBar({required this.hint, required this.onTap});

  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: AppDimensions.inputHeight,
        padding:
            const EdgeInsets.symmetric(horizontal: AppDimensions.spaceMd),
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: <Widget>[
            const Icon(Icons.search_rounded, color: AppColors.textSecondary),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Text(
                hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickFilters extends StatelessWidget {
  const _QuickFilters({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        _filter(Icons.near_me_outlined, AppStrings.quickNearMe),
        _filter(Icons.calendar_today_outlined, AppStrings.quickDates),
        _filter(Icons.group_outlined, AppStrings.quickGuests),
        _filter(Icons.tune_rounded, AppStrings.quickFilters),
      ],
    );
  }

  Widget _filter(IconData icon, String label) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: <Widget>[
          Container(
            height: AppDimensions.quickFilterSize,
            width: AppDimensions.quickFilterSize,
            decoration: BoxDecoration(
              color: AppColors.chipBackground,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(height: AppDimensions.spaceXs),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onViewAll});

  final String title;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.titleLarge,
          ),
        ),
        const SizedBox(width: AppDimensions.spaceSm),
        GestureDetector(
          onTap: onViewAll,
          behavior: HitTestBehavior.opaque,
          child: Text(AppStrings.viewAll, style: AppTextStyles.link),
        ),
      ],
    );
  }
}
