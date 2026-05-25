import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';
import '../application/auth_controller.dart';
import 'widgets/otp_input_field.dart';
import 'widgets/resend_timer.dart';

/// Verifies the 6-digit code sent to [phoneNumber].
class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends ConsumerState<OtpVerificationScreen> {
  String _code = '';

  bool get _isComplete => _code.length == AppDurations.otpLength;

  Future<void> _verify() async {
    final bool ok =
        await ref.read(authControllerProvider.notifier).verifyOtp(_code);
    if (!mounted) return;
    if (ok) {
      context.go(AppRoutes.profile);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.invalidOtp)),
      );
    }
  }

  Future<void> _resend() =>
      ref.read(authControllerProvider.notifier).sendOtp(widget.phoneNumber);

  @override
  Widget build(BuildContext context) {
    final bool isLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: AppDimensions.spaceMd),
              Text(AppStrings.otpTitle, style: AppTextStyles.headlineLarge),
              const SizedBox(height: AppDimensions.spaceSm),
              Text.rich(
                TextSpan(
                  text: '${AppStrings.otpSubtitlePrefix}\n',
                  style: AppTextStyles.bodyLarge,
                  children: <InlineSpan>[
                    TextSpan(
                      text: widget.phoneNumber,
                      style: AppTextStyles.bodyLarge
                          .copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXl),
              OtpInputField(
                onChanged: (String v) => setState(() => _code = v),
                onCompleted: (_) => _verify(),
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              const Center(child: _AutoReadingChip()),
              const SizedBox(height: AppDimensions.spaceLg),
              Center(
                child: Column(
                  children: <Widget>[
                    ResendTimer(
                      seconds: AppDurations.otpResendSeconds,
                      onResend: _resend,
                    ),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text(
                        AppStrings.changeNumber,
                        style: AppTextStyles.link,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: AppStrings.verify,
                isLoading: isLoading,
                onPressed: _isComplete && !isLoading ? _verify : null,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
            ],
          ),
        ),
      ),
    );
  }
}

class _AutoReadingChip extends StatelessWidget {
  const _AutoReadingChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(
            Icons.timelapse_rounded,
            size: AppDimensions.iconSm,
            color: AppColors.success,
          ),
          const SizedBox(width: AppDimensions.spaceXs),
          Text(
            AppStrings.otpAutoReading,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}
