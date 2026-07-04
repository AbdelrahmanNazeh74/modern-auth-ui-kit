import 'package:flutter/material.dart';

/// Brand seed colors passed to [ColorScheme.fromSeed] for light and dark
/// themes, plus convenience social-provider brand colors.
///
/// Change [seedLight] and [seedDark] to rebrand the entire UI kit — all
/// component colors are derived from these seeds via Material 3's dynamic
/// color system.
abstract final class AppColors {
  const AppColors._();

  /// Seed color for the light [ColorScheme].
  ///
  /// Default: Indigo (`#4F46E5`).
  static const seedLight = Color(0xFF4F46E5);

  /// Seed color for the dark [ColorScheme].
  ///
  /// Default: Light indigo (`#818CF8`).
  static const seedDark = Color(0xFF818CF8);

  // -- Social provider brand colors --

  /// Background color for Google-branded [SocialButton].
  static const googleBackground = Color(0xFFF5F5F5);

  /// Foreground (text/icon) color for Google-branded [SocialButton].
  static const googleForeground = Color(0xFF1C1C1E);

  /// Background color for Apple-branded [SocialButton].
  static const appleBackground = Color(0xFF000000);

  /// Foreground color for Apple-branded [SocialButton].
  static const appleForeground = Color(0xFFFFFFFF);

  /// Background color for GitHub-branded [SocialButton].
  static const githubBackground = Color(0xFFF5F5F5);

  /// Foreground color for GitHub-branded [SocialButton].
  static const githubForeground = Color(0xFF1C1C1E);

  /// Background color for Facebook-branded [SocialButton].
  static const facebookBackground = Color(0xFF1877F2);

  /// Foreground color for Facebook-branded [SocialButton].
  static const facebookForeground = Color(0xFFFFFFFF);

  /// Background color for Microsoft-branded [SocialButton].
  static const microsoftBackground = Color(0xFFF5F5F5);

  /// Foreground color for Microsoft-branded [SocialButton].
  static const microsoftForeground = Color(0xFF1C1C1E);
}
