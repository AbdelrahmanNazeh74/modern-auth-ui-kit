import 'package:flutter/material.dart';

import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';

/// A shimmer / skeleton loading placeholder that mimics the auth card layout
/// while content is loading.
///
/// Place inside an [AuthCard] to show a shimmer before the real form appears.
///
/// {@tool dartpad}
/// ```dart
/// AuthScaffold(
///   child: AuthCard(
///     child: ShimmerLayout(),
///   ),
/// )
/// ```
/// {@end-tool}
class ShimmerLayout extends StatefulWidget {
  /// Creates a [ShimmerLayout].
  ///
  /// [itemCount] controls the number of shimmer field rows (default 3).
  const ShimmerLayout({super.key, this.itemCount = 3});

  /// Number of shimmer field rows to display.
  ///
  /// Defaults to 3.
  final int itemCount;

  @override
  State<ShimmerLayout> createState() => _ShimmerLayoutState();
}

class _ShimmerLayoutState extends State<ShimmerLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final shimmerValue = _controller.value;
        // Creates a sweeping highlight: left → right
        final gradient = LinearGradient(
          begin: Alignment(shimmerValue * 2 - 1, 0),
          end: Alignment(shimmerValue * 2, 0),
          colors: [
            colors.surfaceContainerHighest.withValues(alpha: 0.3),
            colors.surfaceContainerHighest.withValues(alpha: 0.6),
            colors.surfaceContainerHighest.withValues(alpha: 0.3),
          ],
        );

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title shimmer
            _ShimmerBox(height: 24, width: 180, gradient: gradient),
            const SizedBox(height: AppSpacing.xs),
            // Subtitle shimmer
            _ShimmerBox(height: 16, width: 240, gradient: gradient),
            const SizedBox(height: AppSpacing.xxl),
            // Field shimmers
            for (var i = 0; i < widget.itemCount; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.lg),
              // Label
              _ShimmerBox(height: 12, width: 80, gradient: gradient),
              const SizedBox(height: AppSpacing.xs),
              // Field
              _ShimmerBox(height: 56, width: double.infinity, gradient: gradient),
            ],
            const SizedBox(height: AppSpacing.xxl),
            // Button shimmer
            _ShimmerBox(height: 48, width: double.infinity, gradient: gradient),
          ],
        );
      },
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  const _ShimmerBox({
    required this.height,
    required this.width,
    required this.gradient,
  });

  final double height;
  final double width;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        gradient: gradient,
      ),
    );
  }
}
