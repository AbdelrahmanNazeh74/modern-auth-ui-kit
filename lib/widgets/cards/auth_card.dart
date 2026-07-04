import 'package:flutter/material.dart';

import '../../core/design/app_dimensions.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';

/// Contained card with max-width constraint, used as the primary container
/// for authentication screen content.
///
/// Wraps [Card] with a [ConstrainedBox] that limits width to
/// [AppDimensions.authCardMaxWidth] (460px), ensuring the form never
/// stretches too wide on large screens. Provides consistent padding,
/// border-radius, and outline border via the card theme.
///
/// {@tool dartpad}
/// ```dart
/// AuthCard(
///   child: Column(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       const AuthHeader(
///         title: 'Welcome Back',
///         subtitle: 'Sign in to continue',
///       ),
///       AppTextField(
///         controller: emailController,
///         label: 'Email',
///         hintText: 'you@example.com',
///       ),
///     ],
///   ),
/// )
/// ```
/// {@end-tool}
class AuthCard extends StatelessWidget {
  /// Creates an [AuthCard].
  ///
  /// The [child] parameter is required.
  const AuthCard({super.key, required this.child, this.padding});

  /// The content placed inside the card.
  ///
  /// Typically a [Column] or [Form] with the screen's widgets.
  final Widget child;

  /// The padding around [child].
  ///
  /// Defaults to `EdgeInsets.all(AppSpacing.xl)`.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: AppDimensions.authCardMaxWidth,
      ),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(color: colors.outlineVariant),
        ),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppSpacing.xl),
          child: child,
        ),
      ),
    );
  }
}
