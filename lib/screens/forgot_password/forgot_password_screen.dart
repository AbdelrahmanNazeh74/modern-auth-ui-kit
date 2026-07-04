import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../../widgets/text_fields/app_text_field.dart';
import '../otp/otp_screen.dart';

/// Forgot-password screen with email input that navigates to [OtpScreen].
///
/// Displays an email [AppTextField], a "Send Reset Code" [PrimaryButton],
/// and a "Back to Login" link. Simulates sending a reset code with a
/// delayed transition to the OTP verification step.
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   AppPageTransition.fade(const ForgotPasswordScreen()),
/// );
/// ```
/// {@end-tool}
class ForgotPasswordScreen extends StatefulWidget {
  /// Creates a [ForgotPasswordScreen].
  ///
  /// The optional callbacks let you integrate the screen into your own
  /// navigation and state management without forking the widget.
  /// Pass an optional [emailController] to pre-fill the email field.
  const ForgotPasswordScreen({
    super.key,
    this.emailController,
    this.onSendCodeSuccess,
    this.onNavigateBack,
  });

  /// Optional external controller for the email field.
  final TextEditingController? emailController;

  /// Called after the reset code is sent successfully.
  ///
  /// When `null`, navigates to [OtpScreen] by default.
  final VoidCallback? onSendCodeSuccess;

  /// Called when the user taps "Back to Login".
  ///
  /// When `null`, pops the screen by default.
  final VoidCallback? onNavigateBack;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final emailFocus = FocusNode();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _emailController = widget.emailController ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.emailController == null) _emailController.dispose();
    emailFocus.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onSendCodeSuccess != null) {
        widget.onSendCodeSuccess!();
      } else {
        Navigator.of(context).push(
          AppPageTransition.slideUp(const OtpScreen()),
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
                title: 'Forgot Password',
                subtitle: "Enter your email and we'll send you a reset code",
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppTextField(
                controller: _emailController,
                label: 'Email',
                hintText: 'Enter your email',
                prefixIcon: LucideIcons.mail,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                focusNode: emailFocus,
                autofillHints: const [AutofillHints.email],
                onFieldSubmitted: (_) => _onSubmit(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: 'Send Reset Code',
                isLoading: _isLoading,
                onPressed: _onSubmit,
              ),
              const SizedBox(height: AppSpacing.md),
              TextButton(
                onPressed: widget.onNavigateBack ?? () =>
                  Navigator.of(context).pop(),
                child: const Text('Back to Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
