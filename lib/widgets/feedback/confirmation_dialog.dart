import 'package:flutter/material.dart';

/// A reusable confirmation dialog for auth flows.
///
/// Shows a title, message, and two action buttons. Commonly used for
/// "Discard changes?", "Cancel registration?", or "Sign out?" prompts.
///
/// Returns `true` when confirmed, `false` when cancelled.
///
/// {@tool dartpad}
/// ```dart
/// final confirmed = await ConfirmationDialog(
///   title: 'Discard Changes?',
///   message: 'You have unsaved changes that will be lost.',
///   confirmLabel: 'Discard',
///   cancelLabel: 'Keep Editing',
/// ).show(context);
/// if (confirmed == true) { /* proceed */ }
/// ```
/// {@end-tool}
class ConfirmationDialog extends StatelessWidget {
  /// Creates a [ConfirmationDialog].
  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmLabel = 'Confirm',
    this.cancelLabel = 'Cancel',
    this.isDestructive = false,
  });

  /// The dialog title.
  final String title;

  /// The dialog body text.
  final String message;

  /// Label for the confirm action button.
  ///
  /// Defaults to "Confirm".
  final String confirmLabel;

  /// Label for the cancel action button.
  ///
  /// Defaults to "Cancel".
  final String cancelLabel;

  /// Whether the confirm action is destructive (e.g. delete, discard).
  ///
  /// When `true`, the confirm button uses the error color.
  /// Defaults to `false`.
  final bool isDestructive;

  /// Shows the dialog and returns `true` if confirmed, `false` if cancelled.
  Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (_) => this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: isDestructive
              ? FilledButton.styleFrom(backgroundColor: colors.error)
              : null,
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
