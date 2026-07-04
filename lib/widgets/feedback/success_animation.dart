import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';

/// A polished animated success checkmark that draws itself on a circular
/// background. Used to celebrate successful auth actions (login, register,
/// password reset).
///
/// {@tool dartpad}
/// ```dart
/// SuccessAnimation(
///   size: 80,
///   onComplete: () => Navigator.of(context).pop(),
/// )
/// ```
/// {@end-tool}
class SuccessAnimation extends StatefulWidget {
  /// Creates a [SuccessAnimation].
  ///
  /// [size] controls both the circle diameter and checkmark bounds.
  /// Defaults to 72. Call [onComplete] to react when the animation finishes.
  const SuccessAnimation({
    super.key,
    this.size = 72,
    this.duration = AppDuration.slow,
    this.circleColor,
    this.checkColor,
    this.onComplete,
  });

  /// The diameter of the circle and overall widget size.
  ///
  /// Defaults to 72.
  final double size;

  /// Duration of the full animation sequence.
  ///
  /// Defaults to [AppDuration.slow] (500ms).
  final Duration duration;

  /// Background color of the circle.
  ///
  /// Defaults to [ColorScheme.primary].
  final Color? circleColor;

  /// Color of the checkmark.
  ///
  /// Defaults to [ColorScheme.onPrimary].
  final Color? checkColor;

  /// Called when the animation completes.
  final VoidCallback? onComplete;

  @override
  State<SuccessAnimation> createState() => _SuccessAnimationState();
}

class _SuccessAnimationState extends State<SuccessAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });
    _controller.forward();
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
        final progress = _controller.value;

        // Circle scales from 0 to 1, overshoots slightly at 0.95 → 1.05 → 1.0
        final circleScale = _springIn(progress.clamp(0.0, 0.6) / 0.6);
        // Checkmark draws after circle fill
        final checkProgress = (progress - 0.5).clamp(0.0, 0.5) / 0.5;
        // Fade in over the whole duration
        final opacity = progress.clamp(0.0, 1.0);

        return Opacity(
          opacity: opacity,
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _SuccessPainter(
              progress: checkProgress,
              circleScale: circleScale,
              circleColor: widget.circleColor ?? colors.primary,
              checkColor: widget.checkColor ?? colors.onPrimary,
            ),
          ),
        );
      },
    );
  }

  double _springIn(double t) {
    const damping = 0.6;
    const stiffness = 180.0;
    final decay = (1.0 - t) * (damping * (1.0 - t) + (1.0 - damping));
    return 1.0 - decay * (1.0 - t) * stiffness / 100.0;
  }
}

class _SuccessPainter extends CustomPainter {
  _SuccessPainter({
    required this.progress,
    required this.circleScale,
    required this.circleColor,
    required this.checkColor,
  });

  final double progress;
  final double circleScale;
  final Color circleColor;
  final Color checkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * circleScale;

    // Draw filled circle
    final circlePaint = Paint()..color = circleColor;
    canvas.drawCircle(center, radius, circlePaint);

    if (progress <= 0) return;

    // Draw checkmark
    final checkPaint = Paint()
      ..color = checkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final checkPath = Path();
    final startX = size.width * 0.3;
    final midX = size.width * 0.45;
    final endX = size.width * 0.7;
    final topY = size.height * 0.4;
    final midY = size.height * 0.55;
    final bottomY = size.height * 0.65;

    // Checkmark consists of two line segments:
    //   Segment 1: bottom-left stroke (short up-right)
    //   Segment 2: top-right stroke (long diagonal)
    //
    // Draw in order: first segment draws, then second continues from its end.

    if (progress <= 0.5) {
      // Drawing first segment
      final segmentProgress = (progress - 0.0) / 0.5;
      final px = _lerpDouble(startX, midX, segmentProgress);
      final py = _lerpDouble(bottomY, midY, segmentProgress);
      checkPath.moveTo(startX, bottomY);
      checkPath.lineTo(px, py);
    } else {
      // First segment complete, now drawing second
      final segmentProgress = (progress - 0.5) / 0.5;
      checkPath.moveTo(startX, bottomY);
      checkPath.lineTo(midX, midY);
      final px = _lerpDouble(midX, endX, segmentProgress);
      final py = _lerpDouble(midY, topY, segmentProgress);
      checkPath.lineTo(px, py);
    }

    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(_SuccessPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.circleScale != circleScale;
  }

  double _lerpDouble(double a, double b, double t) {
    return a + (b - a) * t.clamp(0, 1);
  }
}
