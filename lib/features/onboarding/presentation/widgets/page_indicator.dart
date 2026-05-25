import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_durations.dart';

/// Animated dots showing carousel progress; the active dot stretches into a
/// pill in the brand color.
class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
  });

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    const double dot = AppDimensions.pageIndicatorDotSize;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(count, (int i) {
        final bool active = i == activeIndex;
        return AnimatedContainer(
          duration: AppDurations.shortAnim,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          height: dot,
          width: active ? dot * 2.75 : dot,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.inputBorder,
            borderRadius: BorderRadius.circular(dot),
          ),
        );
      }),
    );
  }
}
