import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_colors.dart';
import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_divider.dart';
import '../../widgets/auth/auth_footer.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../../widgets/social/social_button.dart';
import '../../widgets/social/social_icons.dart';
import '../../widgets/text_fields/app_password_field.dart';
import '../../widgets/text_fields/app_text_field.dart';
import '../login/login_screen.dart';

/// Registration screen with name, email, password fields, social sign-up,
/// and navigation to login.
///
/// Displays a form with full name, email, and password fields, a
/// "Create Account" [PrimaryButton], an [AuthDivider], a [SocialButton]
/// for Google, and an [AuthFooter] linking back to the [LoginScreen].
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (_) => const RegisterScreen()),
/// );
/// ```
/// {@end-tool}
class RegisterScreen extends StatefulWidget {
  /// Creates a [RegisterScreen].
  ///
  /// The optional callbacks let you integrate the screen into your own
  /// navigation and state management without forking the widget.
  /// Pass optional controllers to pre-fill values.
  const RegisterScreen({
    super.key,
    this.nameController,
    this.emailController,
    this.passwordController,
    this.onRegisterSuccess,
    this.onNavigateToLogin,
  });

  /// Optional external controller for the name field.
  final TextEditingController? nameController;

  /// Optional external controller for the email field.
  final TextEditingController? emailController;

  /// Optional external controller for the password field.
  final TextEditingController? passwordController;

  /// Called after a successful registration.
  ///
  /// When `null`, a snackbar is shown instead.
  final VoidCallback? onRegisterSuccess;

  /// Called when the user taps the "Sign In" footer link.
  ///
  /// When `null`, navigates to [LoginScreen] by default.
  final VoidCallback? onNavigateToLogin;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = widget.nameController ?? TextEditingController();
    _emailController = widget.emailController ?? TextEditingController();
    _passwordController = widget.passwordController ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.nameController == null) _nameController.dispose();
    if (widget.emailController == null) _emailController.dispose();
    if (widget.passwordController == null) _passwordController.dispose();
    nameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void _onRegister() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onRegisterSuccess != null) {
        widget.onRegisterSuccess!();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account created successfully')),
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
                title: 'Create Account',
                subtitle: 'Sign up to get started',
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppTextField(
                controller: _nameController,
                label: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: LucideIcons.user,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                focusNode: nameFocus,
                nextFocusNode: emailFocus,
                autofillHints: const [AutofillHints.name],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _emailController,
                label: 'Email',
                hintText: 'Enter your email',
                prefixIcon: LucideIcons.mail,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                focusNode: emailFocus,
                nextFocusNode: passwordFocus,
                autofillHints: const [AutofillHints.email],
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
              const SizedBox(height: AppSpacing.lg),
              AppPasswordField(
                controller: _passwordController,
                label: 'Password',
                hintText: 'Create a password',
                textInputAction: TextInputAction.done,
                focusNode: passwordFocus,
                autofillHints: const [AutofillHints.newPassword],
                onFieldSubmitted: (_) => _onRegister(),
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
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: 'Create Account',
                isLoading: _isLoading,
                onPressed: _onRegister,
              ),
              const SizedBox(height: AppSpacing.lg),
              const AuthDivider(),
              const SizedBox(height: AppSpacing.lg),
              SocialButton(
                text: 'Continue with Google',
                icon: SocialIcons.google(),
                backgroundColor: AppColors.googleBackground,
                foregroundColor: AppColors.googleForeground,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.sm),
              SocialButton(
                text: 'Continue with Apple',
                icon: SocialIcons.apple(),
                backgroundColor: AppColors.appleBackground,
                foregroundColor: AppColors.appleForeground,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.sm),
              SocialButton(
                text: 'Continue with GitHub',
                icon: SocialIcons.github(),
                backgroundColor: AppColors.githubBackground,
                foregroundColor: AppColors.githubForeground,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.xl),
              AuthFooter(
                text: 'Already have an account?',
                actionText: 'Sign In',
                onPressed: widget.onNavigateToLogin ?? () =>
                  Navigator.of(context).pushReplacement(
                    AppPageTransition.fade(const LoginScreen()),
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
