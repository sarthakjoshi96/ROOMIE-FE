import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';

/// Full-bleed background. The brand gradient is always the base layer; a hero
/// photo from [image] is overlaid only when [AppAssets.useHeroImages] is on, so
/// screens render correctly (and quietly) before real images are added.
class HeroBackground extends StatelessWidget {
  const HeroBackground({
    super.key,
    required this.image,
    this.child,
    this.showScrim = true,
  });

  final String image;
  final Widget? child;
  final bool showScrim;

  @override
  Widget build(BuildContext context) {
    // Read into a local so the conditional isn't a compile-time constant
    // (keeps the analyzer from flagging dead code while the flag is false).
    final bool showImage = AppAssets.useHeroImages;

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        const _GradientFallback(),
        if (showImage)
          Image.asset(
            image,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        if (showScrim)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  AppColors.heroScrimTop,
                  AppColors.heroScrimBottom,
                ],
              ),
            ),
          ),
        if (child != null) child!,
      ],
    );
  }
}

class _GradientFallback extends StatelessWidget {
  const _GradientFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            AppColors.primary,
            AppColors.darkBackground,
            AppColors.accent,
          ],
          stops: <double>[0.0, 0.55, 1.0],
        ),
      ),
    );
  }
}
