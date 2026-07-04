import 'package:flutter/material.dart';

import '../design/app_dimensions.dart';
import '../design/app_radius.dart';

/// Theme configuration for [FilledButton], [OutlinedButton], and [TextButton].
///
/// All buttons use full-width sizing ([AppDimensions.buttonHeight]) with
/// [AppRadius.md] border radius. Elevation is state-aware via
/// [WidgetStateProperty]: pressed and disabled states reduce elevation to
/// provide tactile feedback.
abstract final class AppButtonTheme {
  const AppButtonTheme._();

  static FilledButtonThemeData get filled => FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ).copyWith(
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) return 0;
            if (states.contains(WidgetState.disabled)) return 0;
            return 1;
          }),
        ),
      );

  static OutlinedButtonThemeData get outlined => OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ).copyWith(
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) return 1;
            return 0;
          }),
        ),
      );

  static TextButtonThemeData get text => TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
      );
}
