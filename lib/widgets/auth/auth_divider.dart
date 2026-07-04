import 'package:flutter/material.dart';

import '../common/app_divider.dart';

/// Convenience divider that defaults to "OR" — suitable for separating
/// email/password forms from social login buttons on auth screens.
///
/// {@tool dartpad}
/// ```dart
/// const AuthDivider()
/// ```
/// {@end-tool}
///
/// See also:
///   * [AppDivider] — the underlying generic divider widget.
class AuthDivider extends StatelessWidget {
  /// Creates an [AuthDivider] with [text] defaulting to "OR".
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppDivider.or();
  }
}
