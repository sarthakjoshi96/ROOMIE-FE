import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import 'button_loader.dart';

/// Full-width solid indigo button (intro "Next", auth "Continue" / "Verify").
/// Inherits its colors from the theme's [ElevatedButtonThemeData].
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading ? const ButtonLoader() : Text(label),
      ),
    );
  }
}
