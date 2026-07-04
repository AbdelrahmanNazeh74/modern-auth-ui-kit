/// Consistent spacing scale used across all widgets and screens.
///
/// All spacing values should reference this class rather than using
/// hardcoded doubles, ensuring a uniform visual rhythm throughout the app.
abstract final class AppSpacing {
  const AppSpacing._();

  /// 4.0 — Extra-extra-small spacing.
  static const double xxs = 4.0;

  /// 8.0 — Extra-small spacing (label-to-field gap).
  static const double xs = 8.0;

  /// 12.0 — Small spacing (title-to-subtitle gap).
  static const double sm = 12.0;

  /// 16.0 — Medium spacing (general component gaps).
  static const double md = 16.0;

  /// 24.0 — Large spacing (section separation).
  static const double lg = 24.0;

  /// 32.0 — Extra-large spacing (logo-to-title, card padding).
  static const double xl = 32.0;

  /// 48.0 — Extra-extra-large spacing (form section separation).
  static const double xxl = 48.0;
}
