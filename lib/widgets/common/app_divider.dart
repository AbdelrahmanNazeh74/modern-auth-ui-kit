import 'package:flutter/material.dart';

import '../../core/design/app_spacing.dart';

/// A horizontal divider that can optionally display a label between two lines.
///
/// When [text] is `null` renders a simple [Divider]. When [text] is provided,
/// renders two [Divider] lines with the label centered between them — useful
/// for separating sections like "OR" between email and social login.
///
/// {@tool dartpad}
/// ```dart
/// // Simple divider
/// const AppDivider()
///
/// // Labeled divider
/// const AppDivider(text: 'OR')
/// ```
/// {@end-tool}
///
/// See also:
///   * [AuthDivider] — convenience wrapper defaulting to "OR".
class AppDivider extends StatelessWidget {
  /// Creates an [AppDivider].
  ///
  /// If [text] is `null` a plain horizontal line is rendered. If [text] is
  /// provided, it is displayed between two divider lines.
  const AppDivider({super.key, this.text});

  /// Creates an [AppDivider] with [text] defaulting to "OR".
  ///
  /// {@tool dartpad}
  /// ```dart
  /// const AppDivider.or()
  /// ```
  /// {@end-tool}
  const AppDivider.or({super.key}) : text = 'OR';

  /// The optional label shown between the two divider lines.
  ///
  /// When `null`, a single [Divider] is rendered instead of the labeled layout.
  final String? text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (text == null) {
      return Divider(color: colors.outlineVariant);
    }

    return Row(
      children: [
        Expanded(child: Divider(color: colors.outlineVariant)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(text!, style: textTheme.bodySmall),
        ),
        Expanded(child: Divider(color: colors.outlineVariant)),
      ],
    );
  }
}
