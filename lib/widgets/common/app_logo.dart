import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_dimensions.dart';
import '../../core/design/app_radius.dart';

/// Brand logo icon rendered inside a rounded container.
///
/// Displays a shield-check icon on a [primaryContainer] background by default.
/// All visuals can be overridden via optional constructor parameters.
///
/// {@tool dartpad}
/// ```dart
/// const AppLogo()
///
/// // Custom logo
/// AppLogo(icon: LucideIcons.lock, size: 64)
/// ```
/// {@end-tool}
///
/// See also:
///   * [AuthHeader] — uses [AppLogo] to provide visual branding.
class AppLogo extends StatelessWidget {
  /// Creates an [AppLogo].
  const AppLogo({
    super.key,
    this.icon,
    this.size,
    this.iconSize,
    this.iconColor,
    this.backgroundColor,
    this.borderRadius,
  });

  /// The icon shown inside the container.
  ///
  /// Defaults to [LucideIcons.shieldCheck].
  final IconData? icon;

  /// The size of the square container.
  ///
  /// Defaults to [AppDimensions.logoSize].
  final double? size;

  /// The size of the icon inside the container.
  ///
  /// Defaults to [AppDimensions.logoIconSize].
  final double? iconSize;

  /// The color of the icon.
  ///
  /// Defaults to [ColorScheme.primary].
  final Color? iconColor;

  /// The background color of the container.
  ///
  /// Defaults to [ColorScheme.primaryContainer].
  final Color? backgroundColor;

  /// The border radius of the container.
  ///
  /// Defaults to [AppRadius.lg].
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final resolvedSize = size ?? AppDimensions.logoSize;
    final resolvedIconSize = iconSize ?? AppDimensions.logoIconSize;
    final resolvedIcon = icon ?? LucideIcons.shieldCheck;
    final resolvedIconColor = iconColor ?? colors.primary;
    final resolvedBg = backgroundColor ?? colors.primaryContainer;
    final resolvedRadius = borderRadius ?? AppRadius.lg;

    return Container(
      height: resolvedSize,
      width: resolvedSize,
      decoration: BoxDecoration(
        color: resolvedBg,
        borderRadius: BorderRadius.circular(resolvedRadius),
      ),
      child: Icon(
        resolvedIcon,
        color: resolvedIconColor,
        size: resolvedIconSize,
      ),
    );
  }
}
