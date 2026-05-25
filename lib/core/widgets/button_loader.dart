import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Small spinner shown inside buttons during async work.
class ButtonLoader extends StatelessWidget {
  const ButtonLoader({super.key, this.color = AppColors.textOnPrimary});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      width: 22,
      child: CircularProgressIndicator(
        strokeWidth: 2.4,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}
