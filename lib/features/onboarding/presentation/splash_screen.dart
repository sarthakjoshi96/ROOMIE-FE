import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/brand_wordmark.dart';
import '../../../core/widgets/hero_background.dart';
import '../data/onboarding_repository.dart';

/// Branded splash. After [AppDurations.splash] it routes to the intro carousel
/// (first run) or straight to the welcome screen (returning user).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future<void>.delayed(AppDurations.splash);
    if (!mounted) return;
    final bool seenIntro =
        ref.read(onboardingRepositoryProvider).hasSeenIntro();
    context.go(seenIntro ? AppRoutes.welcome : AppRoutes.intro);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: HeroBackground(
          image: AppAssets.splashHero,
          child: SafeArea(
            child: Padding(
              padding: AppDimensions.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const Spacer(flex: 3),
                  const BrandWordmark(
                    fontSize: AppDimensions.splashBrandFontSize,
                  ),
                  const SizedBox(height: AppDimensions.spaceMd),
                  Text(
                    AppStrings.splashTagline,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleMedium
                        .copyWith(color: AppColors.textOnDarkMuted),
                  ),
                  const Spacer(flex: 3),
                  Text(
                    AppStrings.splashSubtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.textOnDarkMuted),
                  ),
                  const SizedBox(height: AppDimensions.spaceLg),
                  const _SplashLoader(),
                  const SizedBox(height: AppDimensions.spaceSm),
                  Text(
                    AppStrings.loading,
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textOnDarkMuted),
                  ),
                  const SizedBox(height: AppDimensions.spaceXl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashLoader extends StatelessWidget {
  const _SplashLoader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        child: const LinearProgressIndicator(
          minHeight: 4,
          backgroundColor: AppColors.darkBorder,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
        ),
      ),
    );
  }
}
