import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/brand_wordmark.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/hero_background.dart';
import '../../../core/widgets/secondary_button.dart';

/// Landing screen after the intro: brand + tagline over a hero image, with the
/// primary "Get Started" and secondary "Login / Sign Up" actions. Both route
/// into the phone auth flow (OTP handles new and returning users alike).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _goToAuth(BuildContext context) => context.push(AppRoutes.phone);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: HeroBackground(
          image: AppAssets.welcomeHero,
          child: SafeArea(
            child: Padding(
              padding: AppDimensions.screenPadding,
              child: Column(
                children: <Widget>[
                  const Spacer(flex: 3),
                  const BrandWordmark(),
                  const SizedBox(height: AppDimensions.spaceMd),
                  Text(
                    AppStrings.welcomeTagline,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge
                        .copyWith(color: AppColors.textOnDark),
                  ),
                  const Spacer(flex: 4),
                  GradientButton(
                    label: AppStrings.getStarted,
                    onPressed: () => _goToAuth(context),
                  ),
                  const SizedBox(height: AppDimensions.spaceMd),
                  SecondaryButton(
                    label: AppStrings.loginSignup,
                    onPressed: () => _goToAuth(context),
                  ),
                  const SizedBox(height: AppDimensions.spaceLg),
                  Text(
                    AppStrings.trustedFooter,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textOnDarkMuted),
                  ),
                  const SizedBox(height: AppDimensions.spaceMd),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
