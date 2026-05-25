import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';

enum Gender { male, female, other }

/// Collects basic profile details after OTP verification. DOB and gender are
/// optional; only a non-empty name is required to continue.
class CreateProfileScreen extends StatefulWidget {
  const CreateProfileScreen({super.key});

  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  static const List<String> _months = <String>[
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  final TextEditingController _nameController = TextEditingController();
  DateTime? _dob;
  Gender? _gender;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _canContinue => _nameController.text.trim().isNotEmpty;

  String _formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

  Future<void> _pickDob() async {
    FocusScope.of(context).unfocus();
    final DateTime now = DateTime.now();
    final DateTime initial = _dob ?? DateTime(now.year - 18, now.month, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) setState(() => _dob = picked);
  }

  void _onPhotoTap() {
    // TODO(profile): integrate image_picker + upload once backend is ready.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.photoComingSoon)),
    );
  }

  void _continue() {
    // TODO(backend): persist {name, dob, gender} to the user profile via API.
    context.push(AppRoutes.safety);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(height: AppDimensions.spaceMd),
                      Text(AppStrings.profileTitle,
                          style: AppTextStyles.headlineLarge),
                      const SizedBox(height: AppDimensions.spaceSm),
                      Text(AppStrings.profileSubtitle,
                          style: AppTextStyles.bodyLarge),
                      const SizedBox(height: AppDimensions.spaceXl),
                      Center(child: _AvatarPicker(onTap: _onPhotoTap)),
                      const SizedBox(height: AppDimensions.spaceXl),
                      _FieldLabel(AppStrings.fullNameLabel),
                      TextField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          hintText: AppStrings.fullNameHint,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spaceLg),
                      _FieldLabel(AppStrings.dobLabel),
                      _DobField(
                        value: _dob == null ? null : _formatDate(_dob!),
                        onTap: _pickDob,
                      ),
                      const SizedBox(height: AppDimensions.spaceLg),
                      _FieldLabel(AppStrings.genderLabel),
                      _GenderSelector(
                        value: _gender,
                        onChanged: (Gender g) => setState(() => _gender = g),
                      ),
                      const SizedBox(height: AppDimensions.spaceLg),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                label: AppStrings.continueLabel,
                onPressed: _canContinue ? _continue : null,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spaceXs),
      child: Text(
        text,
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
      ),
    );
  }
}

class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        const CircleAvatar(
          radius: 44,
          backgroundColor: AppColors.surface,
          child: Icon(Icons.person, size: 48, color: AppColors.textSecondary),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.background, width: 2),
              ),
              child: const Icon(
                Icons.photo_camera,
                size: 16,
                color: AppColors.textOnPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DobField extends StatelessWidget {
  const _DobField({required this.value, required this.onTap});

  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      child: Container(
        height: AppDimensions.inputHeight,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceMd),
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                value ?? AppStrings.dobHint,
                style: value == null
                    ? AppTextStyles.bodyLarge
                    : AppTextStyles.titleMedium,
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _GenderSelector extends StatelessWidget {
  const _GenderSelector({required this.value, required this.onChanged});

  final Gender? value;
  final ValueChanged<Gender> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _option(Gender.male, AppStrings.genderMale),
        const SizedBox(width: AppDimensions.spaceSm),
        _option(Gender.female, AppStrings.genderFemale),
        const SizedBox(width: AppDimensions.spaceSm),
        _option(Gender.other, AppStrings.genderOther),
      ],
    );
  }

  Widget _option(Gender gender, String label) {
    final bool selected = value == gender;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(gender),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary.withOpacity(0.08)
                : AppColors.inputFill,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.inputBorder,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: AppDimensions.iconSm,
                color: selected ? AppColors.primary : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
