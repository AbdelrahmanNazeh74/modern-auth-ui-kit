import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_spacing.dart';

/// A labeled text input field with optional icon, validation, and auto-focus
/// traversal.
///
/// Wraps [TextFormField] with a label above the input. Supports leading
/// [prefixIcon], trailing [suffixIcon], auto-focus advancement to a
/// [nextFocusNode], and built-in password visibility toggle when
/// [obscureText] is `true`.
///
/// {@tool dartpad}
/// ```dart
/// AppTextField(
///   controller: emailController,
///   label: 'Email',
///   hintText: 'you@example.com',
///   prefixIcon: LucideIcons.mail,
///   keyboardType: TextInputType.emailAddress,
///   textInputAction: TextInputAction.next,
///   nextFocusNode: passwordFocus,
///   autofillHints: const [AutofillHints.email],
///   validator: (value) {
///     if (value == null || value.isEmpty) return 'Required';
///     if (!value.contains('@')) return 'Invalid email';
///     return null;
///   },
/// )
/// ```
/// {@end-tool}
class AppTextField extends StatefulWidget {
  /// Creates an [AppTextField].
  ///
  /// The [controller], [label], and [hintText] parameters are required.
  /// [obscureText] defaults to `false`, [enabled] to `true`, [readOnly] to
  /// `false`, and [autofocus] to `false`.
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.nextFocusNode,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.autofillHints,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.showPasswordIcon,
    this.hidePasswordIcon,
  });

  /// The controller for the underlying [TextFormField].
  final TextEditingController controller;

  /// The label text displayed above the input field.
  ///
  /// Also used as the [Semantics] label for accessibility.
  final String label;

  /// The placeholder text shown inside the input when it is empty.
  final String hintText;

  /// An optional icon shown at the leading edge of the input.
  ///
  /// Common choices: [LucideIcons.mail], [LucideIcons.user],
  /// [LucideIcons.lock].
  final IconData? prefixIcon;

  /// An optional widget shown at the trailing edge of the input.
  ///
  /// Replaced by the visibility toggle when [obscureText] is `true`.
  final Widget? suffixIcon;

  /// The focus node for this field.
  ///
  /// Used for programmatic focus management.
  final FocusNode? focusNode;

  /// The focus node to receive focus when this field is submitted.
  ///
  /// Enables "next field" behavior — when the user taps "Next" on the
  /// keyboard, focus automatically moves to the node specified here.
  final FocusNode? nextFocusNode;

  /// The type of keyboard to display (e.g. email, phone, URL).
  final TextInputType? keyboardType;

  /// The action button on the keyboard (e.g. next, done, search).
  final TextInputAction? textInputAction;

  /// An optional validation function.
  ///
  /// Returns an error message string if the input is invalid, or `null`
  /// if valid.
  final String? Function(String?)? validator;

  /// Called whenever the value changes.
  final ValueChanged<String>? onChanged;

  /// Called when the field is submitted (e.g. "Done" or "Next" pressed).
  final ValueChanged<String>? onFieldSubmitted;

  /// Autofill hints for the platform's autofill system.
  ///
  /// See [AutofillHints] for common values.
  final Iterable<String>? autofillHints;

  /// Whether to obscure the text (password mode).
  ///
  /// When `true`, a visibility toggle icon button replaces the [suffixIcon].
  /// Defaults to `false`.
  final bool obscureText;

  /// Whether the field is enabled for interaction.
  ///
  /// Defaults to `true`.
  final bool enabled;

  /// Whether the field is read-only.
  ///
  /// Defaults to `false`.
  final bool readOnly;

  /// Whether the field should automatically acquire focus.
  ///
  /// Defaults to `false`.
  final bool autofocus;

  /// Icon shown when the text is obscured (password hidden state).
  ///
  /// Defaults to [LucideIcons.eye]. Only used when [obscureText] is `true`.
  final IconData? showPasswordIcon;

  /// Icon shown when the text is visible (password revealed state).
  ///
  /// Defaults to [LucideIcons.eyeOff]. Only used when [obscureText] is `true`.
  final IconData? hidePasswordIcon;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      container: true,
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: textTheme.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            autofocus: widget.autofocus,
            validator: widget.validator,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            autofillHints: widget.autofillHints,
            obscureText: _obscure,
            onChanged: widget.onChanged,
            onFieldSubmitted: (value) {
              widget.onFieldSubmitted?.call(value);
              if (widget.nextFocusNode != null) {
                FocusScope.of(context).requestFocus(widget.nextFocusNode);
              }
            },
            decoration: InputDecoration(
              hintText: widget.hintText,
              prefixIcon:
                  widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
              suffixIcon: widget.obscureText
                  ? IconButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(
                        _obscure
                            ? (widget.showPasswordIcon ?? LucideIcons.eye)
                            : (widget.hidePasswordIcon ?? LucideIcons.eyeOff),
                      ),
                    )
                  : widget.suffixIcon,
            ),
          ),
        ],
      ),
    );
  }
}
