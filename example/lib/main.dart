import 'package:flutter/material.dart';
import 'package:modern_auth_ui_kit/modern_auth_ui_kit.dart';

/// Standalone example that demonstrates the full Modern Auth UI Kit.
///
/// Connects all five screens in a navigation flow using the screen callbacks,
/// custom seed color, and the loading overlay.
void main() {
  runApp(const AuthDemoApp());
}

class AuthDemoApp extends StatelessWidget {
  const AuthDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth Demo',
      theme: AppTheme.custom(seedColor: const Color(0xFF4F46E5)),
      darkTheme: AppTheme.custom(
        seedColor: const Color(0xFF818CF8),
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const LoginScreen(
        onNavigateToRegister: null, // uses default behavior
        onNavigateToForgotPassword: null,
        onLoginSuccess: null,
      ),
    );
  }
}
