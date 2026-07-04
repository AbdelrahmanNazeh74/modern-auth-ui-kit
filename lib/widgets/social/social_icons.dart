import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Convenience accessors for social provider brand icons.
///
/// Each method returns an [SvgPicture] widget referencing the official brand
/// SVG stored in `assets/icons/social/`.
///
/// ```dart
/// SocialButton(
///   text: 'Continue with Google',
///   icon: SocialIcons.google(),
///   backgroundColor: AppColors.googleBackground,
///   foregroundColor: AppColors.googleForeground,
///   onPressed: _onGoogleSignIn,
/// )
/// ```
abstract final class SocialIcons {
  SocialIcons._();

  static const double _size = 20;

  static Widget _svg(String name) => SvgPicture.asset(
        'assets/icons/social/$name.svg',
        width: _size,
        height: _size,
      );

  /// Google "G" logo.
  static Widget google() => _svg('google');

  /// Apple silhouette.
  static Widget apple() => _svg('apple');

  /// GitHub Octocat mark.
  static Widget github() => _svg('github');

  /// Facebook "f" logo.
  static Widget facebook() => _svg('facebook');

  /// Microsoft four-square logo.
  static Widget microsoft() => _svg('microsoft');
}
