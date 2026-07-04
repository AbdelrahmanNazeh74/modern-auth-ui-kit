import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/login/login_screen.dart';

/// Entry point for the Modern Auth UI Kit demo application.
///
/// To bundle Inter font files locally, place them in `assets/fonts/`,
/// declare them in `pubspec.yaml`, then uncomment the font-fetch guard below.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // GoogleFonts.config.allowRuntimeFetching = false;

  runApp(const _DemoApp());
}

class _DemoApp extends StatelessWidget {
  const _DemoApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Auth UI Kit',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const LoginScreen(),
    );
  }
}
