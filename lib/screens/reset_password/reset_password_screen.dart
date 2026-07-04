import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../../widgets/text_fields/app_password_field.dart';
import '../login/login_screen.dart';

/// Password reset screen with new-password and confirm-password fields.
///
/// Displays two [AppPasswordField]s (new password + confirm) with match
/// validation. On success, resets the navigation stack and returns to
/// the [LoginScreen].
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   AppPageTransition.slideUp(const ResetPasswordScreen()),
/// );
/// ```
/// {@end-tool}
class ResetPasswordScreen extends StatefulWidget {
  /// Creates a [ResetPasswordScreen].
  ///
  /// The optional callbacks let you integrate the screen into your own
  /// navigation and state management without forking the widget.
  /// Pass optional controllers to pre-fill values.
  const ResetPasswordScreen({
    super.key,
    this.passwordController,
    this.confirmController,
    this.onResetSuccess,
  });

  /// Optional external controller for the new password field.
  final TextEditingController? passwordController;

  /// Optional external controller for the confirm password field.
  final TextEditingController? confirmController;

  /// Called after the password is reset successfully.
  ///
  /// When `null`, navigates to [LoginScreen] by default.
  final VoidCallback? onResetSuccess;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmController;
  final passwordFocus = FocusNode();
  final confirmFocus = FocusNode();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _passwordController = widget.passwordController ?? TextEditingController();
    _confirmController = widget.confirmController ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.passwordController == null) _passwordController.dispose();
    if (widget.confirmController == null) _confirmController.dispose();
    passwordFocus.dispose();
    confirmFocus.dispose();
    super.dispose();
  }

  void _onReset() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onResetSuccess != null) {
        widget.onResetSuccess!();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset successfully')),
        );
        Navigator.of(context).pushAndRemoveUntil(
          AppPageTransition.fade(const LoginScreen()),
          (route) => false,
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
                title: 'Reset Password',
                subtitle: 'Enter your new password',
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppPasswordField(
                controller: _passwordController,
                label: 'New Password',
                hintText: 'Enter new password',
                textInputAction: TextInputAction.next,
                focusNode: passwordFocus,
                nextFocusNode: confirmFocus,
                autofillHints: const [AutofillHints.newPassword],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppPasswordField(
                controller: _confirmController,
                label: 'Confirm Password',
                hintText: 'Re-enter new password',
                textInputAction: TextInputAction.done,
                focusNode: confirmFocus,
                onFieldSubmitted: (_) => _onReset(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value != _passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: 'Reset Password',
                isLoading: _isLoading,
                onPressed: _onReset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
