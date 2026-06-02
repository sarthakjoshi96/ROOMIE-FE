import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/brand_wordmark.dart';
import '../application/profile_provider.dart';

/// Profile tab. The host CTA reads "Become a host" until a host profile exists
/// ([isHostProvider]), then becomes "Switch to host".
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.comingSoon)),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isHost = ref.watch(isHostProvider);
    const String name = AppStrings.profilePlaceholderName;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: <Widget>[
            Row(
              children: <Widget>[
                const SizedBox(width: 44),
                const Expanded(
                  child: Center(
                    child: BrandWordmark(
                      fontSize: 34,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                _IconCircle(
                  icon: Icons.notifications_none_rounded,
                  onTap: () => _comingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Text(AppStrings.profileHeading, style: AppTextStyles.headlineLarge),
            const SizedBox(height: AppDimensions.spaceLg),
            _ProfileCard(
              name: name,
              role: isHost ? AppStrings.hostRole : AppStrings.guestRole,
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            _ActionCard(
              icon: Icons.rate_review_outlined,
              title: AppStrings.myReviews,
              subtitle: AppStrings.myReviewsSubtitle,
              onTap: () => _comingSoon(context),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            _ActionCard(
              icon: Icons.add_business_outlined,
              title: isHost ? AppStrings.switchToHost : AppStrings.becomeHost,
              subtitle: AppStrings.hostSubtitle,
              onTap: () => context.push(AppRoutes.host),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            _MenuRow(
              icon: Icons.logout_rounded,
              label: AppStrings.logOut,
              onTap: () => context.go(AppRoutes.welcome),
            ),
            const Divider(height: 1, color: AppColors.cardBorder),
            _MenuRow(
              icon: Icons.help_outline_rounded,
              label: AppStrings.getHelp,
              showChevron: true,
              onTap: () => _comingSoon(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconCircle extends StatelessWidget {
  const _IconCircle({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: AppColors.chipBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.name, required this.role});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    final String initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: Column(
        children: <Widget>[
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary.withOpacity(0.12),
            child: Text(
              initial,
              style: AppTextStyles.headlineMedium
                  .copyWith(color: AppColors.primary),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          Text(name, style: AppTextStyles.titleLarge),
          Text(role, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        ),
        child: Row(
          children: <Widget>[
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: AppTextStyles.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.showChevron = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceMd),
        child: Row(
          children: <Widget>[
            Icon(icon, color: AppColors.textPrimary),
            const SizedBox(width: AppDimensions.spaceMd),
            Expanded(child: Text(label, style: AppTextStyles.titleMedium)),
            if (showChevron)
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
