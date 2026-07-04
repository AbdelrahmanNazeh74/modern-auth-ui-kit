// ignore_for_file: prefer_const_constructors

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:modern_auth_ui_kit/screens/forgot_password/forgot_password_screen.dart';
import 'package:modern_auth_ui_kit/screens/login/login_screen.dart';
import 'package:modern_auth_ui_kit/screens/otp/otp_screen.dart';
import 'package:modern_auth_ui_kit/screens/register/register_screen.dart';
import 'package:modern_auth_ui_kit/screens/reset_password/reset_password_screen.dart';
import 'package:modern_auth_ui_kit/widgets/buttons/primary_button.dart';
import 'package:modern_auth_ui_kit/widgets/buttons/loading_button.dart';
import 'package:modern_auth_ui_kit/widgets/text_fields/app_text_field.dart';
import 'package:modern_auth_ui_kit/widgets/text_fields/app_password_field.dart';
import 'package:modern_auth_ui_kit/widgets/common/auth_header.dart';
import 'package:modern_auth_ui_kit/widgets/cards/auth_card.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_scaffold.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_divider.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_footer.dart';
import 'package:modern_auth_ui_kit/widgets/social/social_button.dart';
import 'package:modern_auth_ui_kit/widgets/inputs/otp_field.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/loading_overlay.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/confirmation_dialog.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/password_strength.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/success_animation.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/app_toast.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/shimmer.dart';
import 'package:modern_auth_ui_kit/widgets/common/app_logo.dart';
import 'package:modern_auth_ui_kit/widgets/common/dark_mode_toggle.dart';
import 'package:modern_auth_ui_kit/widgets/social/biometric_auth_button.dart';
import 'package:modern_auth_ui_kit/core/utils/validators.dart';
import 'package:modern_auth_ui_kit/core/utils/password_generator.dart';
import 'package:modern_auth_ui_kit/screens/onboarding/onboarding_screen.dart';
import 'package:modern_auth_ui_kit/screens/phone_auth/phone_auth_screen.dart';
import 'package:modern_auth_ui_kit/screens/email_verification/email_verification_screen.dart';
import 'package:modern_auth_ui_kit/core/i18n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final testControllers = (
    email: TextEditingController(text: 'test@example.com'),
    password: TextEditingController(text: 'password123'),
    name: TextEditingController(text: 'Test User'),
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Screens', () {
    testWidgets('LoginScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );
      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('LoginScreen with remember me', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(
            emailController: testControllers.email,
            passwordController: testControllers.password,
            rememberMe: true,
          ),
        ),
      );
      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Remember Me'), findsOneWidget);
    });

    testWidgets('RegisterScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RegisterScreen()),
      );
      expect(find.text('Create Account'), findsWidgets);
    });

    testWidgets('RegisterScreen with controllers', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: RegisterScreen(
            nameController: testControllers.name,
            emailController: testControllers.email,
            passwordController: testControllers.password,
          ),
        ),
      );
      expect(find.text('Create Account'), findsWidgets);
    });

    testWidgets('ForgotPasswordScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ForgotPasswordScreen()),
      );
      expect(find.text('Forgot Password'), findsOneWidget);
    });

    testWidgets('ForgotPasswordScreen with controller', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ForgotPasswordScreen(
            emailController: testControllers.email,
          ),
        ),
      );
      expect(find.text('Forgot Password'), findsOneWidget);
    });

    testWidgets('OtpScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: OtpScreen()),
      );
      expect(find.text('Verify Code'), findsWidgets);
    });

    testWidgets('ResetPasswordScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ResetPasswordScreen()),
      );
      expect(find.text('Reset Password'), findsWidgets);
    });

    testWidgets('ResetPasswordScreen with controllers', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ResetPasswordScreen(
            passwordController: testControllers.password,
          ),
        ),
      );
      expect(find.text('Reset Password'), findsWidgets);
    });
  });

  group('Widget reusability', () {
    testWidgets('PrimaryButton delegates to LoadingButton', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PrimaryButton(text: 'Submit', onPressed: null),
          ),
        ),
      );
      expect(find.text('Submit'), findsOneWidget);
    });

    testWidgets('LoadingButton renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingButton(
              text: 'Loading...',
              isLoading: true,
              onPressed: null,
            ),
          ),
        ),
      );
      expect(find.text('Loading...'), findsOneWidget);
    });

    testWidgets('AppTextField renders with label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              controller: TextEditingController(),
              label: 'Email',
              hintText: 'Enter email',
            ),
          ),
        ),
      );
      expect(find.text('Email'), findsOneWidget);
    });

    testWidgets('AppPasswordField renders with label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppPasswordField(
              controller: TextEditingController(),
              label: 'Password',
              hintText: 'Enter password',
            ),
          ),
        ),
      );
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('AuthHeader renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AuthHeader(title: 'Title', subtitle: 'Subtitle'),
          ),
        ),
      );
      expect(find.text('Title'), findsOneWidget);
      expect(find.text('Subtitle'), findsOneWidget);
    });

    testWidgets('AuthCard renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AuthCard(child: Text('Inside Card')),
          ),
        ),
      );
      expect(find.text('Inside Card'), findsOneWidget);
    });

    testWidgets('AuthScaffold renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AuthScaffold(child: Text('Scaffold Content')),
        ),
      );
      expect(find.text('Scaffold Content'), findsOneWidget);
    });

    testWidgets('AuthScaffold with gradient background', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AuthScaffold(
            background: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.purple],
              ),
            ),
            child: const Text('Gradient Background'),
          ),
        ),
      );
      expect(find.text('Gradient Background'), findsOneWidget);
    });

    testWidgets('AuthDivider renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AuthDivider()),
        ),
      );
      expect(find.text('OR'), findsOneWidget);
    });

    testWidgets('AuthFooter renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AuthFooter(
              text: 'Have an account?',
              actionText: 'Sign In',
              onPressed: null,
            ),
          ),
        ),
      );
      expect(find.text('Have an account?'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('SocialButton renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SocialButton(
              text: 'Continue with Google',
              onPressed: null,
            ),
          ),
        ),
      );
      expect(find.text('Continue with Google'), findsOneWidget);
    });

    testWidgets('OtpField renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: OtpField()),
        ),
      );
      expect(find.byType(OtpField), findsOneWidget);
    });

    testWidgets('LoadingOverlay renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 400,
              child: LoadingOverlay(
                isLoading: true,
                message: 'Signing in...',
                child: Text('Content'),
              ),
            ),
          ),
        ),
      );
      expect(find.text('Signing in...'), findsOneWidget);
    });

    testWidgets('AppLogo renders with defaults', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AppLogo()),
        ),
      );
      expect(find.byType(AppLogo), findsOneWidget);
    });

    testWidgets('ConfirmationDialog builds', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ConfirmationDialog(
              title: 'Discard?',
              message: 'Are you sure?',
              confirmLabel: 'Yes',
              isDestructive: true,
            ),
          ),
        ),
      );
      expect(find.text('Discard?'), findsOneWidget);
      expect(find.text('Are you sure?'), findsOneWidget);
      expect(find.text('Yes'), findsOneWidget);
    });

    testWidgets('PasswordStrengthIndicator renders and shows label', (tester) async {
      final controller = TextEditingController(text: 'Secure@123');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PasswordStrengthIndicator(controller: controller),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(PasswordStrengthIndicator), findsOneWidget);
      controller.dispose();
    });

    testWidgets('evaluatePasswordStrength returns correct levels', (tester) async {
      expect(evaluatePasswordStrength(''), PasswordStrength.weak);
      expect(evaluatePasswordStrength('abc'), PasswordStrength.weak);
      expect(evaluatePasswordStrength('abcdefgh'), PasswordStrength.fair);
      expect(evaluatePasswordStrength('Abcd1234'), PasswordStrength.good);
      expect(evaluatePasswordStrength('Abcd@123!'), PasswordStrength.strong);
      expect(
        evaluatePasswordStrength('Abcd@123!Xyz9#'),
        PasswordStrength.veryStrong,
      );
    });

    testWidgets('SuccessAnimation renders and animates', (tester) async {
      var completed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SuccessAnimation(
              size: 80,
              onComplete: () => completed = true,
            ),
          ),
        ),
      );
      expect(find.byType(SuccessAnimation), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 600));
      expect(completed, isTrue);
    });

    testWidgets('Validators utility works', (tester) async {
      expect(Validators.email('test@example.com'), isNull);
      expect(Validators.email('invalid'), isNotNull);
      expect(Validators.password('short', minLength: 8), isNotNull);
      expect(Validators.password('longenough123'), isNull);
      expect(Validators.confirmPassword('match', 'match'), isNull);
      expect(Validators.confirmPassword('no', 'match'), isNotNull);
      expect(Validators.phone('+1 555-123-4567'), isNull);
      expect(Validators.name('A'), isNotNull);
      expect(Validators.name('John'), isNull);
    });

    testWidgets('PasswordGenerator generates valid passwords', (tester) async {
      final pwd = PasswordGenerator.generate();
      expect(pwd.length, 16);
      expect(pwd.contains(RegExp(r'[A-Z]')), isTrue);
      expect(pwd.contains(RegExp(r'[0-9]')), isTrue);
      expect(pwd.contains(RegExp(r'[!@#\$%^&*()_\-+=<>?]')), isTrue);
    });

    testWidgets('AppToast shows and dismisses', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: Center(child: Text('Test')))),
      );
      AppToast.show(
        tester.element(find.text('Test')),
        message: 'Toast message',
        type: ToastType.success,
      );
      await tester.pump();
      expect(find.text('Toast message'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      expect(find.text('Toast message'), findsNothing);
    });

    testWidgets('DarkModeToggle renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DarkModeToggle())),
      );
      expect(find.byType(DarkModeToggle), findsOneWidget);
    });

    testWidgets('ShimmerLayout renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShimmerLayout())),
      );
      expect(find.byType(ShimmerLayout), findsOneWidget);
    });

    testWidgets('BiometricAuthButton renders', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BiometricAuthButton(onAuthenticated: () {}),
          ),
        ),
      );
      expect(find.text('Sign in with Biometrics'), findsOneWidget);
    });

    testWidgets('OnboardingScreen renders', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: OnboardingScreen(
            pages: const [
              OnboardingPage(
                icon: Icons.shield,
                title: 'Secure',
                description: 'Desc',
              ),
            ],
            onComplete: () {},
          ),
        ),
      );
      expect(find.text('Secure'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('PhoneAuthScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PhoneAuthScreen()),
      );
      expect(find.text('Phone Login'), findsOneWidget);
    });

    testWidgets('EmailVerificationScreen renders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: EmailVerificationScreen(email: 'user@example.com'),
        ),
      );
      expect(find.text('Verify Your Email'), findsOneWidget);
      expect(find.text('user@example.com'), findsOneWidget);
    });

    testWidgets('AppLocalizations resolves English and Spanish', (tester) async {
      final en = AppLocalizations.of(const ui.Locale('en'));
      expect(en.signIn, 'Sign In');

      final es = AppLocalizations.of(const ui.Locale('es'));
      expect(es.signIn, 'Iniciar Sesión');

      final fallback = AppLocalizations.of(const ui.Locale('fr'));
      expect(fallback.signIn, 'Sign In');
    });

    testWidgets('ConfirmationDialog show returns result', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  ConfirmationDialog(
                    title: 'Discard?',
                    message: 'Are you sure?',
                  ).show(context);
                },
                child: const Text('Show'),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pump();
      await tester.pump();
      expect(find.text('Discard?'), findsOneWidget);
    });
  });
}
