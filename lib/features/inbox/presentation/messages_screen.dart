import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';

/// Messages tab. In-app chat threads land here once messaging is wired to the
/// backend; for now it shows the filter row and an empty state.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  static const List<String> _filters = <String>[
    AppStrings.filterAll,
    AppStrings.filterFavourites,
    AppStrings.filterMute,
  ];

  int _selected = 0;

  void _comingSoon() => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.comingSoon)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: AppDimensions.spaceMd),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      AppStrings.messagesTitle,
                      style: AppTextStyles.headlineMedium,
                    ),
                  ),
                  GestureDetector(
                    onTap: _comingSoon,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: AppColors.chipBackground,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.search_rounded, size: 20),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              Wrap(
                spacing: AppDimensions.spaceSm,
                runSpacing: AppDimensions.spaceSm,
                children: <Widget>[
                  for (int i = 0; i < _filters.length; i++)
                    _FilterChip(
                      label: _filters[i],
                      selected: _selected == i,
                      onTap: () => setState(() => _selected = i),
                    ),
                ],
              ),
              const Expanded(child: _EmptyMessages()),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.textPrimary : AppColors.chipBackground,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: selected ? AppColors.textOnDark : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _EmptyMessages extends StatelessWidget {
  const _EmptyMessages();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(
            Icons.forum_outlined,
            size: 48,
            color: AppColors.textPrimary,
          ),
          const SizedBox(height: AppDimensions.spaceMd),
          Text(
            AppStrings.messagesEmptyTitle,
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: AppDimensions.spaceXs),
          Text(
            AppStrings.messagesEmptySubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
