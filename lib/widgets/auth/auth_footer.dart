import 'package:flutter/material.dart';

/// Prompt row with a text label and an actionable link.
///
/// Renders a [Row] with a descriptive [text] followed by a [TextButton] labeled
/// with [actionText]. Commonly used at the bottom of auth screens to offer
/// navigation to an alternate flow (e.g. "Don't have an account? Sign Up").
///
/// {@tool dartpad}
/// ```dart
/// AuthFooter(
///   text: "Don't have an account?",
///   actionText: 'Sign Up',
///   onPressed: () => Navigator.push(context, RegisterScreen.route()),
/// )
/// ```
/// {@end-tool}
class AuthFooter extends StatelessWidget {
  /// Creates an [AuthFooter].
  ///
  /// The [text] and [actionText] parameters are required.
  const AuthFooter({
    super.key,
    required this.text,
    required this.actionText,
    required this.onPressed,
  });

  /// The leading descriptive text (e.g. "Don't have an account?").
  final String text;

  /// The action button label (e.g. "Sign Up").
  final String actionText;

  /// Called when the action button is pressed.
  ///
  /// When `null` the link is disabled.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '$text $actionText',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(text, style: textTheme.bodyMedium),
          ),
          TextButton(
            onPressed: onPressed,
            child: Text(actionText),
          ),
        ],
      ),
    );
  }
}
