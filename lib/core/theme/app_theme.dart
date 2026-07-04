import 'package:flutter/material.dart';

import '../design/app_colors.dart';
import 'app_button_theme.dart';
import 'app_card_theme.dart';
import 'app_chip_theme.dart';
import 'app_dialog_theme.dart';
import 'app_input_theme.dart';
import 'app_snackbar_theme.dart';
import 'app_text_theme.dart';

/// Master theme configuration assembling all component themes into complete
/// light and dark [ThemeData] objects.
///
/// {@tool dartpad}
/// ```dart
/// MaterialApp(
///   theme: AppTheme.light,
///   darkTheme: AppTheme.dark,
///   themeMode: ThemeMode.system,
///   home: const LoginScreen(),
/// )
/// ```
/// {@end-tool}
abstract final class AppTheme {
  const AppTheme._();

  /// Complete light-mode [ThemeData] with Material 3, dynamic color from
  /// [AppColors.seedLight], and all component theme overrides.
  static ThemeData get light => _base(Brightness.light).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.seedLight,
          brightness: Brightness.light,
        ),
        cardTheme: AppCardTheme.light,
        dialogTheme: AppDialogTheme.light,
        snackBarTheme: AppSnackBarTheme.light,
        chipTheme: AppChipTheme.light,
      );

  /// Complete dark-mode [ThemeData] with Material 3, dynamic color from
  /// [AppColors.seedDark], and all component theme overrides.
  static ThemeData get dark => _base(Brightness.dark).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.seedDark,
          brightness: Brightness.dark,
        ),
        cardTheme: AppCardTheme.dark,
        dialogTheme: AppDialogTheme.dark,
        snackBarTheme: AppSnackBarTheme.dark,
        chipTheme: AppChipTheme.dark,
      );

  /// Build a custom theme with your own [seedColor].
  ///
  /// All component overrides (buttons, inputs, cards, etc.) are applied
  /// automatically. Use this instead of the pre-built [light]/[dark] getters
  /// when you want to customize the seed color or brightness:
  ///
  /// ```dart
  /// MaterialApp(
  ///   theme: AppTheme.custom(seedColor: const Color(0xFF6750A4)),
  ///   darkTheme: AppTheme.custom(
  ///     seedColor: const Color(0xFFD0BCFF),
  ///     brightness: Brightness.dark,
  ///   ),
  /// )
  /// ```
  static ThemeData custom({
    required Color seedColor,
    Brightness brightness = Brightness.light,
  }) {
    return _base(brightness).copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      ),
      cardTheme: brightness == Brightness.light ? AppCardTheme.light : AppCardTheme.dark,
      dialogTheme: brightness == Brightness.light ? AppDialogTheme.light : AppDialogTheme.dark,
      snackBarTheme: brightness == Brightness.light ? AppSnackBarTheme.light : AppSnackBarTheme.dark,
      chipTheme: brightness == Brightness.light ? AppChipTheme.light : AppChipTheme.dark,
    );
  }

  static ThemeData _base(Brightness brightness) {
    final theme = brightness == Brightness.light ? ThemeData.light() : ThemeData.dark();
    final colorScheme = ColorScheme.fromSeed(
      seedColor: brightness == Brightness.light ? AppColors.seedLight : AppColors.seedDark,
      brightness: brightness,
    );
    return theme.copyWith(
      textTheme: brightness == Brightness.light ? AppTextTheme.light : AppTextTheme.dark,
      inputDecorationTheme:
          AppInputTheme.fromColorScheme(colorScheme),
      filledButtonTheme: AppButtonTheme.filled,
      outlinedButtonTheme: AppButtonTheme.outlined,
      textButtonTheme: AppButtonTheme.text,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
