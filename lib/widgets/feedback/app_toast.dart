import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';

/// Toast severity level.
enum ToastType {
  /// Generic informational message.
  info,

  /// Success confirmation (green accent).
  success,

  /// Error / failure notification (red accent).
  error,

  /// Warning message (amber accent).
  warning,
}

/// An animated, premium toast notification system.
///
/// Shows a slide-in banner at the top of the screen with an icon, message,
/// and optional action. Automatically dismisses after [duration].
///
/// {@tool dartpad}
/// ```dart
/// AppToast.show(
///   context,
///   message: 'Signed in successfully!',
///   type: ToastType.success,
/// );
/// ```
/// {@end-tool}
class AppToast extends StatefulWidget {
  const AppToast({
    super.key,
    required this.message,
    this.type = ToastType.info,
    this.actionLabel,
    this.onAction,
    this.duration = const Duration(seconds: 3),
  });

  /// The message text to display.
  final String message;

  /// The toast severity level.
  ///
  /// Defaults to [ToastType.info].
  final ToastType type;

  /// Optional label for an action button (e.g. "Undo").
  final String? actionLabel;

  /// Called when the action button is tapped.
  final VoidCallback? onAction;

  /// How long the toast stays visible before auto-dismissing.
  ///
  /// Defaults to 3 seconds.
  final Duration duration;

  /// Shows a toast overlay on the current context.
  static void show(
    BuildContext context, {
    required String message,
    ToastType type = ToastType.info,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => AppToast(
        message: message,
        type: type,
        actionLabel: actionLabel,
        onAction: onAction,
        duration: duration,
      ),
    );

    overlay.insert(entry);

    Future.delayed(duration + const Duration(milliseconds: 500), () {
      entry.remove();
    });
  }

  @override
  State<AppToast> createState() => _AppToastState();
}

class _AppToastState extends State<AppToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDuration.normal,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(AppRadius.md),
            shadowColor: _iconColor.withValues(alpha: 0.3),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: _backgroundColor,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Row(
                children: [
                  Icon(_icon, color: _iconColor, size: 20),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _textColor,
                          ),
                    ),
                  ),
                  if (widget.actionLabel != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    TextButton(
                      onPressed: widget.onAction,
                      style: TextButton.styleFrom(
                        foregroundColor: _iconColor,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: Text(widget.actionLabel!),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color get _backgroundColor {
    return switch (widget.type) {
      ToastType.info => const Color(0xFF1E293B),
      ToastType.success => const Color(0xFF065F46),
      ToastType.error => const Color(0xFF7F1D1D),
      ToastType.warning => const Color(0xFF78350F),
    };
  }

  Color get _iconColor {
    return switch (widget.type) {
      ToastType.info => Colors.blue.shade300,
      ToastType.success => Colors.green.shade300,
      ToastType.error => Colors.red.shade300,
      ToastType.warning => Colors.amber.shade300,
    };
  }

  Color get _textColor => Colors.white;

  IconData get _icon {
    return switch (widget.type) {
      ToastType.info => Icons.info_outline,
      ToastType.success => Icons.check_circle_outline,
      ToastType.error => Icons.error_outline,
      ToastType.warning => Icons.warning_amber_rounded,
    };
  }
}
