import 'package:flutter/material.dart';

import 'app_duration.dart';

/// Factory for consistent page route transitions.
///
/// Provides fade, slide-up, and scale transitions that can be used
/// directly with [Navigator.push]:
///
/// {@tool dartpad}
/// ```dart
/// Navigator.of(context).push(
///   AppPageTransition.slideUp(const MyScreen()),
/// );
/// ```
/// {@end-tool}
abstract final class AppPageTransition {
  const AppPageTransition._();

  /// A cross-fade transition.
  ///
  /// The new page fades in while the old page fades out.
  /// Default duration: [AppDuration.normal] (300ms).
  static Route<T> fade<T>(Widget page, {Duration? duration}) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: fadeTransition,
      transitionDuration: duration ?? AppDuration.normal,
    );
  }

  /// A combined fade + upward slide transition.
  ///
  /// The new page slides up from below while fading in, creating a
  /// natural "next screen" feel. Default duration: [AppDuration.normal]
  /// (300ms).
  static Route<T> slideUp<T>(Widget page, {Duration? duration}) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: slideUpTransition,
      transitionDuration: duration ?? AppDuration.normal,
    );
  }

  /// A combined fade + scale transition.
  ///
  /// The new page scales up from 97% to 100% while fading in — useful
  /// for modal or detail screens. Default duration: [AppDuration.normal]
  /// (300ms).
  static Route<T> scale<T>(Widget page, {Duration? duration}) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: scaleTransition,
      transitionDuration: duration ?? AppDuration.normal,
    );
  }

  /// Cross-fade transition builder.
  ///
  /// Can be used directly with [PageRouteBuilder.transitionsBuilder] for
  /// custom routes that are not covered by [fade], [slideUp], or [scale].
  static Widget fadeTransition(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child) {
    return FadeTransition(opacity: animation, child: child);
  }

  /// Fade + slide-up transition builder.
  ///
  /// Useful when composing custom [PageRouteBuilder] transitions.
  static Widget slideUpTransition(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        )),
        child: child,
      ),
    );
  }

  /// Fade + scale transition builder.
  ///
  /// Useful when composing custom [PageRouteBuilder] transitions.
  static Widget scaleTransition(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.97, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOut),
        ),
        child: child,
      ),
    );
  }
}
