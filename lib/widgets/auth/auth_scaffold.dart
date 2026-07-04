import 'package:flutter/material.dart';

import '../../core/design/app_spacing.dart';

/// Full-screen layout wrapper for authentication screens.
///
/// Provides a responsive [Scaffold] with centered, scrollable content that
/// adapts horizontal padding to the screen width:
///   - `< 600`  → 24px (phones)
///   - `≥ 600`  → 48px (tablets)
///   - `≥ 900`  → 64px (small desktops)
///   - `≥ 1200` → 80px (large desktops)
///
/// Pass [horizontalPadding] to override the responsive value.
///
/// Automatically adds bottom padding when the soft keyboard is visible to
/// ensure focused fields are not obscured.
///
/// Pass a [background] decoration (gradient, image, or solid color) to
/// replace the default Scaffold background:
///
/// {@tool dartpad}
/// ```dart
/// AuthScaffold(
///   background: BoxDecoration(
///     gradient: LinearGradient(
///       colors: [Color(0xFF667eea), Color(0xFF764ba2)],
///     ),
///   ),
///   child: AuthCard(
///     child: Column(
///       children: [
///         const AuthHeader(
///           title: 'Welcome Back',
///           subtitle: 'Sign in to your account',
///         ),
///         PrimaryButton(
///           text: 'Continue',
///           onPressed: () {},
///         ),
///       ],
///     ),
///   ),
/// )
/// ```
/// {@end-tool}
class AuthScaffold extends StatelessWidget {
  /// Creates an [AuthScaffold].
  ///
  /// The [child] parameter is required and typically contains an [AuthCard]
  /// with the screen's content.
  const AuthScaffold({
    super.key,
    required this.child,
    this.horizontalPadding,
    this.background,
  });

  /// The widget to display inside the scrollable, padded container.
  ///
  /// Typically an [AuthCard] wrapping the screen's form or content.
  final Widget child;

  /// Optional fixed horizontal padding override.
  ///
  /// When `null`, padding is calculated responsively based on screen width:
  ///   `< 600` → 24px, `≥ 600` → 48px, `≥ 900` → 64px, `≥ 1200` → 80px
  final double? horizontalPadding;

  /// Optional background decoration for the Scaffold body.
  ///
  /// Supports gradients, images, or solid colors via [BoxDecoration].
  /// When `null`, the default Scaffold background color is used.
  ///
  /// Example with gradient:
  /// ```dart
  /// AuthScaffold(
  ///   background: BoxDecoration(
  ///     gradient: LinearGradient(
  ///       begin: Alignment.topLeft,
  ///       end: Alignment.bottomRight,
  ///       colors: [Color(0xFF667eea), Color(0xFF764ba2)],
  ///     ),
  ///   ),
  /// )
  /// ```
  final Decoration? background;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: background != null
            ? Container(
                decoration: background,
                child: _buildContent(context),
              )
            : _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext outerContext) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final width = constraints.maxWidth;
        final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;

        final resolvedPadding = horizontalPadding ?? switch (width) {
          >= 1200 => 80.0,
          >= 900 => 64.0,
          >= 600 => 48.0,
          _ => 24.0,
        };

        return Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              resolvedPadding,
              AppSpacing.xl,
              resolvedPadding,
              bottomInset > 0 ? bottomInset + AppSpacing.xl : AppSpacing.xl,
            ),
            child: child,
          ),
        );
      },
    );
  }
}
