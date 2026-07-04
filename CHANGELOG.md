# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-07-04

### Added

- **Final marketing assets** — composited cover (1920×1080), thumbnail (600×600), banner (1600×600), and social preview (1200×630) PNGs with real app screenshots, replacing placeholder SVGs
- **Asset inventory** — `marketing/final/` directory with 10 device screenshots and 4 composite marketing images
- **Production release package** — `ModernFlutterAuthUIKit_v1.0.1.zip` with cleaned file tree, forward-slash paths, no dev artifacts
- **Marketplace-ready** — Gumroad, CodeCanyon, and GitHub metadata files, commercial license, and feature comparison documentation

### Changed

- **marketing/** — all 4 placeholder SVGs replaced with final composite PNGs rendered from the actual Flutter app
- **Version** — bumped to `1.0.1` for production release

### Removed

- Placeholder SVG files (`cover.svg`, `thumbnail.svg`, `banner.svg`, `social-preview.svg`)

## [1.0.0] - 2026-07-04

### Added

#### Brand Assets & Social Login
- **Official brand SVGs** — Google, Apple, GitHub, Facebook, Microsoft icons in `assets/icons/social/`
- **SocialIcons helper** — `SocialIcons.google()`, `.apple()`, `.github()`, `.facebook()`, `.microsoft()` returning `SvgPicture` widgets
- **Brand colors** — `AppColors.appleBackground/Foreground`, `.github*`, `.facebook*`, `.microsoft*`
- **Social login on LoginScreen** — Google + Apple + GitHub buttons with brand icons
- **Social login on RegisterScreen** — Google + Apple + GitHub buttons with brand icons
- **Logo SVG** — Brand mark (`assets/images/logo.svg`) with shield + checkmark + "AUTH"

#### Documentation Suite
- **FAQ.md** — 20+ questions covering installation, customization, state management, licensing, support
- **ROADMAP.md** — v1.0.0 current, Q3/Q4 2026, Q1 2027 planned releases
- **SUPPORT.md** — support channels, response times, SLA commitments
- **CODE_OF_CONDUCT.md** — Contributor Covenant v2.1

#### Marketplace Metadata
- Product title, subtitle, short/long descriptions, feature list
- SEO meta title/description, 50 keywords, 20 tags
- Gumroad, CodeCanyon, and GitHub marketplace listing copy

#### Marketing Assets
- `marketing/` folder with cover, banner, thumbnail, social-preview, screenshots, and demo subdirectories
- Specification documents (`.spec.md`) for each marketing asset

### Changed
- **README.md** — Upgraded to commercial quality with badge strip, asset section, updated screen table, and references to new doc files
- **CONTRIBUTING.md** — Added conventional commit table, DCO sign-off, PR checklist
- **pubspec.yaml** — Registered `assets/images/` and `assets/icons/social/`; added `flutter_svg: ^2.0.10+1` dependency
- **Version** — Set to `1.0.0` for initial commercial release

## [1.3.0] - 2026-07-04

### Added

- **PasswordStrengthIndicator** — Real-time animated password strength meter (weak/fair/good/strong/very strong) with `evaluatePasswordStrength()` function
- **AppPasswordField.showStrengthIndicator** — Set to `true` to show strength meter below the password field
- **SuccessAnimation** — Polished animated checkmark on a circular background with `onComplete` callback
- **LoginScreen.rememberMe** / `onRememberMeChanged` — Built-in "Remember Me" checkbox with parent notification
- **AuthScaffold.background** — `Decoration?` parameter for gradient, image, or solid color backgrounds
- Widget smoke tests expanded to 29 tests covering all new features

### Fixed

- `AuthFooter` — `Flexible` wrapping to prevent overflow on narrow screens

## [1.2.0] - 2026-07-04

### Added

- `PrimaryButton` delegates to `LoadingButton` internally (removes duplicated logic)
- `AppPasswordField` delegates to `AppTextField` (cuts from 146-line StatefulWidget to 120-line StatelessWidget)
- `OtpField` extracted from `OtpScreen` — fully reusable standalone widget with paste detection, auto-advance, auto-submit
- `LoadingOverlay` — full-screen loading overlay with optional message and configurable spinner color
- `ConfirmationDialog` — reusable dialog with title/message/actions, returns `Future<bool?>`
- `AppLogo` extensibility: `icon`, `size`, `iconSize`, `iconColor`, `backgroundColor`, `borderRadius`
- `AuthHeader` extensibility: `logo`, `titleStyle`, `subtitleStyle`, spacing overrides
- `AuthCard.padding` parameter (defaults to `EdgeInsets.all(AppSpacing.xl)`)
- `AuthScaffold.horizontalPadding` override + keyboard bottom-inset padding
- `AppTextField.showPasswordIcon` / `hidePasswordIcon` for custom visibility toggle icons
- `AppTheme.custom()` factory accepting `seedColor` + `brightness`
- `AppPageTransition` public builders: `fadeTransition()`, `slideUpTransition()`, `scaleTransition()`
- Barrel export (`lib/modern_auth_ui_kit.dart`) — single import for entire kit
- Screen callbacks on all 5 screens for navigation integration
- Optional controller injection (`TextEditingController?`) on all screens
- `example/` — standalone demo app with custom theme and full navigation flow
- Widget smoke tests — 24 tests covering all screens and key widgets
- `OtpField` customization: `gap`, `fieldSize`, `fieldHeight` parameters

### Changed

- `AppInputTheme`: merged `light()`/`dark()` into single `fromColorScheme()` factory
- `AuthDivider`: changed from `extends AppDivider` to composition (wraps `AppDivider.or()`)
- `LoadingOverlay.spinnerColor`: defaults to `onSurface` instead of `onPrimary` for broader theme compatibility
- `OtpField.layout`: `spaceEvenly` replaced with `SizedBox(8px)` gaps for consistent spacing
- `ConfirmationDialog`: removed `onConfirm`/`onCancel` callbacks; use returned `Future<bool?>` instead
- `Analyzable`: zero issues across main project and example app

### Removed

- `AppOutlinedButton` — use `LoadingButton(variant: ButtonVariant.outlined)` instead
- `lib/app.dart` — merged into `lib/main.dart`
- `docs/demo_gif_checklist.md` (placeholder content)
- `.gitkeep` files from empty asset directories

### Fixed

- Google Fonts runtime fetching crash — removed `allowRuntimeFetching = false` guard
- `AuthFooter` — text + button overflow on narrow screens
- `LoadingOverlay` — column overflow in tight layouts

## [1.1.0] - 2026-07-04

### Added

- Complete Material 3 typography scale (all 14 text styles with letter-spacing)
- Multi-layer box shadow presets (ambient + directional) for premium depth
- `WidgetStateProperty`-based button elevation for interactive feedback
- Visible input field borders with focus, hover, error, and disabled states
- Card, dialog, and snackbar elevation for layered visual hierarchy
- `InkSparkle` splash factory for Material 3 ripple effects
- `Semantics` labels on all custom widgets for screen reader support
- Stricter `analysis_options.yaml` with 11 lint rules enabled
- `AppDimensions.otpFieldSize` and `AppDimensions.otpFieldHeight` design tokens
- `CONTRIBUTING.md` with contribution guidelines
- Comprehensive marketplace-grade README with badges, roadmap, FAQ, and support section

### Changed

- `AuthCard` — removed redundant `Container` nesting; border applied via `Card.shape`
- `AuthHeader` — logo-to-title spacing increased (`lg` → `xl`) for better vertical rhythm
- `AppInputTheme` — separated `light(colorScheme)` / `dark(colorScheme)` factory methods
- `OTP field dimensions` — 64×72 hardcoded values replaced with design tokens
- `analysis_options.yaml` — upgraded from default flutter_lints to opinionated rule set
- `pubspec.yaml` — version bumped to `1.1.0+1`

### Fixed

- Unused `AppShadows` import removed from `auth_card.dart`
- OTP field indentation and parenthesis nesting corrected

## [1.0.0] - 2026-07-04

### Added

- Login screen with email/password validation, forgot password link, and social login buttons
- Register screen with name/email/password validation and social signup
- Forgot Password screen with email validation and send-code action
- OTP Verification screen with 4-digit code input, paste support, and auto-advance
- Reset Password screen with password confirmation and match validation
- Material 3 theming with full light and dark mode support
- Responsive layout supporting mobile, tablet, desktop, and web platforms
- Design token system (spacing, radius, dimensions, duration, shadows, colors)
- Reusable widget library (buttons, text fields, cards, auth components)
- Form validation across all screens with user-friendly error messages
- Loading states on all action buttons
- Page transition animations (fade, slide, scale)
- Accessibility support (keyboard navigation, autofill hints, focus traversal)
- Password visibility toggle with eye icon
- Google Fonts (Inter) integration for typography
