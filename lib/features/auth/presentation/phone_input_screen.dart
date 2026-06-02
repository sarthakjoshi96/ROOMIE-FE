import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

/// Collects the user's mobile number and triggers OTP delivery.
class PhoneInputScreen extends ConsumerStatefulWidget {
  const PhoneInputScreen({super.key});

  @override
  ConsumerState<PhoneInputScreen> createState() => _PhoneInputScreenState();
}

class _PhoneInputScreenState extends ConsumerState<PhoneInputScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _whatsappOptIn = true;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_rebuild);
    // Rebuild on every keystroke so [_isValid] re-evaluates and the Continue
    // button enables the moment the 10th digit is typed.
    _controller.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    _focusNode.removeListener(_rebuild);
    _focusNode.dispose();
    _controller.removeListener(_rebuild);
    _controller.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _controller.text.length == AppDurations.phoneNumberLength;

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();
    await ref
        .read(authControllerProvider.notifier)
        .sendOtp('${AppStrings.countryCode}${_controller.text}');
    if (!mounted) return;
    context.push(
      AppRoutes.otp,
      extra: '${AppStrings.countryCode} ${_controller.text}',
    );
  }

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
              Text(AppStrings.phoneTitle, style: AppTextStyles.headlineLarge),
              const SizedBox(height: AppDimensions.spaceSm),
              Text(AppStrings.phoneSubtitle, style: AppTextStyles.bodyLarge),
              const SizedBox(height: AppDimensions.spaceXl),
              _PhoneField(controller: _controller, focusNode: _focusNode),
              const SizedBox(height: AppDimensions.spaceLg),
              _WhatsAppOptIn(
                value: _whatsappOptIn,
                onChanged: (bool v) => setState(() => _whatsappOptIn = v),
              ),
              const Spacer(),
              PrimaryButton(
                label: AppStrings.continueLabel,
                isLoading: isLoading,
                onPressed: _isValid && !isLoading ? _continue : null,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              const _TermsText(),
              const SizedBox(height: AppDimensions.spaceMd),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhoneField extends StatelessWidget {
  const _PhoneField({required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    final Color borderColor =
        focusNode.hasFocus ? AppColors.primary : AppColors.inputBorder;

    return Container(
      height: AppDimensions.inputHeight,
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(
          color: borderColor,
          width: focusNode.hasFocus ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: <Widget>[
          const SizedBox(width: AppDimensions.spaceMd),
          Text(AppStrings.countryCode, style: AppTextStyles.titleMedium),
          const SizedBox(width: AppDimensions.spaceSm),
          Container(width: 1, height: 24, color: AppColors.inputBorder),
          const SizedBox(width: AppDimensions.spaceSm),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: TextInputType.phone,
              style: AppTextStyles.titleMedium,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(
                  AppDurations.phoneNumberLength,
                ),
              ],
              decoration: const InputDecoration(
                hintText: AppStrings.phoneHint,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isCollapsed: true,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceMd),
        ],
      ),
    );
  }
}

class _WhatsAppOptIn extends StatelessWidget {
  const _WhatsAppOptIn({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
      child: Row(
        children: <Widget>[
          Checkbox(
            value: value,
            onChanged: (bool? v) => onChanged(v ?? false),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          Text(AppStrings.whatsappOptIn, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  const _TermsText();

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: AppStrings.termsPrefix,
        style: AppTextStyles.bodySmall,
        children: <InlineSpan>[
          TextSpan(text: AppStrings.termsLink, style: AppTextStyles.link),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
