// Screenshot generator for marketing assets
// Run: flutter test tools/generate_screenshots_test.dart
// Generates PNG screenshots of all screens into marketing/final/

import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:modern_auth_ui_kit/screens/login/login_screen.dart';
import 'package:modern_auth_ui_kit/screens/register/register_screen.dart';
import 'package:modern_auth_ui_kit/screens/forgot_password/forgot_password_screen.dart';
import 'package:modern_auth_ui_kit/screens/otp/otp_screen.dart';
import 'package:modern_auth_ui_kit/screens/reset_password/reset_password_screen.dart';
import 'package:modern_auth_ui_kit/screens/phone_auth/phone_auth_screen.dart';
import 'package:modern_auth_ui_kit/screens/email_verification/email_verification_screen.dart';
import 'package:modern_auth_ui_kit/core/theme/app_theme.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_scaffold.dart';
import 'package:modern_auth_ui_kit/widgets/cards/auth_card.dart';
import 'package:modern_auth_ui_kit/widgets/common/auth_header.dart';
import 'package:modern_auth_ui_kit/widgets/text_fields/app_text_field.dart';
import 'package:modern_auth_ui_kit/widgets/text_fields/app_password_field.dart';
import 'package:modern_auth_ui_kit/widgets/buttons/primary_button.dart';
import 'package:modern_auth_ui_kit/widgets/buttons/loading_button.dart';
import 'package:modern_auth_ui_kit/widgets/social/social_button.dart';
import 'package:modern_auth_ui_kit/widgets/social/biometric_auth_button.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/password_strength.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/app_toast.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/shimmer.dart';
import 'package:modern_auth_ui_kit/widgets/inputs/otp_field.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_divider.dart';
import 'package:modern_auth_ui_kit/widgets/auth/auth_footer.dart';
import 'package:modern_auth_ui_kit/widgets/common/app_logo.dart';
import 'package:modern_auth_ui_kit/widgets/common/dark_mode_toggle.dart';
import 'package:modern_auth_ui_kit/widgets/feedback/loading_overlay.dart';

const _outputDir = 'marketing/final/screenshots';

Future<void> _saveImage(WidgetTester tester, GlobalKey key, String filename, {int scale = 1}) async {
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: scale.toDouble());
  // Use runAsync to allow real I/O without blocking the test frame scheduler
  await tester.runAsync(() async {
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData != null) {
      final file = File('$_outputDir/$filename');
      await file.writeAsBytes(byteData.buffer.asUint8List());
    }
  });
}

Future<void> _savePng(WidgetTester tester, GlobalKey key, String filename) => _saveImage(tester, key, filename, scale: 2);

Widget _lightApp(Widget home) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: AppTheme.light,
  home: home,
);

Widget _darkApp(Widget home) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: AppTheme.dark,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.dark,
  home: home,
);

