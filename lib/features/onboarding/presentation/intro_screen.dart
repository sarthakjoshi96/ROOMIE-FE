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
import '../../../core/widgets/hero_background.dart';
import '../data/onboarding_repository.dart';
import '../models/intro_page.dart';
import 'widgets/feature_row.dart';
import 'widgets/page_indicator.dart';

/// Swipeable 3-page intro. Skipping or finishing marks onboarding as seen and
/// routes to the welcome screen.
class IntroScreen extends ConsumerStatefulWidget {
  const IntroScreen({super.key});

  @override
  ConsumerState<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends ConsumerState<IntroScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  static const List<IconData> _trustedIcons = <IconData>[
    Icons.verified_outlined,
    Icons.photo_library_outlined,
    Icons.lock_outline,
    Icons.headset_mic_outlined,
  ];

  static final List<IntroFeature> _trustedFeatures = <IntroFeature>[
    for (int i = 0; i < AppStrings.introTrustedFeatures.length; i++)
      IntroFeature(_trustedIcons[i], AppStrings.introTrustedFeatures[i]),
  ];

  static final List<IntroPage> _pages = <IntroPage>[
    const IntroPage(
      image: AppAssets.introStays,
      title: AppStrings.introStaysTitle,
      subtitle: AppStrings.introStaysSubtitle,
    ),
    const IntroPage(
      image: AppAssets.introCelebrations,
      title: AppStrings.introCelebrationsTitle,
      subtitle: AppStrings.introCelebrationsSubtitle,
    ),
    IntroPage(
      image: AppAssets.introTrusted,
      title: AppStrings.introTrustedTitle,
      features: _trustedFeatures,
    ),
  ];

  bool get _isLast => _index == _pages.length - 1;

  void _onNext() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: AppDurations.pageTransition,
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _finish() async {
    await ref.read(onboardingRepositoryProvider).markIntroSeen();
    if (!mounted) return;
    context.go(AppRoutes.welcome);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: <Widget>[
            PageView.builder(
              controller: _controller,
              itemCount: _pages.length,
              onPageChanged: (int i) => setState(() => _index = i),
              itemBuilder: (_, int i) => _IntroPageContent(page: _pages[i]),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: _IntroBottomBar(
                count: _pages.length,
                activeIndex: _index,
                isLast: _isLast,
                onSkip: _finish,
                onNext: _onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPageContent extends StatelessWidget {
  const _IntroPageContent({required this.page});

  final IntroPage page;

  @override
  Widget build(BuildContext context) {
    return HeroBackground(
      image: page.image,
      child: SafeArea(
        child: Padding(
          // Bottom inset leaves room for the floating bottom bar.
          padding: const EdgeInsets.fromLTRB(24, 56, 24, 150),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                page.title,
                style: AppTextStyles.displayLarge
                    .copyWith(color: AppColors.textOnDark),
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              if (page.subtitle != null)
                Text(
                  page.subtitle!,
                  style: AppTextStyles.bodyLarge
                      .copyWith(color: AppColors.textOnDarkMuted),
                ),
              if (page.features.isNotEmpty) ...<Widget>[
                const SizedBox(height: AppDimensions.spaceXs),
                ...page.features.map(
                  (IntroFeature f) => FeatureRow(icon: f.icon, label: f.label),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroBottomBar extends StatelessWidget {
  const _IntroBottomBar({
    required this.count,
    required this.activeIndex,
    required this.isLast,
    required this.onSkip,
    required this.onNext,
  });

  final int count;
  final int activeIndex;
  final bool isLast;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXl),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: <Widget>[
              TextButton(
                onPressed: onSkip,
                child: Text(
                  AppStrings.skip,
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(width: AppDimensions.spaceSm),
              PageIndicator(count: count, activeIndex: activeIndex),
              const Spacer(),
              ElevatedButton(
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  ),
                ),
                child: Text(isLast ? AppStrings.getStarted : AppStrings.next),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
