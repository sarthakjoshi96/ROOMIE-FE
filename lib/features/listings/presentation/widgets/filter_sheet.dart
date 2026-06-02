import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/listing.dart';

// ── Filter option catalogs (icon + label), co-located with the filter UI. ─────
const List<Amenity> _stayPopular = <Amenity>[
  Amenity(Icons.ac_unit, 'Air conditioning'),
  Amenity(Icons.hot_tub, 'Hot tub'),
  Amenity(Icons.tv_outlined, 'TV'),
  Amenity(Icons.wifi_rounded, 'Wifi'),
  Amenity(Icons.kitchen_outlined, 'Kitchen'),
  Amenity(Icons.iron, 'Iron'),
];

const List<Amenity> _stayMore = <Amenity>[
  Amenity(Icons.pool_outlined, 'Pool'),
  Amenity(Icons.local_parking_outlined, 'Free parking'),
  Amenity(Icons.ev_station, 'EV charger'),
  Amenity(Icons.crib, 'Cot'),
  Amenity(Icons.king_bed_outlined, 'King bed'),
  Amenity(Icons.fitness_center, 'Gym'),
  Amenity(Icons.outdoor_grill, 'BBQ grill'),
  Amenity(Icons.free_breakfast_outlined, 'Breakfast'),
  Amenity(Icons.fireplace_outlined, 'Indoor fireplace'),
  Amenity(Icons.smoking_rooms_outlined, 'Smoking allowed'),
];

const List<Amenity> _propertyTypes = <Amenity>[
  Amenity(Icons.house_outlined, 'House'),
  Amenity(Icons.apartment, 'Flat'),
  Amenity(Icons.night_shelter, 'Guest house'),
  Amenity(Icons.hotel_outlined, 'Hotel'),
];

const List<Amenity> _partyFilters = <Amenity>[
  Amenity(Icons.restaurant_outlined, 'Catering'),
  Amenity(Icons.music_note_outlined, 'DJ'),
  Amenity(Icons.celebration_outlined, 'Decoration'),
  Amenity(Icons.local_fire_department_outlined, 'Fireworks'),
  Amenity(Icons.local_bar_outlined, 'Alcohol'),
  Amenity(Icons.pool_outlined, 'Swimming Pool'),
  Amenity(Icons.local_parking_outlined, 'Valet Parking'),
  Amenity(Icons.photo_camera_outlined, 'Photographer'),
];

// Mock price-distribution heights (0–1) drawn behind the range slider.
const List<double> _histogram = <double>[
  0.12, 0.16, 0.14, 0.22, 0.3, 0.28, 0.36, 0.48, 0.55, 0.66, 0.78, 0.88,
  0.96, 1.0, 0.92, 0.86, 0.78, 0.7, 0.62, 0.56, 0.5, 0.45, 0.4, 0.35,
  0.3, 0.27, 0.23, 0.2, 0.17, 0.14, 0.12, 0.1,
];

/// Opens the category-aware filter sheet.
Future<void> showListingFilters(
  BuildContext context, {
  required ListingCategory category,
  required int placeCount,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusXl)),
    ),
    builder: (_) =>
        FilterSheet(category: category, placeCount: placeCount),
  );
}

/// Filter bottom sheet. Shows a price range for all categories, plus rooms/beds
/// + amenities + property type for stays, or primary-filter chips for venues.
class FilterSheet extends StatefulWidget {
  const FilterSheet({
    super.key,
    required this.category,
    required this.placeCount,
  });

  final ListingCategory category;
  final int placeCount;

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  bool get _isParty => widget.category == ListingCategory.party;

  late double _min;
  late double _max;
  late RangeValues _price;

  int _bedrooms = 0;
  int _beds = 0;
  int _bathrooms = 0;
  final Set<String> _amenities = <String>{};
  final Set<String> _propertyTypeSel = <String>{};
  final Set<String> _primary = <String>{};
  bool _showMore = false;

  @override
  void initState() {
    super.initState();
    _resetValues();
  }

  void _resetValues() {
    _min = 0;
    if (_isParty) {
      _max = 50000;
      _price = const RangeValues(4800, 46000);
    } else {
      _max = 30000;
      _price = const RangeValues(1500, 18000);
    }
  }

  void _clearAll() {
    setState(() {
      _resetValues();
      _bedrooms = 0;
      _beds = 0;
      _bathrooms = 0;
      _amenities.clear();
      _propertyTypeSel.clear();
      _primary.clear();
    });
  }

  void _toggle(Set<String> set, String key) =>
      setState(() => set.contains(key) ? set.remove(key) : set.add(key));

