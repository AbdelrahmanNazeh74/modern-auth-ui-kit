import 'package:flutter/material.dart';

/// A full-screen semi-transparent loading overlay with an optional message.
///
/// Useful during auth operations (logging in, registering, submitting) where
/// you want to block interaction and show progress.
///
/// {@tool dartpad}
/// ```dart
/// LoadingOverlay(
///   isLoading: _isLoading,
///   message: 'Signing in...',
///   child: Scaffold(
///     body: MyContent(),
///   ),
/// )
/// ```
/// {@end-tool}
class LoadingOverlay extends StatelessWidget {
  /// Creates a [LoadingOverlay].
  ///
  /// [child] and [isLoading] are required. [message] is optional.
  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
    this.opacity,
    this.spinnerColor,
    this.textStyle,
  });

  /// Whether to show the loading overlay.
  final bool isLoading;

  /// The base widget tree that the overlay covers.
  final Widget child;

  /// Optional text shown below the spinner.
  final String? message;

  /// The opacity of the scrim overlay.
  ///
  /// Defaults to 0.4.
  final double? opacity;

  /// Color of the loading spinner.
  ///
  /// Defaults to [ColorScheme.onSurface].
  final Color? spinnerColor;

  /// Optional text style for the [message].
  ///
  /// When `null`, defaults to [TextTheme.bodyMedium] in [spinnerColor].
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final resolvedSpinnerColor = spinnerColor ?? colors.onSurface;
    final resolvedTextStyle = textStyle ??
        textTheme.bodyMedium?.copyWith(color: resolvedSpinnerColor);

    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: Semantics(
              label: message ?? 'Loading',
              child: ColoredBox(
                color: colors.scrim.withValues(alpha: opacity ?? 0.4),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(color: resolvedSpinnerColor),
                      if (message != null) ...[
                        const SizedBox(height: 16),
                        Text(message!, style: resolvedTextStyle),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
