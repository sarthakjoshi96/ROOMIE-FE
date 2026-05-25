import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Simple placeholder used for tabs not yet designed (Inbox, Wishlist, Profile).
class PlaceholderTab extends StatelessWidget {
  const PlaceholderTab({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, size: 48, color: AppColors.textSecondary),
              const SizedBox(height: 12),
              Text(title, style: AppTextStyles.titleLarge),
              const SizedBox(height: 4),
              Text(AppStrings.comingSoon, style: AppTextStyles.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
