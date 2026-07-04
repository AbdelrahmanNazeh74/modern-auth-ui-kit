import 'package:flutter/material.dart';

import '../design/app_radius.dart';

/// Theme configuration for [Chip] widgets.
///
/// Chips use [AppRadius.sm] border radius with comfortable horizontal
/// and vertical padding.
abstract final class AppChipTheme {
  const AppChipTheme._();

  static ChipThemeData get light => ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      );

  static ChipThemeData get dark => ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      );
}
