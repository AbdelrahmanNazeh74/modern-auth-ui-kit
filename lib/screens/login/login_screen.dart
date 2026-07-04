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
import '../forgot_password/forgot_password_screen.dart';
import '../register/register_screen.dart';

/// Email/password login screen with forgot-password link, social auth, and
/// navigation to registration.
///
/// Displays a form with email and password fields, a "Forgot Password?" link,
/// a "Sign In" [PrimaryButton], an [AuthDivider], a [SocialButton] for
/// Google, and an [AuthFooter] linking to the [RegisterScreen].
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (_) => const LoginScreen()),
/// );
/// ```
/// {@end-tool}
class LoginScreen extends StatefulWidget {
  /// Creates a [LoginScreen].
  ///
  /// The optional callbacks let you integrate the screen into your own
  /// navigation and state management without forking the widget.
  /// Pass optional [emailController] or [passwordController] to pre-fill values.
  /// Set [rememberMe] to `true` to check the "Remember Me" box by default.
  const LoginScreen({
    super.key,
    this.emailController,
    this.passwordController,
    this.rememberMe = false,
    this.onRememberMeChanged,
    this.onLoginSuccess,
    this.onNavigateToRegister,
    this.onNavigateToForgotPassword,
  });

  /// Optional external controller for the email field.
  ///
  /// When provided, the caller owns its lifecycle. When `null`, the screen
  /// creates and manages one internally.
  final TextEditingController? emailController;

  /// Optional external controller for the password field.
  ///
  /// When provided, the caller owns its lifecycle. When `null`, the screen
  /// creates and manages one internally.
  final TextEditingController? passwordController;

  /// The initial value for the "Remember Me" checkbox.
  ///
  /// Defaults to `false`.
  final bool rememberMe;

  /// Called when the "Remember Me" checkbox is toggled.
  ///
  /// Receives the new value (`true` when checked).
  final ValueChanged<bool>? onRememberMeChanged;

  /// Called after a successful login attempt.
  ///
  /// When `null`, a snackbar is shown instead.
  final VoidCallback? onLoginSuccess;

  /// Called when the user taps the "Sign Up" footer link.
  ///
  /// When `null`, navigates to [RegisterScreen] by default.
  final VoidCallback? onNavigateToRegister;

  /// Called when the user taps "Forgot Password?".
  ///
  /// When `null`, navigates to [ForgotPasswordScreen] by default.
  final VoidCallback? onNavigateToForgotPassword;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  bool _isLoading = false;
  late bool _rememberMe;

  @override
  void initState() {
    super.initState();
    _emailController = widget.emailController ?? TextEditingController();
    _passwordController = widget.passwordController ?? TextEditingController();
    _rememberMe = widget.rememberMe;
  }

  @override
  void dispose() {
    if (widget.emailController == null) _emailController.dispose();
    if (widget.passwordController == null) _passwordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onLoginSuccess != null) {
        widget.onLoginSuccess!();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Signed in successfully')),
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
                title: 'Welcome Back',
                subtitle: 'Sign in to continue',
              ),
              const SizedBox(height: AppSpacing.xxl),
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
                hintText: 'Enter your password',
                textInputAction: TextInputAction.done,
                focusNode: passwordFocus,
                autofillHints: const [AutofillHints.password],
                onFieldSubmitted: (_) => _onLogin(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  SizedBox(
                    height: 32,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(4),
                      onTap: () {
                        setState(() {
                          _rememberMe = !_rememberMe;
                        });
                        widget.onRememberMeChanged?.call(_rememberMe);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value ?? false;
                              });
                              widget.onRememberMeChanged?.call(_rememberMe);
                            },
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                          Text(
                            'Remember Me',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: widget.onNavigateToForgotPassword ?? () =>
                    Navigator.of(context).push(
                      AppPageTransition.fade(const ForgotPasswordScreen()),
                    ),
                  child: const Text('Forgot Password?'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                text: 'Sign In',
                isLoading: _isLoading,
                onPressed: _onLogin,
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
                text: "Don't have an account?",
                actionText: 'Sign Up',
                onPressed: widget.onNavigateToRegister ?? () =>
                  Navigator.of(context).push(
                    AppPageTransition.slideUp(const RegisterScreen()),
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
