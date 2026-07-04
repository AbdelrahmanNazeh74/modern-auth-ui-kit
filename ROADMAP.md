# Roadmap

## v1.0.0 — Current Release

### Core Screens
- [x] Login screen with email/password + social login buttons
- [x] Register screen with name, email, password, and social sign-up
- [x] Forgot Password screen with email submission
- [x] OTP Verification screen with 4-digit code, paste detection, auto-advance
- [x] Reset Password screen with password confirmation and match validation

### Premium Screens (v1.0.x)
- [x] Onboarding carousel with skip/next/get-started flow
- [x] Phone authentication with country code picker
- [x] Email verification ("check your inbox") screen

### Design & Theming
- [x] Material 3 light/dark color schemes
- [x] Design token system (spacing, radius, dimensions, shadows, typography)
- [x] Responsive layout (mobile, tablet, desktop, web)
- [x] Custom theme builder (`AppTheme.custom()`)
- [x] Gradient / image backgrounds on `AuthScaffold`

### Widgets & Components
- [x] PrimaryButton, LoadingButton, SocialButton, BiometricAuthButton
- [x] AppTextField, AppPasswordField, OtpField
- [x] AuthCard, AuthScaffold, AuthHeader, AuthFooter, AuthDivider, AppLogo
- [x] LoadingOverlay, ConfirmationDialog, AppToast
- [x] PasswordStrengthIndicator, SuccessAnimation, ShimmerLayout
- [x] DarkModeToggle, PasswordGenerator
- [x] Brand SVG icons (Google, Apple, GitHub, Facebook, Microsoft)

### Internationalization
- [x] English localization (80+ keys)
- [x] Spanish localization (80+ keys)
- [x] Extensible `AppLocalizations` class for adding locales

### Quality
- [x] Widget smoke tests (38 tests)
- [x] `flutter analyze` — zero issues
- [x] Screen reader / Semantics labels
- [x] `const` constructors, stateless-first architecture

---

## Q3 2026 — v1.1.0

- [ ] **Magic Link / Passwordless** — Email-based magic link sign-in screen
- [ ] **Multi-Factor Auth (MFA)** — TOTP / authenticator app setup and verification screen
- [ ] **Rate-Limit UI** — Cooldown timer + attempt counter for brute-force protection
- [ ] **Integration Tests** — Full auth flow E2E tests across all screens

## Q4 2026 — v1.2.0

- [ ] **reCAPTCHA Widget** — Google reCAPTCHA v3 integration widget
- [ ] **Additional Locales** — French, German, Portuguese, Japanese translations
- [ ] **Accessibility Audit** — WCAG 2.1 AA compliance verification + fixes
- [ ] **Performance Benchmarks** — Frame timing and memory usage CI checks

## Q1 2027 — v2.0.0

- [ ] **Dynamic Forms** — Configurable form builder for custom auth flows
- [ ] **Powered-by Logos** — Pre-built "Powered by [Provider]" badge widgets
- [ ] **Analytics Hooks** — Callback chain for auth funnel analytics
- [ ] **Admin Screens** — User management dashboard widgets (optional add-on)

---

We welcome community input! [Open a discussion](https://github.com/your-username/modern-auth-ui-kit/discussions) to suggest features or vote on existing proposals.
