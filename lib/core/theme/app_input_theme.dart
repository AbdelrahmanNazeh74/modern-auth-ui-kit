import 'package:flutter/material.dart';

import '../design/app_radius.dart';
import '../design/app_spacing.dart';

/// Theme configuration for [TextFormField] and [TextField] decoration.
///
/// All inputs use a filled style with visible borders. Focused inputs
/// get a 2px primary-color border, errors are highlighted in the error
/// color, and each state (enabled, focused, error, focused-error) has its
/// own distinct [OutlineInputBorder].
///
/// Accepts a [ColorScheme] parameter at creation time so the border colors
/// match the theme's dynamic palette.
abstract final class AppInputTheme {
  const AppInputTheme._();

  /// Builds an [InputDecorationTheme] from a [ColorScheme].
  ///
  /// Both light and dark color schemes produce the same decorated
  /// borders — the method name is `fromColorScheme` to avoid the
  /// misleading `light`/`dark` duality since both produce identical results.
  static InputDecorationTheme fromColorScheme(ColorScheme colors) {
    const borderRadius = BorderRadius.all(Radius.circular(AppRadius.md));
    final border = colors.outline;
    final focused = colors.primary;
    final error = colors.error;

    return InputDecorationTheme(
      filled: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: focused, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: error, width: 2),
      ),
    );
  }
}