Widget _wrap(GlobalKey key, Widget child) => RepaintBoundary(key: key, child: child);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final emailCtrl = TextEditingController(text: 'user@example.com');
  final passCtrl = TextEditingController(text: 'MySecureP@ss1');
  final nameCtrl = TextEditingController(text: 'Jane Doe');
  // phone controller handled within PhoneAuthScreen

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    Directory(_outputDir).createSync(recursive: true);
  });

  testWidgets('01_login_light', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(LoginScreen(
      emailController: emailCtrl,
      passwordController: passCtrl,
      rememberMe: true,
    ))));
    await tester.pump();
    await _savePng(tester, key, '01_login_light.png');
  });

  testWidgets('02_login_dark', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _darkApp(LoginScreen(
      emailController: emailCtrl,
      passwordController: passCtrl,
      rememberMe: true,
    ))));
    await tester.pump();
    await _savePng(tester, key, '02_login_dark.png');
  });

  testWidgets('03_register', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(RegisterScreen(
      nameController: nameCtrl,
      emailController: emailCtrl,
      passwordController: passCtrl,
    ))));
    await tester.pump();
    await _savePng(tester, key, '03_register.png');
  });

  testWidgets('04_forgot_password', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(ForgotPasswordScreen(
      emailController: emailCtrl,
    ))));
    await tester.pump();
    await _savePng(tester, key, '04_forgot_password.png');
  });

  testWidgets('05_otp', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(const OtpScreen())));
    await tester.pump();
    await _savePng(tester, key, '05_otp.png');
  });

  testWidgets('06_phone_auth', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(const PhoneAuthScreen())));
    await tester.pump();
    await _savePng(tester, key, '06_phone_auth.png');
  });

  testWidgets('07_email_verification', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    await tester.pumpWidget(_wrap(key, _lightApp(
      EmailVerificationScreen(email: 'user@example.com'),
    )));
    await tester.pump();
    await _savePng(tester, key, '07_email_verification.png');
  });

  testWidgets('08_components', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(432, 960));

    await tester.pumpWidget(_wrap(key, _lightApp(Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _sectionTitle('Buttons'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            SizedBox(width: 180, child: PrimaryButton(text: 'Primary', onPressed: () {})),
            SizedBox(width: 180, child: LoadingButton(text: 'Loading', isLoading: true, onPressed: null)),
            SizedBox(width: 180, child: SocialButton(text: 'Google', onPressed: null)),
            SizedBox(width: 180, child: BiometricAuthButton(onAuthenticated: () {})),
          ]),
          const SizedBox(height: 16),
          _sectionTitle('Input Fields'),
          const SizedBox(height: 8),
          SizedBox(
            width: 380,
            child: Column(children: [
              AppTextField(controller: TextEditingController(text: 'user@example.com'), label: 'Email', hintText: 'Enter email'),
              const SizedBox(height: 8),
              AppPasswordField(controller: TextEditingController(text: 'password'), label: 'Password', hintText: 'Enter password'),
            ]),
          ),
          const SizedBox(height: 16),
          _sectionTitle('OTP & Strength'),
          const SizedBox(height: 8),
          const OtpField(),
          const SizedBox(height: 8),
          PasswordStrengthIndicator(controller: TextEditingController(text: 'Str0ng!Pass#')),
          const SizedBox(height: 16),
          _sectionTitle('Auth Components'),
          const SizedBox(height: 8),
          const AuthDivider(),
          const SizedBox(height: 8),
          AuthFooter(text: 'Have an account?', actionText: 'Sign In', onPressed: null),
          const SizedBox(height: 8),
          DarkModeToggle(onChanged: (_) {}),
          const SizedBox(height: 8),
          SizedBox(height: 60, child: ShimmerLayout()),
          const SizedBox(height: 8),
          AppLogo(),
        ]),
      ),
    ))));
    await tester.pump();
    await _savePng(tester, key, '08_components.png');
  });

  testWidgets('09_tablet', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(600, 800));
    await tester.pumpWidget(_wrap(key, _lightApp(
      Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: Center(
          child: SizedBox(width: 340, child: AuthCard(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const AuthHeader(title: 'Welcome Back', subtitle: 'Sign in to your account'),
              const SizedBox(height: 24),
              AppTextField(controller: emailCtrl, label: 'Email', hintText: 'Enter email'),
              const SizedBox(height: 16),
              AppPasswordField(controller: passCtrl, label: 'Password', hintText: 'Enter password'),
              const SizedBox(height: 24),
              PrimaryButton(text: 'Sign In', onPressed: () {}),
            ]),
          )),
        ),
      ),
    )));
    await tester.pump();
    await _savePng(tester, key, '09_tablet.png');
  });

  testWidgets('10_desktop', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(960, 540));
    await tester.pumpWidget(_wrap(key, _lightApp(
      Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B0B1E), Color(0xFF1A1A4E), Color(0xFF4F46E5)],
          ),
        ),
        child: Center(
          child: SizedBox(width: 340, child: AuthCard(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const AuthHeader(title: 'Welcome Back', subtitle: 'Sign in to your account'),
              const SizedBox(height: 24),
              AppTextField(controller: emailCtrl, label: 'Email', hintText: 'Enter email'),
              const SizedBox(height: 16),
              AppPasswordField(controller: passCtrl, label: 'Password', hintText: 'Enter password'),
              const SizedBox(height: 24),
              PrimaryButton(text: 'Sign In', onPressed: () {}),
              const SizedBox(height: 16),
              const AuthDivider(),
              const SizedBox(height: 12),
              Wrap(spacing: 8, children: [
                SizedBox(width: 100, child: SocialButton(text: 'Google', onPressed: null)),
                SizedBox(width: 100, child: SocialButton(text: 'GitHub', onPressed: null)),
              ]),
            ]),
          )),
        ),
      ),
    )));
    await tester.pump();
    await _savePng(tester, key, '10_desktop.png');
  });
}

Widget _sectionTitle(String text) => Padding(
  padding: const EdgeInsets.only(bottom: 4),
  child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF64748B), letterSpacing: 1)),
);
