import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design/app_dimensions.dart';
import '../../core/design/app_radius.dart';

/// A grid of single-digit text fields for OTP / verification code entry.
///
/// Manages focus advancement, paste detection (distributes pasted digits),
/// and backspace-to-previous navigation internally. Reports the complete
/// code via [onChanged] and [onCompleted].
///
/// {@tool dartpad}
/// ```dart
/// OtpField(
///   onCompleted: (code) => _onVerify(code),
/// )
/// ```
/// {@end-tool}
class OtpField extends StatefulWidget {
  /// Creates an [OtpField].
  ///
  /// [fieldCount] defaults to 4 and must be at least 1.
  /// When all fields are filled, [onCompleted] is called with the full code.
  /// If [onSubmit] is provided, it is called immediately after [onCompleted].
  const OtpField({
    super.key,
    this.fieldCount = 4,
    this.gap = 8,
    this.fieldSize,
    this.fieldHeight,
    this.onChanged,
    this.onCompleted,
    this.onSubmit,
    this.enabled = true,
  });

  /// The number of digit fields (default 4).
  final int fieldCount;

  /// Spacing between digit fields in pixels.
  ///
  /// Defaults to 8.
  final double gap;

  /// Width of each digit field.
  ///
  /// Defaults to [AppDimensions.otpFieldSize].
  final double? fieldSize;

  /// Height of each digit field.
  ///
  /// Defaults to [AppDimensions.otpFieldHeight].
  final double? fieldHeight;

  /// Called with the current partial or complete code on every change.
  final ValueChanged<String>? onChanged;

  /// Called with the complete code when all fields are filled.
  final ValueChanged<String>? onCompleted;

  /// Called immediately when all digits are entered (auto-submit).
  ///
  /// This is a convenience alias triggered at the same time as [onCompleted]
  /// but without receiving the code value — useful for auto-submitting forms.
  final VoidCallback? onSubmit;

  /// Whether the fields are enabled for interaction.
  ///
  /// Defaults to `true`.
  final bool enabled;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.fieldCount, (_) => TextEditingController());
    _focusNodes = List.generate(widget.fieldCount, (_) => FocusNode());

    for (var i = 0; i < widget.fieldCount; i++) {
      _controllers[i].addListener(() => _onDigitChanged(i));
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(int index) {
    final text = _controllers[index].text;
    final lastIndex = widget.fieldCount - 1;

    if (text.length > 1) {
      for (var i = 0; i < text.length && index + i < widget.fieldCount; i++) {
        _controllers[index + i].text = text[i];
      }
      _focusNodes[lastIndex].requestFocus();
      _reportChange();
      return;
    }

    if (text.isNotEmpty && index < lastIndex) {
      _focusNodes[index + 1].requestFocus();
    }

    _reportChange();
  }

  void _reportChange() {
    final code = _controllers.map((c) => c.text).join();
    widget.onChanged?.call(code);
    if (code.length == widget.fieldCount) {
      widget.onCompleted?.call(code);
      widget.onSubmit?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final fieldSize = widget.fieldSize ?? AppDimensions.otpFieldSize;
    final fieldHeight = widget.fieldHeight ?? AppDimensions.otpFieldHeight;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.fieldCount, (index) {
        return Padding(
          padding: EdgeInsets.only(
            left: index > 0 ? widget.gap : 0,
          ),
          child: Semantics(
            textField: true,
            label: 'Digit ${index + 1} of ${widget.fieldCount}',
            child: SizedBox(
              width: fieldSize,
              height: fieldHeight,
            child: TextFormField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: textTheme.headlineMedium?.copyWith(
                color: colors.onSurface,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              enabled: widget.enabled,
              onChanged: (value) {
                if (value.isEmpty && index > 0) {
                  _focusNodes[index - 1].requestFocus();
                }
              },
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  borderSide: BorderSide(
                    color: colors.primary,
                    width: AppDimensions.borderWidth + 1,
                  ),
                ),
              ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
