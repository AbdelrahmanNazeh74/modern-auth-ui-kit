/// Animation duration presets used for page transitions and UI feedback.
///
/// Referenced by [AppPageTransition] and directly in screens for
/// simulated network delays.
abstract final class AppDuration {
  const AppDuration._();

  /// 100ms — Fastest micro-interaction feedback.
  static const Duration fastest = Duration(milliseconds: 100);

  /// 200ms — Quick transitions and hover effects.
  static const Duration fast = Duration(milliseconds: 200);

  /// 300ms — Default page transition speed.
  static const Duration normal = Duration(milliseconds: 300);

  /// 500ms — Slow transitions and emphasized feedback.
  static const Duration slow = Duration(milliseconds: 500);

  /// 800ms — Simulated network delay for demo/development flows.
  static const Duration slower = Duration(milliseconds: 800);
}
