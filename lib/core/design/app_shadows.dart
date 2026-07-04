import 'package:flutter/material.dart';

/// Multi-layer box shadow presets for elevation depth.
///
/// Each level combines ambient and directional shadows to produce a
/// premium, Material 3–inspired depth effect. Shadows use the
/// [ColorScheme.shadow] color with varying alpha values.
///
/// Available levels: [sm], [md], [lg], [xl].
abstract final class AppShadows {
  const AppShadows._();

  static List<BoxShadow> sm(ColorScheme colors) => [
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.04),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.06),
          blurRadius: 8,
          offset: const Offset(0, 1),
        ),
      ];

  static List<BoxShadow> md(ColorScheme colors) => [
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.04),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.08),
          blurRadius: 30,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> lg(ColorScheme colors) => [
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.10),
          blurRadius: 40,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> xl(ColorScheme colors) => [
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: colors.shadow.withValues(alpha: 0.12),
          blurRadius: 60,
          offset: const Offset(0, 16),
        ),
      ];
}
