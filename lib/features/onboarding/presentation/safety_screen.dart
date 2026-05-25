import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';

/// Final reassurance step before entering the app. "Explore App" lands the
/// user on the home screen.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: Column(
            children: <Widget>[
              const Spacer(flex: 2),
              const _ShieldBadge(),
              const SizedBox(height: AppDimensions.spaceXl),
              Text(
                AppStrings.safetyTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineLarge,
              ),
              const SizedBox(height: AppDimensions.spaceXl),
              ...AppStrings.safetyPoints.map(
                (String point) => _SafetyPoint(point),
              ),
              const Spacer(flex: 3),
              PrimaryButton(
                label: AppStrings.exploreApp,
                onPressed: () => context.go(AppRoutes.home),
              ),
              const SizedBox(height: AppDimensions.spaceMd),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShieldBadge extends StatelessWidget {
  const _ShieldBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      width: 112,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.brandGradient,
        ),
      ),
      child: const Icon(
        Icons.shield_rounded,
        size: 56,
        color: AppColors.textOnPrimary,
      ),
    );
  }
}

class _SafetyPoint extends StatelessWidget {
  const _SafetyPoint(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceXs),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.check_circle_rounded,
            size: AppDimensions.iconMd,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          Expanded(
            child: Text(label, style: AppTextStyles.bodyLarge),
          ),
        ],
      ),
    );
  }
}
