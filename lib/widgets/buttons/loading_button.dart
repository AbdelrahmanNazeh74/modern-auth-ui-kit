import 'package:flutter/material.dart';

import '../../core/design/app_dimensions.dart';

/// Full-width button with loading state, supporting multiple visual variants.
///
/// Combines a [FilledButton], [OutlinedButton], or [TextButton] with a loading
/// spinner. Disables itself while [isLoading] is `true` to prevent duplicate
/// submissions. The spinner color automatically adapts to the variant.
///
/// {@tool dartpad}
/// ```dart
/// LoadingButton(
///   text: 'Submit',
///   isLoading: _isLoading,
///   onPressed: _onSubmit,
///   variant: ButtonVariant.filled,
/// )
/// ```
/// {@end-tool}
class LoadingButton extends StatelessWidget {
  /// Creates a [LoadingButton].
  ///
  /// The [text] and [onPressed] parameters are required. [variant] defaults to
  /// [ButtonVariant.filled].
  const LoadingButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.variant = ButtonVariant.filled,
  });

  /// The button label.
  final String text;

  /// Called when the button is tapped.
  ///
  /// Set to `null` automatically while [isLoading] is `true`.
  final VoidCallback? onPressed;

  /// Whether to show a loading spinner.
  ///
  /// Defaults to `false`. When `true`, the button is disabled and a
  /// [CircularProgressIndicator] replaces the optional [icon].
  final bool isLoading;

  /// Optional icon shown before [text] when not loading.
  final Widget? icon;

  /// The visual style variant.
  ///
  /// Defaults to [ButtonVariant.filled]. See [ButtonVariant] for options.
  final ButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final indicatorColor = variant == ButtonVariant.filled
        ? colors.onPrimary
        : colors.primary;

    final Widget button;
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          SizedBox(
            width: AppDimensions.loadingIndicatorSize,
            height: AppDimensions.loadingIndicatorSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: indicatorColor,
            ),
          )
        else
          ?icon,
        if (isLoading || icon != null) const SizedBox(width: 8),
        Text(text),
      ],
    );

    switch (variant) {
      case ButtonVariant.filled:
        button = FilledButton(
          onPressed: isLoading ? null : onPressed,
          child: child,
        );
      case ButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          child: child,
        );
      case ButtonVariant.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          child: child,
        );
    }

    return Semantics(
      button: true,
      enabled: !isLoading,
      label: isLoading ? '$text, loading' : text,
      child: button,
    );
  }
}

/// Visual style variants for [LoadingButton].
///
/// * [filled] — Default. Renders a [FilledButton].
/// * [outlined] — Renders an [OutlinedButton].
/// * [text] — Renders a [TextButton].
///
/// {@tool dartpad}
/// ```dart
/// LoadingButton(
///   text: 'Cancel',
///   onPressed: () {},
///   variant: ButtonVariant.text,
/// )
/// ```
/// {@end-tool}
enum ButtonVariant {
  /// Renders a [FilledButton] with the theme's primary color.
  filled,

  /// Renders an [OutlinedButton] with a visible border.
  outlined,

  /// Renders a [TextButton] with no border or background.
  text,
}
