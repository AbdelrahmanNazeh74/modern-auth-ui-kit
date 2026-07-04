/// Reusable form validation helpers for auth flows.
///
/// Every method returns an error message `String?` — `null` means valid.
/// Designed to be used directly as `TextFormField.validator` callbacks.
abstract final class Validators {
  const Validators._();

  /// Validates that [value] is a non-empty string.
  static String? required(String? value, [String field = 'This field']) {
    if (value == null || value.trim().isEmpty) return '$field is required';
    return null;
  }

  /// Validates email format (simple but production-robust check).
  static String? email(String? value) {
    final required = Validators.required(value, 'Email');
    if (required != null) return required;

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value!.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates password has minimum [minLength] characters.
  static String? password(String? value, {int minLength = 8}) {
    final required = Validators.required(value, 'Password');
    if (required != null) return required;

    if (value!.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  /// Validates a password confirmation matches the [original] password.
  static String? confirmPassword(String? value, String original) {
    final required = Validators.required(value, 'Confirmation');
    if (required != null) return required;

    if (value != original) return 'Passwords do not match';
    return null;
  }

  /// Validates a phone number with optional [minDigits].
  static String? phone(String? value, {int minDigits = 7}) {
    final required = Validators.required(value, 'Phone number');
    if (required != null) return required;

    final digits = value!.replaceAll(RegExp(r'\D'), '');
    if (digits.length < minDigits) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  /// Validates a name has at least 2 characters.
  static String? name(String? value) {
    final required = Validators.required(value, 'Name');
    if (required != null) return required;

    if (value!.trim().length < 2) return 'Name must be at least 2 characters';
    return null;
  }
}
