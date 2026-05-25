import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Counts down from [seconds]; once it hits zero it shows a "Resend OTP"
/// action that restarts the countdown via [onResend].
class ResendTimer extends StatefulWidget {
  const ResendTimer({super.key, required this.seconds, required this.onResend});

  final int seconds;
  final Future<void> Function() onResend;

  @override
  State<ResendTimer> createState() => _ResendTimerState();
}

class _ResendTimerState extends State<ResendTimer> {
  Timer? _timer;
  int _remaining = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _timer?.cancel();
    setState(() => _remaining = widget.seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (_remaining <= 1) {
        t.cancel();
        setState(() => _remaining = 0);
      } else {
        setState(() => _remaining--);
      }
    });
  }

  Future<void> _resend() async {
    await widget.onResend();
    if (mounted) _start();
  }

  String get _formatted {
    final String m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final String s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_remaining > 0) {
      return Text(
        '${AppStrings.resendPrefix} $_formatted',
        style: AppTextStyles.bodyMedium,
      );
    }
    return TextButton(
      onPressed: _resend,
      child: Text(AppStrings.resend, style: AppTextStyles.link),
    );
  }
}
