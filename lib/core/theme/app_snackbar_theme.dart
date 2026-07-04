import 'package:flutter/material.dart';

import '../design/app_radius.dart';

/// Theme configuration for [SnackBar] widgets.
///
/// SnackBars float above the UI with a 6dp elevation and [AppRadius.sm]
/// border radius.
abstract final class AppSnackBarTheme {
  const AppSnackBarTheme._();

  static SnackBarThemeData get light => SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        elevation: 6,
      );

  static SnackBarThemeData get dark => SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        elevation: 6,
      );
}
