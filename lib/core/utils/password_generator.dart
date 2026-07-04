import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../design/app_radius.dart';
import '../design/app_spacing.dart';

/// Generates cryptographically inspired random passwords.
///
/// [generate] creates a password matching the requested [length] and
/// [includeUppercase], [includeDigits], [includeSpecial] flags.
/// Use [showGenerator] to display an interactive bottom sheet.
abstract final class PasswordGenerator {
  const PasswordGenerator._();

  static final _random = Random.secure();

  static const String _lowercase = 'abcdefghijklmnopqrstuvwxyz';
  static const String _uppercase = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String _digits = '0123456789';
  static const String _special = '!@#\$%^&*()_-+=<>?';

  /// Generates a random password with the given constraints.
  ///
  /// [length] defaults to 16. At least one character set must be enabled.
  /// Guarantees at least one character from each enabled set.
  static String generate({
    int length = 16,
    bool includeUppercase = true,
    bool includeDigits = true,
    bool includeSpecial = true,
  }) {
    var charset = _lowercase;
    if (includeUppercase) charset += _uppercase;
    if (includeDigits) charset += _digits;
    if (includeSpecial) charset += _special;

    final password = StringBuffer();
    final guaranteed = <String>[];

    if (includeUppercase) {
      guaranteed.add(_uppercase[_random.nextInt(_uppercase.length)]);
    }
    if (includeDigits) {
      guaranteed.add(_digits[_random.nextInt(_digits.length)]);
    }
    if (includeSpecial) {
      guaranteed.add(_special[_random.nextInt(_special.length)]);
    }

    for (var i = 0; i < length - guaranteed.length; i++) {
      password.write(charset[_random.nextInt(charset.length)]);
    }

    for (final char in guaranteed) {
      final pos = _random.nextInt(password.length + 1);
      final before = password.toString();
      password
        ..clear()
        ..write('${before.substring(0, pos)}$char${before.substring(pos)}');
    }

    return password.toString();
  }

  /// Shows a modal bottom sheet with a generated password and copy action.
  ///
  /// Returns the chosen password when the user taps "Use This Password",
  /// or `null` if dismissed.
  static Future<String?> showGenerator(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (_) => const _PasswordGeneratorSheet(),
    );
  }
}

class _PasswordGeneratorSheet extends StatefulWidget {
  const _PasswordGeneratorSheet();

  @override
  State<_PasswordGeneratorSheet> createState() =>
      _PasswordGeneratorSheetState();
}

class _PasswordGeneratorSheetState extends State<_PasswordGeneratorSheet> {
  late String _password;
  late int _length;
  late bool _includeUppercase;
  late bool _includeDigits;
  late bool _includeSpecial;
  bool _copied = false;

  @override
  void initState() {
    super.initState();
    _length = 16;
    _includeUppercase = true;
    _includeDigits = true;
    _includeSpecial = true;
    _regenerate();
  }

  void _regenerate() {
    setState(() {
      _password = PasswordGenerator.generate(
        length: _length,
        includeUppercase: _includeUppercase,
        includeDigits: _includeDigits,
        includeSpecial: _includeSpecial,
      );
      _copied = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Password Generator', style: textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _password,
                    style: textTheme.titleMedium?.copyWith(
                      fontFamily: 'monospace',
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                IconButton(
                  icon: Icon(_copied ? Icons.check : Icons.copy),
                  color: _copied ? Colors.green : null,
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: _password));
                    setState(() => _copied = true);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _regenerate,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _buildSlider(),
          _buildCheckbox('Uppercase (A-Z)', _includeUppercase, (v) {
            setState(() => _includeUppercase = v);
            _regenerate();
          }),
          _buildCheckbox('Digits (0-9)', _includeDigits, (v) {
            setState(() => _includeDigits = v);
            _regenerate();
          }),
          _buildCheckbox('Special (!@#\$%)', _includeSpecial, (v) {
            setState(() => _includeSpecial = v);
            _regenerate();
          }),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(_password),
            child: const Text('Use This Password'),
          ),
        ],
      ),
    );
  }

  Widget _buildSlider() {
    return Row(
      children: [
        const Text('Length:'),
        Expanded(
          child: Slider(
            value: _length.toDouble(),
            min: 8,
            max: 64,
            divisions: 56,
            label: '$_length',
            onChanged: (v) {
              setState(() => _length = v.round());
              _regenerate();
            },
          ),
        ),
        SizedBox(
          width: 32,
          child: Text('$_length', textAlign: TextAlign.right),
        ),
      ],
    );
  }

  Widget _buildCheckbox(
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return CheckboxListTile(
      value: value,
      onChanged: (v) => onChanged(v ?? false),
      title: Text(label),
      contentPadding: EdgeInsets.zero,
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}
