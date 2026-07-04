/// Consistent border-radius scale for all widget shapes.
///
/// Applied through theme files (e.g., [AppButtonTheme], [AppCardTheme],
/// [AppInputTheme]) rather than directly in widgets.
abstract final class AppRadius {
  const AppRadius._();

  /// 12.0 — Small radius (chips, snackbar, OTP fields).
  static const double sm = 12.0;

  /// 16.0 — Medium radius (buttons, text fields).
  static const double md = 16.0;

  /// 20.0 — Large radius (dialogs, logo).
  static const double lg = 20.0;

  /// 28.0 — Extra-large radius (cards).
  static const double xl = 28.0;
}
