import 'package:flutter/material.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_dimensions.dart';
import '../../core/design/app_radius.dart';
import '../../core/design/app_spacing.dart';
import '../../widgets/buttons/primary_button.dart';

/// Data model for an onboarding page.
class OnboardingPage {
  /// Creates an [OnboardingPage].
  const OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
    this.iconColor,
  });

  /// The icon displayed at the top of the page.
  final IconData icon;

  /// The page title.
  final String title;

  /// The descriptive body text.
  final String description;

  /// Optional icon color override.
  ///
  /// Defaults to the theme's primary color.
  final Color? iconColor;
}

/// A premium 3-step onboarding carousel with page indicators, skip, and
/// a final "Get Started" button.
///
/// Supply a list of [OnboardingPage] items. The last page shows "Get Started".
/// Customize the "Skip" / "Next" / "Get Started" labels and the [onComplete]
/// callback.
///
/// {@tool dartpad}
/// ```dart
/// OnboardingScreen(
///   pages: [
///     OnboardingPage(
///       icon: LucideIcons.shield,
///       title: 'Secure',
///       description: 'Your data is encrypted end-to-end.',
///     ),
///     OnboardingPage(
///       icon: LucideIcons.zap,
///       title: 'Fast',
///       description: 'Lightning quick authentication.',
///     ),
///     OnboardingPage(
///       icon: LucideIcons.smartphone,
///       title: 'Cross-Platform',
///       description: 'Works on all your devices.',
///     ),
///   ],
///   onComplete: () => Navigator.pushReplacement(
///     context, MaterialPageRoute(builder: (_) => const LoginScreen()),
///   ),
/// )
/// ```
/// {@end-tool}
class OnboardingScreen extends StatefulWidget {
  /// Creates an [OnboardingScreen].
  ///
  /// [pages] is the list of steps. [onComplete] is called when the user
  /// taps "Get Started" on the last page.
  const OnboardingScreen({
    super.key,
    required this.pages,
    required this.onComplete,
    this.skipLabel = 'Skip',
    this.nextLabel = 'Next',
    this.getStartedLabel = 'Get Started',
  });

  /// The ordered list of onboarding pages.
  final List<OnboardingPage> pages;

  /// Called when the user completes the onboarding flow.
  final VoidCallback onComplete;

  /// Label for the skip button.
  ///
  /// Defaults to "Skip".
  final String skipLabel;

  /// Label for the next button.
  ///
  /// Defaults to "Next".
  final String nextLabel;

  /// Label for the final action button.
  ///
  /// Defaults to "Get Started".
  final String getStartedLabel;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get _isLastPage => _currentPage == widget.pages.length - 1;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: widget.onComplete,
              child: Text(widget.skipLabel),
            ),
          ),
          // Pages
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (page) => setState(() => _currentPage = page),
              itemCount: widget.pages.length,
              itemBuilder: (context, index) {
                final page = widget.pages[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: AppDimensions.logoSize * 1.5,
                        height: AppDimensions.logoSize * 1.5,
                        decoration: BoxDecoration(
                          color: (page.iconColor ?? colors.primary)
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                        ),
                        child: Icon(
                          page.icon,
                          size: 48,
                          color: page.iconColor ?? colors.primary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        page.title,
                        style: textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        page.description,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.onSurface.withValues(alpha: 0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.pages.length, (index) {
              final isActive = index == _currentPage;
              return AnimatedContainer(
                duration: AppDuration.normal,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive ? colors.primary : colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Action button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: PrimaryButton(
              text: _isLastPage ? widget.getStartedLabel : widget.nextLabel,
              onPressed: () {
                if (_isLastPage) {
                  widget.onComplete();
                } else {
                  _pageController.nextPage(
                    duration: AppDuration.normal,
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
      ),
    );
  }
}
