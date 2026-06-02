import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_colors.dart';
import 'core/constants/app_strings.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

/// Root widget: wires the router and theme into a [MaterialApp.router] and
/// applies a responsive max-width so the phone-first layout stays centered and
/// readable on wide screens (foldables, tablets, web) instead of stretching.
class RoomieApp extends ConsumerWidget {
  const RoomieApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
      builder: (BuildContext context, Widget? child) =>
          _ResponsiveShell(child: child),
    );
  }
}

/// Caps content width and centers it on large screens, and guarantees a minimum
/// safe-area inset so content never hugs the screen edge on platforms without a
/// status bar (web/desktop/emulator). On real phones the OS insets are larger,
/// so this is a floor, not an override.
class _ResponsiveShell extends StatelessWidget {
  const _ResponsiveShell({required this.child});

  final Widget? child;

  /// Roughly a large-phone width — keeps line lengths and tap targets sane.
  static const double _maxContentWidth = 600;

  /// Minimum top/bottom clearance applied everywhere.
  static const double _minInset = 16;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final EdgeInsets safe = mq.padding;
    final MediaQueryData adjusted = mq.copyWith(
      padding: EdgeInsets.fromLTRB(
        safe.left,
        math.max(safe.top, _minInset),
        safe.right,
        math.max(safe.bottom, _minInset),
      ),
    );

    return ColoredBox(
      color: AppColors.surface,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: MediaQuery(
            data: adjusted,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
