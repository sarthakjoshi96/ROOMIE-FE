import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A row of single-digit boxes for entering an OTP.
///
/// Handles auto-advance on entry, backspace-to-previous (best effort on
/// hardware/web keyboards) and pasting a full code into the first box.
class OtpInputField extends StatefulWidget {
  const OtpInputField({
    super.key,
    required this.onChanged,
    this.onCompleted,
    this.length = AppDurations.otpLength,
  });

  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onCompleted;
  final int length;

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _nodes;

  @override
  void initState() {
    super.initState();
    _controllers =
        List<TextEditingController>.generate(widget.length, (_) => TextEditingController());
    _nodes = List<FocusNode>.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final TextEditingController c in _controllers) {
      c.dispose();
    }
    for (final FocusNode n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.length > 1) {
      _distribute(value);
      return;
    }
    if (value.isNotEmpty && index < widget.length - 1) {
      _nodes[index + 1].requestFocus();
    }
    _emit();
  }

  /// Spreads a pasted/multi-char string across the boxes.
  void _distribute(String value) {
    final String digits = value.replaceAll(RegExp(r'\D'), '');
    for (int i = 0; i < widget.length; i++) {
      _controllers[i].text = i < digits.length ? digits[i] : '';
    }
    final int focusAt = (digits.length).clamp(0, widget.length - 1);
    _nodes[focusAt].requestFocus();
    _emit();
  }

  void _emit() {
    final String code = _controllers.map((TextEditingController c) => c.text).join();
    widget.onChanged(code);
    if (code.length == widget.length) {
      FocusScope.of(context).unfocus();
      widget.onCompleted?.call(code);
    }
  }

  KeyEventResult _onKey(int index, KeyEvent event) {
    final bool isBackspace =
        event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace;
    if (isBackspace && _controllers[index].text.isEmpty && index > 0) {
      _controllers[index - 1].clear();
      _nodes[index - 1].requestFocus();
      _emit();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    // Cells flex to share the available width so the row never overflows on
    // narrow screens.
    return Row(
      children: List<Widget>.generate(widget.length, (int i) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SizedBox(
              height: AppDimensions.otpCellHeight,
              child: Focus(
                canRequestFocus: false,
                onKeyEvent: (_, KeyEvent event) => _onKey(i, event),
                child: TextField(
                  controller: _controllers[i],
                  focusNode: _nodes[i],
                  autofocus: i == 0,
                  textAlign: TextAlign.center,
                  textAlignVertical: TextAlignVertical.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  style: AppTextStyles.titleLarge,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (String v) => _onChanged(i, v),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
