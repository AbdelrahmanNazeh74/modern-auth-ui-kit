import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_footer.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../login/login_screen.dart';
import '../otp/otp_screen.dart';

/// Email verification screen that prompts the user to check their inbox
/// and enter the verification code.
///
/// Displays the user's email, a "Resend Email" link, and navigates to
/// [OtpScreen] or the caller's [onVerifyLater] callback.
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(
///     builder: (_) => EmailVerificationScreen(email: 'user@example.com'),
///   ),
/// );
/// ```
/// {@end-tool}
class EmailVerificationScreen extends StatefulWidget {
  /// Creates an [EmailVerificationScreen].
  ///
  /// [email] is shown to the user for confirmation.
  const EmailVerificationScreen({
    super.key,
    required this.email,
    this.onResend,
    this.onVerifyLater,
  });

  /// The email address to display as the recipient.
  final String email;

  /// Called when the user taps "Resend Email".
  ///
  /// When `null`, shows a snackbar confirmation.
  final VoidCallback? onResend;

  /// Called when the user taps "Enter Code Manually" or verifies later.
  ///
  /// When `null`, navigates to [OtpScreen] by default.
  final VoidCallback? onVerifyLater;

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  bool _isResending = false;
  bool _resent = false;

  void _onResend() {
    if (widget.onResend != null) {
      widget.onResend!();
      return;
    }

    setState(() => _isResending = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() {
        _isResending = false;
        _resent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification email resent')),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AuthScaffold(
      child: AuthCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(
              title: 'Verify Your Email',
              subtitle: 'Check your inbox for the verification link',
            ),
            const SizedBox(height: AppSpacing.xxl),
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.mail,
                    color: colors.onPrimaryContainer,
                    size: 24,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email sent to',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: colors.onPrimaryContainer),
                        ),
                        Text(
                          widget.email,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            PrimaryButton(
              text: 'I\'ve Verified',
              onPressed: widget.onVerifyLater ?? () =>
                Navigator.of(context).push(
                  AppPageTransition.slideUp(const OtpScreen()),
                ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: _isResending ? null : _onResend,
              child: _isResending
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_resent ? 'Resend Email' : 'Resend Email'),
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthFooter(
              text: 'Already verified?',
              actionText: 'Sign In',
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                AppPageTransition.fade(const LoginScreen()),
                (route) => route.isFirst,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
