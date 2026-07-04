import 'package:flutter/material.dart';

/// An outlined button styled for social login providers.
///
/// Accepts optional [icon], [backgroundColor], and [foregroundColor] to
/// match the provider's brand colors (e.g. Google, Apple, Facebook, GitHub).
/// Adapts the border to match [backgroundColor] when provided.
///
/// {@tool dartpad}
/// ```dart
/// SocialButton(
///   text: 'Continue with Google',
///   icon: Image.asset('assets/icons/google.png', width: 20),
///   onPressed: _onGoogleSignIn,
/// )
/// ```
/// {@end-tool}
class SocialButton extends StatelessWidget {
  /// Creates a [SocialButton].
  ///
  /// The [text] parameter is required.
  const SocialButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
  });

  /// The button label (e.g. "Continue with Google").
  final String text;

  /// Called when the button is tapped.
  ///
  /// When `null` the button is disabled.
  final VoidCallback? onPressed;

  /// An optional icon widget shown before the label.
  ///
  /// Typically a provider-specific logo such as Google's "G" or Apple's
  /// apple icon.
  final Widget? icon;

  /// The button's background fill color.
  ///
  /// When provided, the border color matches this value.
  final Color? backgroundColor;

  /// The button's text and icon color.
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: text,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: Text(text),
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          side: backgroundColor != null
              ? BorderSide(color: backgroundColor!)
              : null,
        ),
      ),
    );
  }
}
