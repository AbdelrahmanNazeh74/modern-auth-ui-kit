/// Physical dimension constants used across widgets for consistent sizing.
///
/// Controls button heights, logo dimensions, card width, OTP field sizes,
/// icon sizes, border widths, and loading indicator sizes.
abstract final class AppDimensions {
  const AppDimensions._();

  // Card
  static const double authCardMaxWidth = 460;

  // Buttons
  static const double buttonHeight = 56;

  // TextFields
  static const double textFieldHeight = 56;

  // Logo
  static const double logoSize = 72;
  static const double logoIconSize = 34;

  // Icons
  static const double iconSize = 20;
  static const double smallIconSize = 18;
  static const double largeIconSize = 24;

  // Border
  static const double borderWidth = 1;

  // Divider
  static const double dividerThickness = 1;

  // Avatar
  static const double avatarSize = 44;

  // Social Buttons
  static const double socialIconSize = 20;

  // OTP
  static const double otpFieldSize = 64;
  static const double otpFieldHeight = 72;

  // Progress Indicator
  static const double loadingIndicatorSize = 18;
}
