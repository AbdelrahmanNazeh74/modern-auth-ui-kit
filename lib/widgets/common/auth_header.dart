import 'package:flutter/material.dart';

import '../../core/design/app_spacing.dart';
import 'app_logo.dart';

/// Standard header for authentication screens.
///
/// Displays a branded icon (via [AppLogo]), a [title] rendered in
/// [TextTheme.headlineMedium], and a [subtitle] rendered in
/// [TextTheme.bodyLarge] with muted color.
///
/// {@tool dartpad}
/// ```dart
/// const AuthHeader(
///   title: 'Welcome Back',
///   subtitle: 'Sign in to your account',
/// )
/// ```
/// {@end-tool}
///
/// See also:
///   * [AppLogo] — the brand icon shown at the top (customizable via [logo]).
class AuthHeader extends StatelessWidget {
  /// Creates an [AuthHeader].
  ///
  /// Both [title] and [subtitle] are required.
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.logo,
    this.titleStyle,
    this.subtitleStyle,
    this.logoToTitleSpacing,
    this.titleToSubtitleSpacing,
  });

  /// The primary heading text (e.g. "Welcome Back").
  final String title;

  /// The secondary description text (e.g. "Sign in to your account").
  final String subtitle;

  /// Custom logo widget to replace the default [AppLogo].
  ///
  /// When `null`, the default [AppLogo] is shown.
  final Widget? logo;

  /// Custom style for the [title].
  ///
  /// When `null`, defaults to [TextTheme.headlineMedium] in
  /// [ColorScheme.onSurface].
  final TextStyle? titleStyle;

  /// Custom style for the [subtitle].
  ///
  /// When `null`, defaults to [TextTheme.bodyLarge] in
  /// [ColorScheme.onSurfaceVariant].
  final TextStyle? subtitleStyle;

  /// Spacing between the logo and the title.
  ///
  /// Defaults to [AppSpacing.xl].
  final double? logoToTitleSpacing;

  /// Spacing between the title and the subtitle.
  ///
  /// Defaults to [AppSpacing.sm].
  final double? titleToSubtitleSpacing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        logo ?? const AppLogo(),
        SizedBox(height: logoToTitleSpacing ?? AppSpacing.xl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: titleStyle ??
              textTheme.headlineMedium?.copyWith(color: colors.onSurface),
        ),
        SizedBox(height: titleToSubtitleSpacing ?? AppSpacing.sm),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: subtitleStyle ??
              textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
