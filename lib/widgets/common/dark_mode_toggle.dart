import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';

/// An animated sun/moon toggle button for switching between light and dark
/// theme modes.
///
/// Dispatches to [WidgetsBinding] to toggle platform brightness, or
/// calls [onChanged] when provided for manual theme management.
///
/// {@tool dartpad}
/// ```dart
/// DarkModeToggle(
///   onChanged: (isDark) => _setTheme(isDark),
/// )
/// ```
/// {@end-tool}
class DarkModeToggle extends StatefulWidget {
  /// Creates a [DarkModeToggle].
  ///
  /// [size] defaults to 32. Provide [onChanged] to handle the toggle
  /// yourself; otherwise it toggles [ThemeMode] on the nearest [MaterialApp].
  const DarkModeToggle({
    super.key,
    this.size = 32,
    this.onChanged,
  });

  /// The width and height of the toggle button.
  final double size;

  /// Called when the toggle is switched.
  ///
  /// Receives `true` when dark mode is activated.
  final ValueChanged<bool>? onChanged;

  @override
  State<DarkModeToggle> createState() => _DarkModeToggleState();
}

class _DarkModeToggleState extends State<DarkModeToggle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late bool _isDark;

  @override
  void initState() {
    super.initState();
    _isDark = WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
    _controller = AnimationController(
      vsync: this,
      duration: AppDuration.normal,
      value: _isDark ? 1.0 : 0.0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isDark = !_isDark;
      if (_isDark) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
      widget.onChanged?.call(_isDark);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: IconButton(
        onPressed: _toggle,
        icon: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Icon(
              _isDark ? Icons.dark_mode : Icons.light_mode,
              color: Color.lerp(
                Colors.amber,
                Colors.indigo.shade200,
                _controller.value,
              ),
            );
          },
        ),
        tooltip: _isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      ),
    );
  }
}
