import 'package:flutter/material.dart';

import '../design/app_radius.dart';

/// Theme configuration for [Card] widgets used throughout auth screens.
///
/// Cards have a subtle 1dp elevation, extra-large border radius
/// ([AppRadius.xl]), and transparent surface tint to maintain the
/// underlying background color.
abstract final class AppCardTheme {
  const AppCardTheme._();

  static CardThemeData get light => CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        clipBehavior: Clip.antiAlias,
        surfaceTintColor: Colors.transparent,
      );

  static CardThemeData get dark => CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        clipBehavior: Clip.antiAlias,
        surfaceTintColor: Colors.transparent,
      );
}
