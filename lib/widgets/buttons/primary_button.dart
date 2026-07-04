import 'package:flutter/material.dart';

import 'loading_button.dart';

/// Full-width primary action button with optional loading spinner.
///
/// Delegates to [LoadingButton] with [ButtonVariant.filled]. When [isLoading]
/// is `true` the button is disabled and shows a [CircularProgressIndicator]
/// in place of the icon.
///
/// {@tool dartpad}
/// ```dart
/// PrimaryButton(
///   text: 'Sign In',
///   isLoading: _isLoading,
///   onPressed: _onSubmit,
/// )
/// ```
/// {@end-tool}
///
/// See also:
///   * [LoadingButton] — the underlying implementation with support for
///     [ButtonVariant.outlined] and [ButtonVariant.text].
class PrimaryButton extends StatelessWidget {
  /// Creates a [PrimaryButton].
  ///
  /// The [text] parameter is required. When [isLoading] is `true`,
  /// [onPressed] is automatically set to `null` (disabled).
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  /// The button label.
  final String text;

  /// Called when the button is tapped.
  ///
  /// Automatically disabled (set to `null`) while [isLoading] is `true` to
  /// prevent duplicate submissions.
  final VoidCallback? onPressed;

  /// Whether to show a loading spinner in place of the [icon].
  ///
  /// Defaults to `false`.
  final bool isLoading;

  /// Optional icon shown before the [text] when not loading.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return LoadingButton(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      variant: ButtonVariant.filled,
    );
  }
}
