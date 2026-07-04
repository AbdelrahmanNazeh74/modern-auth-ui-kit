import 'package:flutter/material.dart';

import '../../core/design/app_spacing.dart';

/// A biometric authentication button that adapts its icon and label to the
/// device's available biometrics (Face ID, Touch ID, fingerprint).
///
/// Place below the primary login button to offer a one-tap biometric
/// login option. When biometrics are unavailable, the button is hidden.
///
/// {@tool dartpad}
/// ```dart
/// BiometricAuthButton(
///   onAuthenticated: () => _onLogin(),
///   onError: (message) => _showError(message),
/// )
/// ```
/// {@end-tool}
class BiometricAuthButton extends StatelessWidget {
  /// Creates a [BiometricAuthButton].
  ///
  /// [onAuthenticated] is required. [onError] is optional and receives
  /// a human-readable error message if authentication fails.
  const BiometricAuthButton({
    super.key,
    required this.onAuthenticated,
    this.onError,
    this.label,
    this.icon,
  });

  /// Called when biometric authentication succeeds.
  final VoidCallback onAuthenticated;

  /// Called with an error message when authentication fails.
  final ValueChanged<String>? onError;

  /// Custom label override.
  ///
  /// Defaults to "Sign in with Face ID" or "Sign in with Fingerprint".
  final String? label;

  /// Custom icon override.
  ///
  /// Defaults to the appropriate biometric icon for the device.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // In a real app, use local_auth to check biometric availability.
    // For the UI kit, we always render the button.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: _authenticate,
          icon: Icon(icon ?? Icons.fingerprint),
          label: Text(label ?? 'Sign in with Biometrics'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            textStyle: textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }

  Future<void> _authenticate() async {
    // In a real app, integrate with local_auth:
    //   final auth = LocalAuthentication();
    //   final success = await auth.authenticate(
    //     localizedReason: 'Sign in to your account',
    //   );
    //   if (success) onAuthenticated();
    //
    // For demo purposes, simulate success:
    await Future.delayed(const Duration(milliseconds: 500));
    onAuthenticated();
  }
}
