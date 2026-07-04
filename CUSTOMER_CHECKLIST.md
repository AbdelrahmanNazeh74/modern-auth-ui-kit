# Customer Checklist

**Integrate Modern Auth UI Kit into Your Project in Under 10 Minutes**

> Last updated: July 4, 2026

---

## Introduction

This checklist walks you through integrating Modern Auth UI Kit into an existing Flutter project. Follow these steps in order, and you'll have a working authentication UI in under 10 minutes.

**Prerequisites:**
- Existing Flutter project (Flutter 3.29+ / Dart 3.10+)
- Purchase/download of Modern Auth UI Kit v1.0.0
- Terminal / command line access

**Estimated total time:** 8–10 minutes

---

## Step 1: Copy Files (2 minutes)

```bash
# Copy the lib/ directory into your project
cp -r lib/ your_project/lib/vendor/modern_auth_ui_kit/

# Copy the assets/ directory
cp -r assets/ your_project/assets/
```

**Alternatively**, if you have the release ZIP:

```bash
unzip ModernFlutterAuthUIKit_v1.0.0_release.zip -d your_project/
```

- [ ] `lib/` copied to project
- [ ] `assets/` copied to project
- [ ] Directory structure verified

---

## Step 2: Add Dependencies (1 minute)

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  google_fonts: ^6.3.0
  lucide_icons_flutter: ^3.0.8
  flutter_animate: ^4.5.2
  flutter_svg: ^2.0.10+1

flutter:
  assets:
    - assets/icons/social/
    - assets/images/
```

Then run:

```bash
flutter pub get
```

- [ ] Dependencies added to `pubspec.yaml`
- [ ] Assets registered in `pubspec.yaml`
- [ ] `flutter pub get` completed without errors

---

## Step 3: Configure Theme (1 minute)

In your `main.dart`, import and apply the kit's theme:

```dart
import 'package:modern_auth_ui_kit/modern_auth_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      // ... your existing config
    );
  }
}
```

- [ ] Theme files imported
- [ ] `AppTheme.light` set as default theme
- [ ] `AppTheme.dark` set as dark theme
- [ ] `ThemeMode.system` configured

**Optional:** Customize the seed color:

```dart
theme: AppTheme.custom(seedColor: const Color(0xFF059669)),
```

---

## Step 4: Add a Login Screen (2 minutes)

Navigate to `LoginScreen` from any part of your app:

```dart
import 'package:modern_auth_ui_kit/modern_auth_ui_kit.dart';

// Navigate to login
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => LoginScreen(
      onSignUp: () => Navigator.push(context, /* RegisterScreen */),
      onForgotPassword: () => Navigator.push(context, /* ForgotPasswordScreen */),
      onSocialLogin: (provider) {
        // Handle Google, Apple, or GitHub login
      },
      onSuccess: (email, password) {
        Navigator.pushReplacementNamed(context, '/home');
      },
    ),
  ),
);
```

- [ ] `LoginScreen` imported and navigable
- [ ] `onSignUp` callback wired
- [ ] `onForgotPassword` callback wired
- [ ] `onSocialLogin` callback wired
- [ ] `onSuccess` callback wired

---

## Step 5: Add More Screens (2 minutes)

Follow the same pattern for additional screens:

```dart
// Register screen
RegisterScreen(
  onSignIn: () => Navigator.pop(context),
  onSocialSignUp: (provider) { /* handle */ },
  onSuccess: (name, email, password) { /* navigate to home */ },
);

// Forgot Password screen
ForgotPasswordScreen(
  onBackToLogin: () => Navigator.pop(context),
  onSendResetLink: (email) { /* API call */ },
);

// OTP screen
OtpScreen(
  onResend: () { /* resend code */ },
  onVerify: (code) { /* verify code */ },
  onBack: () => Navigator.pop(context),
);

// Phone Auth screen
PhoneAuthScreen(
  onSendCode: (phone) { /* send SMS */ },
  onBack: () => Navigator.pop(context),
);
```

- [ ] Register screen wired
- [ ] Forgot Password screen wired
- [ ] OTP verification screen wired
- [ ] Phone Auth screen wired (optional)
- [ ] Email Verification screen wired (optional)
- [ ] Onboarding screen wired (optional)
- [ ] Reset Password screen wired (optional)

---

## Step 6: Run & Verify (1 minute)

```bash
flutter run
```

- [ ] App compiles without errors
- [ ] Login screen renders correctly
- [ ] Light/dark mode toggles work
- [ ] Text fields accept input
- [ ] Social login buttons display icons
- [ ] Responsive layout works (resize window for web/desktop)
- [ ] No overflow or layout issues

---

## Step 7: Customize (Optional — 1+ minute)

### Change the brand color

```dart
// lib/core/design/app_colors.dart
class AppColors {
  static const seed = Color(0xFF4F46E5); // Change to your brand color
}
```

### Add localization

```dart
// Extend AppLocalizations with your locale
class AppLocalizationsDE extends AppLocalizations {
  // Override all 80+ keys with German translations
}
```

### Add a new screen

```dart
AuthScaffold(
  child: AuthCard(
    child: Form(
      child: Column(
        children: [
          AuthHeader(title: 'Custom Screen'),
          AppTextField(/* ... */),
          PrimaryButton(text: 'Submit', onPressed: () {}),
        ],
      ),
    ),
  ),
);
```

- [ ] Brand color customized (if desired)
- [ ] Additional locales added (if needed)
- [ ] Custom screens built (if needed)

---

## Integration Complete

**You now have a production-ready authentication UI in your Flutter app.**

### What you got in 10 minutes:

- 8 complete authentication screens
- 20+ reusable widgets
- Material 3 light and dark themes
- Responsive layout for all platforms
- 5 social login providers with official brand SVGs
- English and Spanish localization
- Full form validation
- Accessibility support
- 38 pre-written widget tests

### Additional Resources

| Resource | Link |
|----------|------|
| Full README | [README.md](README.md) |
| FAQs | [FAQ.md](FAQ.md) |
| Product Comparison | [PRODUCT_COMPARISON.md](PRODUCT_COMPARISON.md) |
| Release Notes | [RELEASE_NOTES_v1.0.0.md](RELEASE_NOTES_v1.0.0.md) |
| Support | [SUPPORT.md](SUPPORT.md) |
| Roadmap | [ROADMAP.md](ROADMAP.md) |

---

<p align="center">
  <strong>Need help?</strong> See <a href="SUPPORT.md">Support</a> or check the <a href="FAQ.md">FAQ</a>.
  <br/>
  <em>Happy building!</em>
</p>
