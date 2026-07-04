# Frequently Asked Questions

## General

### What is Modern Auth UI Kit?

Modern Auth UI Kit is a premium, production-ready Flutter UI component library for authentication flows. It provides beautifully designed screens (Login, Register, Forgot Password, OTP, Reset Password, and more) plus 20+ reusable widgets — all built with Material 3, dark mode, and responsive layout.

### Is this a complete app or just a UI kit?

This is a **UI kit** — it provides the visual layer (widgets, screens, themes) for authentication. You integrate it into your existing Flutter app. It does not include backend logic, API calls, state management, or database integration.

### Does it work on all platforms?

Yes. The kit supports **Android, iOS, Web, macOS, Windows, and Linux** — every platform Flutter supports.

---

## Installation & Setup

### How do I add it to my project?

Add the required dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^6.3.0
  lucide_icons_flutter: ^3.0.8
  flutter_animate: ^4.5.2
  flutter_svg: ^2.0.10+1
```

Then copy the `lib/` directory into your project or add this repository as a path/git dependency.

### What are the minimum requirements?

| Dependency | Minimum Version |
|------------|----------------|
| Flutter    | 3.29+          |
| Dart       | 3.10+          |
| google_fonts | ^6.3.0      |
| lucide_icons_flutter | ^3.0.8 |
| flutter_animate | ^4.5.2    |
| flutter_svg | ^2.0.10+1   |

### Do I need to configure fonts?

The kit uses `GoogleFonts.inter()` for typography. Fonts are fetched at runtime by default. To bundle font files locally, place `Inter-*.ttf` in `assets/fonts/`, add them to `pubspec.yaml`'s `flutter: fonts:`, and set `GoogleFonts.config.allowRuntimeFetching = false` in `main()`.

---

## Customization

### Can I change the colors?

Yes. Every visual property is controlled via design tokens in `core/design/`. Change `AppColors.seedLight` and `AppColors.seedDark` to rebrand the entire kit — all component colors derive from these seeds via Material 3's dynamic color system.

### Can I use my own design system?

Absolutely. Override spacing, radius, shadows, and typography in the token files. Every screen and widget respects these tokens. You can also pass a complete `ThemeData` override via `AppTheme.custom(seedColor:, brightness:)`.

### Can I add new screens?

Yes. Screens compose the provided widgets. See the README "Adding a New Screen" section for a template.

### Does it support dark mode?

Yes. Full dark theme is included out of the box. The kit uses `ThemeMode.system` by default, automatically adapting to the user's system preference.

---

## Integration

### Does it work with Riverpod / Bloc / Provider / GetX?

**Yes.** The kit is purely UI. All screens accept callbacks (`onPressed`, `onChanged`, `onFieldSubmitted`) that you wire to your state management layer. There are no built-in state management dependencies.

### How do I handle navigation?

Every screen exposes navigation callbacks (`onNavigateToRegister`, `onNavigateToLogin`, `onForgotPassword`, `onSubmitOTP`, etc.). Wire these to your router or Navigator calls.

### Can I use individual widgets without the full screens?

Yes. Every widget works independently:

```dart
AuthCard(
  child: Column(
    children: [
      Text('Your custom content'),
      PrimaryButton(text: 'Continue', onPressed: () {}),
    ],
  ),
)
```

---

## Licensing

### What license is this under?

The kit is under the **MIT License** for the source code. Brand SVG icons (Google, Apple, GitHub, Facebook, Microsoft) are the property of their respective owners and are subject to their brand guidelines.

### Can I use this in commercial projects?

**Yes.** The MIT license allows use in commercial projects, SaaS applications, and client work. See the [LICENSE](LICENSE) file for details.

### Can I resell the kit itself?

No. You may use the kit to build commercial applications, but you may not redistribute the kit source code as a standalone product.

---

## Support

### How do I get help?

See [SUPPORT.md](SUPPORT.md) for support channels, response times, and issue templates.

### Do you offer refunds?

For purchases through Gumroad or CodeCanyon, refunds follow the marketplace's standard return policy. If the kit is not compatible with your project, contact support within 14 days.

### How often is the kit updated?

See [ROADMAP.md](ROADMAP.md) for planned releases. We aim for minor updates every 4-6 weeks and patch releases as needed.
