import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../feedback/password_strength.dart';
import 'app_text_field.dart';

/// A specialized password input with a lock icon and visibility toggle.
///
/// Wraps [AppTextField] with a [LucideIcons.lock] prefix icon and
/// [obscureText] forced to `true`. Supports auto-focus advancement to
/// a [nextFocusNode], validation, autofill, and keyboard action handling.
///
/// Set [showStrengthIndicator] to `true` to display a real-time animated
/// password strength meter below the field.
///
/// {@tool dartpad}
/// ```dart
/// AppPasswordField(
///   controller: passwordController,
///   label: 'Password',
///   hintText: 'Enter your password',
///   showStrengthIndicator: true,
///   textInputAction: TextInputAction.done,
///   onFieldSubmitted: (_) => _onLogin(),
///   autofillHints: const [AutofillHints.password],
///   validator: (value) {
///     if (value == null || value.isEmpty) return 'Required';
///     if (value.length < 6) return 'Too short';
///     return null;
///   },
/// )
/// ```
/// {@end-tool}
///
/// See also:
///   * [AppTextField] — the underlying generic text field.
///   * [PasswordStrengthIndicator] — the strength meter used internally.
class AppPasswordField extends StatelessWidget {
  /// Creates an [AppPasswordField].
  ///
  /// The [controller], [label], and [hintText] parameters are required.
  /// [enabled] defaults to `true` and [autofocus] to `false`.
  const AppPasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.focusNode,
    this.nextFocusNode,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.autofillHints,
    this.enabled = true,
    this.autofocus = false,
    this.showStrengthIndicator = false,
  });

  /// The controller for the underlying [TextFormField].
  final TextEditingController controller;

  /// The label text displayed above the input field.
  final String label;

  /// The placeholder text shown inside the input when it is empty.
  final String hintText;

  /// The focus node for this field.
  final FocusNode? focusNode;

  /// The focus node to receive focus when this field is submitted.
  ///
  /// Enables "next field" behavior.
  final FocusNode? nextFocusNode;

  /// The action button on the keyboard (e.g. next, done).
  ///
  /// Defaults to [TextInputAction.done] when `null`.
  final TextInputAction? textInputAction;

  /// An optional validation function.
  ///
  /// Returns an error message string if invalid, or `null` if valid.
  final String? Function(String?)? validator;

  /// Called whenever the value changes.
  final ValueChanged<String>? onChanged;

  /// Called when the field is submitted.
  final ValueChanged<String>? onFieldSubmitted;

  /// Autofill hints for the platform's autofill system.
  ///
  /// Typically [AutofillHints.password] or [AutofillHints.newPassword].
  final Iterable<String>? autofillHints;

  /// Whether the field is enabled for interaction.
  ///
  /// Defaults to `true`.
  final bool enabled;

  /// Whether the field should automatically acquire focus.
  ///
  /// Defaults to `false`.
  final bool autofocus;

  /// Whether to show a real-time animated password strength indicator below
  /// the field.
  ///
  /// Defaults to `false`.
  final bool showStrengthIndicator;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: controller,
          label: label,
          hintText: hintText,
          prefixIcon: LucideIcons.lock,
          obscureText: true,
          focusNode: focusNode,
          nextFocusNode: nextFocusNode,
          textInputAction: textInputAction ?? TextInputAction.done,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          autofillHints: autofillHints,
          enabled: enabled,
          autofocus: autofocus,
        ),
        if (showStrengthIndicator) ...[
          const SizedBox(height: 8),
          PasswordStrengthIndicator(controller: controller),
        ],
      ],
    );
  }
}
