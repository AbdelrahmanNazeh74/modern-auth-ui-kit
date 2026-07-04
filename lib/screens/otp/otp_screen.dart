import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../../widgets/inputs/otp_field.dart';
import '../reset_password/reset_password_screen.dart';

/// OTP verification screen with a code input via [OtpField].
///
/// Displays an [OtpField] grid, a "Verify Code" [PrimaryButton] with loading
/// state, and a "Resend Code" link.
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   AppPageTransition.slideUp(const OtpScreen()),
/// );
/// ```
/// {@end-tool}
///
/// See also:
///   * [OtpField] — the reusable digit-grid widget used internally.
class OtpScreen extends StatefulWidget {
  /// Creates an [OtpScreen].
  ///
  /// The optional callbacks let you integrate the screen into your own
  /// navigation and state management without forking the widget.
  const OtpScreen({
    super.key,
    this.onVerifySuccess,
    this.onResendCode,
  });

  /// Called after OTP verification succeeds.
  ///
  /// When `null`, navigates to [ResetPasswordScreen] by default.
  final VoidCallback? onVerifySuccess;

  /// Called when the user taps "Resend Code".
  ///
  /// When `null`, the button does nothing.
  final VoidCallback? onResendCode;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _formKey = GlobalKey<FormState>();
  String _code = '';
  bool _isLoading = false;

  void _onVerify() {
    if (_code.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the complete code')),
      );
      return;
    }

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onVerifySuccess != null) {
        widget.onVerifySuccess!();
      } else {
        Navigator.of(context).pushReplacement(
          AppPageTransition.slideUp(const ResetPasswordScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: AuthCard(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(
                title: 'Verify Code',
                subtitle: 'Enter the 4-digit code sent to your email',
              ),
              const SizedBox(height: AppSpacing.xxl),
              OtpField(
                onChanged: (code) => _code = code,
                onCompleted: (_) {},
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: 'Verify Code',
                isLoading: _isLoading,
                onPressed: _onVerify,
              ),
              const SizedBox(height: AppSpacing.md),
              TextButton(
                onPressed: widget.onResendCode ?? () {},
                child: const Text('Resend Code'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
