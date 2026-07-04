import 'package:flutter/material.dart';

import '../design/app_radius.dart';

/// Theme configuration for dialog widgets.
///
/// Dialogs have a 3dp elevation, [AppRadius.lg] border radius, and
/// anti-aliased clipping to prevent content overflow.
abstract final class AppDialogTheme {
  const AppDialogTheme._();

  static DialogThemeData get light => DialogThemeData(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        clipBehavior: Clip.antiAlias,
      );

  static DialogThemeData get dark => DialogThemeData(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        clipBehavior: Clip.antiAlias,
      );
}
