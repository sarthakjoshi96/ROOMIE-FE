import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/main_tab_provider.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/primary_button.dart';
import '../../listings/application/listing_category_provider.dart';
import '../../listings/models/listing.dart';

/// Search tab — adapts between Stays (location/dates/guests) and Party Venues
/// (location/event date/event type/guest range), driven by the shared category.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _locationController = TextEditingController();

  // Stays
  DateTimeRange? _dates;
  int _guests = 2;

  // Party venues
  DateTime? _eventDate;
  String? _eventType;
  String? _guestRange;

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickDates() async {
    final DateTime now = DateTime.now();
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
      initialDateRange: _dates,
    );
    if (picked != null) setState(() => _dates = picked);
  }

  Future<void> _pickEventDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      initialDate: _eventDate ?? now,
    );
    if (picked != null) setState(() => _eventDate = picked);
  }

  Future<void> _pickGuests() async {
    final int? picked = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (_) => _GuestPickerSheet(initial: _guests),
    );
    if (picked != null) setState(() => _guests = picked);
  }

  Future<String?> _pickOption(String title, List<String> options) {
    return showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (_) => _OptionSheet(title: title, options: options),
    );
  }

  void _search(bool isParty) {
    final String location = _locationController.text.trim();
    final List<String> parts = <String>[
      if (location.isNotEmpty) location,
      if (isParty) ...<String>[
        if (_eventDate != null) formatDate(_eventDate!),
        if (_eventType != null) _eventType!,
        if (_guestRange != null) _guestRange!,
      ] else ...<String>[
        if (_dates != null) formatDateRange(_dates!.start, _dates!.end),
        '$_guests ${AppStrings.guestsLabel}',
      ],
    ];
    context.push(AppRoutes.results, extra: parts.join(' • '));
  }

  @override
  Widget build(BuildContext context) {
    final bool isParty =
        ref.watch(listingCategoryProvider) == ListingCategory.party;
    final List<String> popularTerms = isParty
        ? AppStrings.popularVenueSearchTerms
        : AppStrings.popularSearchTerms;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: ListView(
            children: <Widget>[
              const SizedBox(height: AppDimensions.spaceXs),
              Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () =>
                        ref.read(mainTabIndexProvider.notifier).state = 0,
                    behavior: HitTestBehavior.opaque,
                    child: const Icon(Icons.arrow_back_rounded),
                  ),
                  const SizedBox(width: AppDimensions.spaceMd),
                  Text(
                    isParty ? AppStrings.searchTitleVenues : AppStrings.searchTitle,
                    style: AppTextStyles.titleLarge,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceXl),
              _FieldShell(
                label: AppStrings.locationLabel,
                trailing: const Icon(Icons.location_on_outlined,
                    color: AppColors.textSecondary),
                child: TextField(
                  controller: _locationController,
                  style: AppTextStyles.titleMedium,
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    filled: false,
                    hintText: AppStrings.locationHint,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              if (isParty) ...<Widget>[
                _TappableField(
                  label: AppStrings.eventDateLabel,
                  value: _eventDate == null ? null : formatDate(_eventDate!),
                  placeholder: AppStrings.eventDateHint,
                  icon: Icons.calendar_today_outlined,
                  onTap: _pickEventDate,
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                _TappableField(
                  label: AppStrings.eventTypeLabel,
                  value: _eventType,
                  placeholder: AppStrings.eventTypeHint,
                  icon: Icons.keyboard_arrow_down_rounded,
                  onTap: () async {
                    final String? r = await _pickOption(
                        AppStrings.eventTypeLabel, AppStrings.eventTypes);
                    if (r != null) setState(() => _eventType = r);
                  },
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                _TappableField(
                  label: AppStrings.guestsExpectedLabel,
                  value: _guestRange,
                  placeholder: AppStrings.guestsExpectedHint,
                  icon: Icons.keyboard_arrow_down_rounded,
                  onTap: () async {
                    final String? r = await _pickOption(
                        AppStrings.guestsExpectedLabel, AppStrings.guestRanges);
                    if (r != null) setState(() => _guestRange = r);
                  },
                ),
              ] else ...<Widget>[
                _TappableField(
                  label: AppStrings.checkInOutLabel,
                  value: _dates == null
                      ? null
                      : formatDateRange(_dates!.start, _dates!.end),
                  placeholder: AppStrings.checkInOutLabel,
                  icon: Icons.calendar_today_outlined,
                  onTap: _pickDates,
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                _TappableField(
                  label: AppStrings.guestsLabel,
                  value: '$_guests ${AppStrings.guestsLabel}',
                  placeholder: AppStrings.guestsLabel,
                  icon: Icons.keyboard_arrow_down_rounded,
                  onTap: _pickGuests,
                ),
              ],
              const SizedBox(height: AppDimensions.spaceXl),
              PrimaryButton(
                label: isParty ? AppStrings.searchVenues : AppStrings.searchStays,
                onPressed: () => _search(isParty),
              ),
              const SizedBox(height: AppDimensions.spaceXl),
              Text(AppStrings.popularSearches,
                  style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.spaceMd),
              Wrap(
                spacing: AppDimensions.spaceSm,
                runSpacing: AppDimensions.spaceSm,
                children: <Widget>[
                  for (final String term in popularTerms)
                    _PopularChip(
                      label: term,
                      onTap: () {
                        _locationController.text = term;
                        context.push(AppRoutes.results, extra: term);
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Labelled bordered container with a custom [child] (used for the location
/// text field).
class _FieldShell extends StatelessWidget {
  const _FieldShell({required this.label, required this.child, this.trailing});

  final String label;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceMd, vertical: AppDimensions.spaceSm),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: AppTextStyles.bodySmall),
                const SizedBox(height: 2),
                child,
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Labelled tap-to-edit field showing a value or placeholder + trailing icon.
class _TappableField extends StatelessWidget {
  const _TappableField({
    required this.label,
    required this.value,
    required this.placeholder,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String? value;
  final String placeholder;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _FieldShell(
      label: label,
      trailing: Icon(icon, color: AppColors.textSecondary),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Text(
          value ?? placeholder,
          style: value == null
              ? AppTextStyles.bodyLarge
              : AppTextStyles.titleMedium,
        ),
      ),
    );
  }
}

class _PopularChip extends StatelessWidget {
  const _PopularChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceMd, vertical: AppDimensions.spaceXs),
        decoration: BoxDecoration(
          color: AppColors.chipBackground,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        ),
        child: Text(label, style: AppTextStyles.bodyMedium),
      ),
    );
  }
}

class _GuestPickerSheet extends StatefulWidget {
  const _GuestPickerSheet({required this.initial});

  final int initial;

  @override
  State<_GuestPickerSheet> createState() => _GuestPickerSheetState();
}

class _GuestPickerSheetState extends State<_GuestPickerSheet> {
  late int _count = widget.initial;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(AppStrings.guestsLabel, style: AppTextStyles.titleLarge),
          const SizedBox(height: AppDimensions.spaceLg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('$_count ${AppStrings.guestsLabel}',
                  style: AppTextStyles.titleMedium),
              Row(
                children: <Widget>[
                  IconButton.outlined(
                    onPressed:
                        _count > 1 ? () => setState(() => _count--) : null,
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  const SizedBox(width: AppDimensions.spaceSm),
                  IconButton.outlined(
                    onPressed: () => setState(() => _count++),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceXl),
          PrimaryButton(
            label: AppStrings.continueLabel,
            onPressed: () => Navigator.of(context).pop(_count),
          ),
        ],
      ),
    );
  }
}

/// Bottom sheet that lets the user pick one value from [options].
class _OptionSheet extends StatelessWidget {
  const _OptionSheet({required this.title, required this.options});

  final String title;
  final List<String> options;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: AppTextStyles.titleLarge),
          const SizedBox(height: AppDimensions.spaceSm),
          for (final String option in options)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(option, style: AppTextStyles.bodyLarge),
              onTap: () => Navigator.of(context).pop(option),
            ),
        ],
      ),
    );
  }
}