  String get _maxLabel => _price.end >= _max
      ? '${formatPrice(_max.round())}+'
      : formatPrice(_price.end.round());

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _header(),
          const Divider(height: 1, color: AppColors.cardBorder),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _priceSection(),
                  if (_isParty)
                    _section(AppStrings.primaryFilter,
                        _chips(_partyFilters, _primary))
                  else ...<Widget>[
                    _roomsAndBeds(),
                    _section(AppStrings.popular, _amenitiesContent()),
                    _propertyTypeSection(),
                  ],
                ],
              ),
            ),
          ),
          const Divider(height: 1, color: AppColors.cardBorder),
          _footer(),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
      child: Row(
        children: <Widget>[
          const SizedBox(width: 40),
          Expanded(
            child: Text(
              AppStrings.filtersTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMedium,
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }

  Widget _priceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(AppStrings.priceRange, style: AppTextStyles.titleLarge),
        const SizedBox(height: 2),
        Text(AppStrings.priceRangeSubtitle, style: AppTextStyles.bodySmall),
        const SizedBox(height: AppDimensions.spaceMd),
        const _PriceHistogram(),
        RangeSlider(
          values: _price,
          min: _min,
          max: _max,
          divisions: ((_max - _min) / 1000).round(),
          activeColor: AppColors.accent,
          inactiveColor: AppColors.accent.withOpacity(0.15),
          onChanged: (RangeValues v) => setState(() => _price = v),
        ),
        const SizedBox(height: AppDimensions.spaceXs),
        Row(
          children: <Widget>[
            Expanded(
              child: _PricePill(
                label: AppStrings.minimum,
                value: formatPrice(_price.start.round()),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Expanded(
              child: _PricePill(label: AppStrings.maximum, value: _maxLabel),
            ),
          ],
        ),
      ],
    );
  }

  Widget _roomsAndBeds() {
    return _section(
      AppStrings.roomsAndBeds,
      Column(
        children: <Widget>[
          _StepperRow(
            label: AppStrings.bedrooms,
            value: _bedrooms,
            onMinus: _bedrooms > 0
                ? () => setState(() => _bedrooms--)
                : null,
            onPlus: () => setState(() => _bedrooms++),
          ),
          _StepperRow(
            label: AppStrings.beds,
            value: _beds,
            onMinus: _beds > 0 ? () => setState(() => _beds--) : null,
            onPlus: () => setState(() => _beds++),
          ),
          _StepperRow(
            label: AppStrings.bathrooms,
            value: _bathrooms,
            onMinus: _bathrooms > 0
                ? () => setState(() => _bathrooms--)
                : null,
            onPlus: () => setState(() => _bathrooms++),
          ),
        ],
      ),
    );
  }

  Widget _amenitiesContent() {
    final List<Amenity> shown = <Amenity>[
      ..._stayPopular,
      if (_showMore) ..._stayMore,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _chips(shown, _amenities),
        const SizedBox(height: AppDimensions.spaceSm),
        GestureDetector(
          onTap: () => setState(() => _showMore = !_showMore),
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(AppStrings.moreLabel,
                  style: AppTextStyles.link),
              Icon(
                _showMore
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary,
                size: AppDimensions.iconMd,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _propertyTypeSection() =>
      _section(AppStrings.propertyType, _chips(_propertyTypes, _propertyTypeSel));

  Widget _section(String title, Widget content) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimensions.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: AppTextStyles.titleLarge),
          const SizedBox(height: AppDimensions.spaceMd),
          content,
        ],
      ),
    );
  }

  Widget _chips(List<Amenity> options, Set<String> selected) {
    return Wrap(
      spacing: AppDimensions.spaceSm,
      runSpacing: AppDimensions.spaceSm,
      children: <Widget>[
        for (final Amenity option in options)
          _OptionChip(
            amenity: option,
            selected: selected.contains(option.label),
            onTap: () => _toggle(selected, option.label),
          ),
      ],
    );
  }

  Widget _footer() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
        child: Row(
          children: <Widget>[
            TextButton(
              onPressed: _clearAll,
              child: Text(
                AppStrings.clearAll,
                style: AppTextStyles.titleMedium
                    .copyWith(decoration: TextDecoration.underline),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                minimumSize: const Size(0, 52),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                ),
              ),
              child: Text(
                '${AppStrings.showLabel} ${groupThousands(widget.placeCount)} ${AppStrings.placesLabel}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceHistogram extends StatelessWidget {
  const _PriceHistogram();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          for (final double h in _histogram)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                child: FractionallySizedBox(
                  heightFactor: h,
                  alignment: Alignment.bottomCenter,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(label, style: AppTextStyles.bodySmall),
        const SizedBox(height: AppDimensions.spaceXs),
        Container(
          width: double.infinity,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
            border: Border.all(color: AppColors.inputBorder),
          ),
          child: Text(value, style: AppTextStyles.titleMedium),
        ),
      ],
    );
  }
}

class _StepperRow extends StatelessWidget {
  const _StepperRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceXs),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(label, style: AppTextStyles.bodyLarge)),
          IconButton.outlined(
            onPressed: onMinus,
            icon: const Icon(Icons.remove_rounded),
          ),
          SizedBox(
            width: 56,
            child: Text(
              value == 0 ? AppStrings.anyLabel : '$value',
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMedium,
            ),
          ),
          IconButton.outlined(
            onPressed: onPlus,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}

class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.amenity,
    required this.selected,
    required this.onTap,
  });

  final Amenity amenity;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color accent =
        selected ? AppColors.primary : AppColors.textSecondary;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withOpacity(0.08)
              : AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.inputBorder,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(amenity.icon, size: 18, color: accent),
            const SizedBox(width: AppDimensions.spaceXs),
            Text(
              amenity.label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: selected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
