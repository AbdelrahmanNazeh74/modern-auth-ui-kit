import 'dart:math';
import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';

/// Evaluated password strength category.
enum PasswordStrength {
  /// 0–30 points — easily guessable, not recommended.
  weak,

  /// 31–55 points — some variety but still vulnerable.
  fair,

  /// 56–75 points — decent mix of character types.
  good,

  /// 76–89 points — strong combination of length and variety.
  strong,

  /// 90–100 points — maximum entropy, excellent password.
  veryStrong;

  String get label {
    return switch (this) {
      PasswordStrength.weak => 'Weak',
      PasswordStrength.fair => 'Fair',
      PasswordStrength.good => 'Good',
      PasswordStrength.strong => 'Strong',
      PasswordStrength.veryStrong => 'Very Strong',
    };
  }

  Color color(ColorScheme colors) {
    return switch (this) {
      PasswordStrength.weak => colors.error,
      PasswordStrength.fair => Colors.orange,
      PasswordStrength.good => Colors.yellow.shade700,
      PasswordStrength.strong => Colors.green.shade500,
      PasswordStrength.veryStrong => Colors.green.shade700,
    };
  }

  double get fillFraction {
    return switch (this) {
      PasswordStrength.weak => 0.2,
      PasswordStrength.fair => 0.4,
      PasswordStrength.good => 0.6,
      PasswordStrength.strong => 0.8,
      PasswordStrength.veryStrong => 1.0,
    };
  }
}

/// Evaluates the strength of a password string.
///
/// Returns a [PasswordStrength] enum based on length and character variety.
/// Scores range from 0 (empty/trivial) to 100 (maximum entropy).
PasswordStrength evaluatePasswordStrength(String password) {
  if (password.isEmpty) return PasswordStrength.weak;

  var score = 0;

  // Length bonus (up to 35 points)
  score += min(password.length * 4, 35);

  // Variety bonuses
  if (password.contains(RegExp(r'[a-z]')) &&
      password.contains(RegExp(r'[A-Z]'))) {
    score += 15;
  }
  if (password.contains(RegExp(r'[0-9]'))) {
    score += 15;
  }
  if (password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]'))) {
    score += 20;
  }

  // Length bonus beyond 12
  if (password.length >= 12) score += 5;
  if (password.length >= 16) score += 5;
  if (password.length >= 20) score += 5;

  // Penalty for highly repetitive characters
  if (password.length >= 4) {
    final repeats = password.split('').fold<Map<String, int>>({}, (map, c) {
      map[c] = (map[c] ?? 0) + 1;
      return map;
    });
    final maxRepeat = repeats.values.reduce(max);
    if (maxRepeat > password.length ~/ 2) {
      score -= 20;
    }
  }

  score = score.clamp(0, 100);

  return switch (score) {
    <= 30 => PasswordStrength.weak,
    <= 55 => PasswordStrength.fair,
    <= 75 => PasswordStrength.good,
    <= 89 => PasswordStrength.strong,
    _ => PasswordStrength.veryStrong,
  };
}

/// A compact animated password strength indicator bar.
///
/// Listens to a [TextEditingController] and displays a real-time strength
/// bar with an optional label. Use [AppPasswordField.showStrengthIndicator]
/// for automatic integration, or wrap any password field manually.
///
/// {@tool dartpad}
/// ```dart
/// PasswordStrengthIndicator(
///   controller: passwordController,
/// )
/// ```
/// {@end-tool}
class PasswordStrengthIndicator extends StatefulWidget {
  /// Creates a [PasswordStrengthIndicator].
  ///
  /// The [controller] parameter is required. Height and animation duration
  /// can be customized via [barHeight] and [duration].
  const PasswordStrengthIndicator({
    super.key,
    required this.controller,
    this.barHeight = 4,
    this.showLabel = true,
    this.duration = AppDuration.fast,
  });

  /// The password text field controller to listen to.
  final TextEditingController controller;

  /// Height of the strength bar in logical pixels.
  ///
  /// Defaults to 4.
  final double barHeight;

  /// Whether to show the strength label below the bar.
  ///
  /// Defaults to `true`.
  final bool showLabel;

  /// Animation duration for strength transitions.
  ///
  /// Defaults to [AppDuration.fast] (200ms).
  final Duration duration;

  @override
  State<PasswordStrengthIndicator> createState() =>
      _PasswordStrengthIndicatorState();
}

class _PasswordStrengthIndicatorState
    extends State<PasswordStrengthIndicator> {
  String _password = '';

  @override
  void initState() {
    super.initState();
    _password = widget.controller.text;
    widget.controller.addListener(_onPasswordChanged);
  }

  @override
  void didUpdateWidget(PasswordStrengthIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller.removeListener(_onPasswordChanged);
      widget.controller.addListener(_onPasswordChanged);
      _password = widget.controller.text;
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onPasswordChanged);
    super.dispose();
  }

  void _onPasswordChanged() {
    setState(() {
      _password = widget.controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strength = evaluatePasswordStrength(_password);
    final colors = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: strength.fillFraction),
            duration: widget.duration,
            curve: Curves.easeInOut,
            builder: (context, value, _) {
              return SizedBox(
                height: widget.barHeight,
                child: Row(
                  children: [
                    Flexible(
                      flex: (value * 100).round().clamp(1, 100),
                      child: Container(
                        decoration: BoxDecoration(
                          color: strength.color(colors),
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                      ),
                    ),
                    if (value < 1.0)
                      Flexible(
                        flex: (100 - (value * 100).round()).clamp(1, 100),
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        if (widget.showLabel && _password.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xxs),
          AnimatedSwitcher(
            duration: widget.duration,
            child: Text(
              strength.label,
              key: ValueKey(strength),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: strength.color(colors),
                  ),
            ),
          ),
        ],
      ],
    );
  }
}
