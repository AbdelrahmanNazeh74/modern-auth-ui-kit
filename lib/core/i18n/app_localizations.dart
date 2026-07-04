import 'dart:ui' as ui show Locale;

/// In-app localization strings for the Modern Auth UI Kit.
///
/// Pass the desired [locale] to [of] — falls back to English when the
/// locale is unsupported.
///
/// {@tool dartpad}
/// ```dart
/// final l10n = AppLocalizations.of(context);
/// Text(l10n.signIn);
/// ```
/// {@end-tool}
class AppLocalizations {
  AppLocalizations(this._strings);

  final Map<String, String> _strings;

  /// Resolves localizations for the current [locale].
  ///
  /// Falls back to [Locale('en')] when the locale is not supported.
  static AppLocalizations of(ui.Locale locale) {
    final code = locale.languageCode;
    final data = _bundles[code] ?? _bundles['en']!;
    return AppLocalizations(data);
  }

  /// All supported locales.
  static const List<ui.Locale> supportedLocales = [
    ui.Locale('en'),
    ui.Locale('es'),
  ];

  String _t(String key) => _strings[key] ?? key;

  // ---- Screens ----

  String get signIn => _t('signIn');
  String get signUp => _t('signUp');
  String get createAccount => _t('createAccount');
  String get welcomeBack => _t('welcomeBack');
  String get signInSubtitle => _t('signInSubtitle');
  String get signUpSubtitle => _t('signUpSubtitle');
  String get forgotPassword => _t('forgotPassword');
  String get forgotPasswordTitle => _t('forgotPasswordTitle');
  String get forgotPasswordSubtitle => _t('forgotPasswordSubtitle');
  String get resetPassword => _t('resetPassword');
  String get resetPasswordTitle => _t('resetPasswordTitle');
  String get resetPasswordSubtitle => _t('resetPasswordSubtitle');
  String get sendResetCode => _t('sendResetCode');
  String get verifyCode => _t('verifyCode');
  String get verifyCodeSubtitle => _t('verifyCodeSubtitle');
  String get resendCode => _t('resendCode');
  String get backToLogin => _t('backToLogin');
  String get emailLabel => _t('emailLabel');
  String get emailHint => _t('emailHint');
  String get passwordLabel => _t('passwordLabel');
  String get passwordHint => _t('passwordHint');
  String get confirmPasswordLabel => _t('confirmPasswordLabel');
  String get confirmPasswordHint => _t('confirmPasswordHint');
  String get fullNameLabel => _t('fullNameLabel');
  String get fullNameHint => _t('fullNameHint');
  String get rememberMe => _t('rememberMe');
  String get continueWithGoogle => _t('continueWithGoogle');
  String get or => _t('or');
  String get enterCode => _t('enterCode');
  String get codeSent => _t('codeSent');
  String get verifyEmailTitle => _t('verifyEmailTitle');
  String get verifyEmailSubtitle => _t('verifyEmailSubtitle');
  String get emailSentTo => _t('emailSentTo');
  String get iveVerified => _t('iveVerified');
  String get alreadyVerified => _t('alreadyVerified');
  String get phoneLogin => _t('phoneLogin');
  String get phoneLoginSubtitle => _t('phoneLoginSubtitle');
  String get phoneLabel => _t('phoneLabel');
  String get phoneHint => _t('phoneHint');
  String get sendCode => _t('sendCode');
  String get skip => _t('skip');
  String get nextLabel => _t('nextLabel');
  String get getStarted => _t('getStarted');
  String get dontHaveAccount => _t('dontHaveAccount');
  String get alreadyHaveAccount => _t('alreadyHaveAccount');
  String get newPasswordLabel => _t('newPasswordLabel');
  String get newPasswordHint => _t('newPasswordHint');
  String get verifyLater => _t('verifyLater');

  // ---- Validation ----

  String get fieldRequired => _t('fieldRequired');
  String get invalidEmail => _t('invalidEmail');
  String get passwordTooShort => _t('passwordTooShort');
  String get passwordsDoNotMatch => _t('passwordsDoNotMatch');
  String get invalidPhone => _t('invalidPhone');
  String get nameTooShort => _t('nameTooShort');

  // ---- Feedback ----

  String get signedInSuccess => _t('signedInSuccess');
  String get accountCreated => _t('accountCreated');
  String get passwordReset => _t('passwordReset');
  String get codeResent => _t('codeResent');
  String get enterCompleteCode => _t('enterCompleteCode');
  String get loading => _t('loading');

  // ---- Biometric ----

  String get signInWithBiometrics => _t('signInWithBiometrics');

  // ---- Password generator ----

  String get passwordGenerator => _t('passwordGenerator');
  String get useThisPassword => _t('useThisPassword');
  String get lengthLabel => _t('lengthLabel');
  String get uppercaseLabel => _t('uppercaseLabel');
  String get digitsLabel => _t('digitsLabel');
  String get specialLabel => _t('specialLabel');

  // ---- Onboarding ----

  String get onboardingSecureTitle => _t('onboardingSecureTitle');
  String get onboardingSecureDesc => _t('onboardingSecureDesc');
  String get onboardingFastTitle => _t('onboardingFastTitle');
  String get onboardingFastDesc => _t('onboardingFastDesc');
  String get onboardingCrossTitle => _t('onboardingCrossTitle');
  String get onboardingCrossDesc => _t('onboardingCrossDesc');

  // ---- Password strength ----

  String get weak => _t('weak');
  String get fair => _t('fair');
  String get good => _t('good');
  String get strong => _t('strong');
  String get veryStrong => _t('veryStrong');
}

final Map<String, Map<String, String>> _bundles = {
  'en': _en,
  'es': _es,
};

const Map<String, String> _en = {
  'signIn': 'Sign In',
  'signUp': 'Sign Up',
  'createAccount': 'Create Account',
  'welcomeBack': 'Welcome Back',
  'signInSubtitle': 'Sign in to continue',
  'signUpSubtitle': 'Sign up to get started',
  'forgotPassword': 'Forgot Password?',
  'forgotPasswordTitle': 'Forgot Password',
  'forgotPasswordSubtitle':
      "Enter your email and we'll send you a reset code",
  'resetPassword': 'Reset Password',
  'resetPasswordTitle': 'Reset Password',
  'resetPasswordSubtitle': 'Enter your new password',
  'sendResetCode': 'Send Reset Code',
  'verifyCode': 'Verify Code',
  'verifyCodeSubtitle': 'Enter the 4-digit code sent to your email',
  'resendCode': 'Resend Code',
  'backToLogin': 'Back to Login',
  'emailLabel': 'Email',
  'emailHint': 'Enter your email',
  'passwordLabel': 'Password',
  'passwordHint': 'Enter your password',
  'confirmPasswordLabel': 'Confirm Password',
  'confirmPasswordHint': 'Re-enter new password',
  'fullNameLabel': 'Full Name',
  'fullNameHint': 'Enter your full name',
  'rememberMe': 'Remember Me',
  'continueWithGoogle': 'Continue with Google',
  'or': 'or',
  'enterCode': 'Enter Code',
  'codeSent': 'A verification code has been sent to your email',
  'verifyEmailTitle': 'Verify Your Email',
  'verifyEmailSubtitle': 'Check your inbox for the verification link',
  'emailSentTo': 'Email sent to',
  'iveVerified': "I've Verified",
  'alreadyVerified': 'Already verified?',
  'phoneLogin': 'Phone Login',
  'phoneLoginSubtitle': 'Enter your phone number to receive a code',
  'phoneLabel': 'Phone Number',
  'phoneHint': '555-123-4567',
  'sendCode': 'Send Code',
  'skip': 'Skip',
  'nextLabel': 'Next',
  'getStarted': 'Get Started',
  'dontHaveAccount': "Don't have an account?",
  'alreadyHaveAccount': 'Already have an account?',
  'newPasswordLabel': 'New Password',
  'newPasswordHint': 'Enter new password',
  'verifyLater': 'Enter Code Manually',
  'fieldRequired': 'This field is required',
  'invalidEmail': 'Please enter a valid email address',
  'passwordTooShort': 'Password must be at least 8 characters',
  'passwordsDoNotMatch': 'Passwords do not match',
  'invalidPhone': 'Please enter a valid phone number',
  'nameTooShort': 'Name must be at least 2 characters',
  'signedInSuccess': 'Signed in successfully',
  'accountCreated': 'Account created successfully',
  'passwordReset': 'Password reset successfully',
  'codeResent': 'Verification email resent',
  'enterCompleteCode': 'Please enter the complete code',
  'loading': 'Loading',
  'signInWithBiometrics': 'Sign in with Biometrics',
  'passwordGenerator': 'Password Generator',
  'useThisPassword': 'Use This Password',
  'lengthLabel': 'Length:',
  'uppercaseLabel': 'Uppercase (A-Z)',
  'digitsLabel': 'Digits (0-9)',
  'specialLabel': 'Special (!@#\$%)',
  'onboardingSecureTitle': 'Secure',
  'onboardingSecureDesc': 'Your data is encrypted end-to-end.',
  'onboardingFastTitle': 'Fast',
  'onboardingFastDesc': 'Lightning quick authentication.',
  'onboardingCrossTitle': 'Cross-Platform',
  'onboardingCrossDesc': 'Works on all your devices.',
  'weak': 'Weak',
  'fair': 'Fair',
  'good': 'Good',
  'strong': 'Strong',
  'veryStrong': 'Very Strong',
};

const Map<String, String> _es = {
  'signIn': 'Iniciar Sesión',
  'signUp': 'Registrarse',
  'createAccount': 'Crear Cuenta',
  'welcomeBack': 'Bienvenido',
  'signInSubtitle': 'Inicia sesión para continuar',
  'signUpSubtitle': 'Regístrate para comenzar',
  'forgotPassword': '¿Olvidaste tu contraseña?',
  'forgotPasswordTitle': 'Olvidé mi Contraseña',
  'forgotPasswordSubtitle':
      'Ingresa tu email y te enviaremos un código de recuperación',
  'resetPassword': 'Restablecer Contraseña',
  'resetPasswordTitle': 'Restablecer Contraseña',
  'resetPasswordSubtitle': 'Ingresa tu nueva contraseña',
  'sendResetCode': 'Enviar Código',
  'verifyCode': 'Verificar Código',
  'verifyCodeSubtitle': 'Ingresa el código de 4 dígitos enviado a tu email',
  'resendCode': 'Reenviar Código',
  'backToLogin': 'Volver al Inicio',
  'emailLabel': 'Correo Electrónico',
  'emailHint': 'Ingresa tu correo',
  'passwordLabel': 'Contraseña',
  'passwordHint': 'Ingresa tu contraseña',
  'confirmPasswordLabel': 'Confirmar Contraseña',
  'confirmPasswordHint': 'Vuelve a ingresar la contraseña',
  'fullNameLabel': 'Nombre Completo',
  'fullNameHint': 'Ingresa tu nombre completo',
  'rememberMe': 'Recordarme',
  'continueWithGoogle': 'Continuar con Google',
  'or': 'o',
  'enterCode': 'Ingresar Código',
  'codeSent':
      'Se ha enviado un código de verificación a tu correo electrónico',
  'verifyEmailTitle': 'Verifica tu Email',
  'verifyEmailSubtitle':
      'Revisa tu bandeja de entrada para el enlace de verificación',
  'emailSentTo': 'Correo enviado a',
  'iveVerified': 'Ya Verifiqué',
  'alreadyVerified': '¿Ya verificaste?',
  'phoneLogin': 'Inicio con Teléfono',
  'phoneLoginSubtitle':
      'Ingresa tu número de teléfono para recibir un código',
  'phoneLabel': 'Número de Teléfono',
  'phoneHint': '555-123-4567',
  'sendCode': 'Enviar Código',
  'skip': 'Saltar',
  'nextLabel': 'Siguiente',
  'getStarted': 'Comenzar',
  'dontHaveAccount': '¿No tienes una cuenta?',
  'alreadyHaveAccount': '¿Ya tienes una cuenta?',
  'newPasswordLabel': 'Nueva Contraseña',
  'newPasswordHint': 'Ingresa nueva contraseña',
  'verifyLater': 'Ingresar Código Manualmente',
  'fieldRequired': 'Este campo es obligatorio',
  'invalidEmail': 'Ingresa un correo electrónico válido',
  'passwordTooShort': 'La contraseña debe tener al menos 8 caracteres',
  'passwordsDoNotMatch': 'Las contraseñas no coinciden',
  'invalidPhone': 'Ingresa un número de teléfono válido',
  'nameTooShort': 'El nombre debe tener al menos 2 caracteres',
  'signedInSuccess': 'Sesión iniciada correctamente',
  'accountCreated': 'Cuenta creada correctamente',
  'passwordReset': 'Contraseña restablecida correctamente',
  'codeResent': 'Correo de verificación reenviado',
  'enterCompleteCode': 'Ingresa el código completo',
  'loading': 'Cargando',
  'signInWithBiometrics': 'Iniciar con Biometría',
  'passwordGenerator': 'Generador de Contraseñas',
  'useThisPassword': 'Usar esta Contraseña',
  'lengthLabel': 'Longitud:',
  'uppercaseLabel': 'Mayúsculas (A-Z)',
  'digitsLabel': 'Dígitos (0-9)',
  'specialLabel': 'Especiales (!@#\$%)',
  'onboardingSecureTitle': 'Seguro',
  'onboardingSecureDesc': 'Tus datos están cifrados de extremo a extremo.',
  'onboardingFastTitle': 'Rápido',
  'onboardingFastDesc': 'Autenticación ultrarrápida.',
  'onboardingCrossTitle': 'Multiplataforma',
  'onboardingCrossDesc': 'Funciona en todos tus dispositivos.',
  'weak': 'Débil',
  'fair': 'Regular',
  'good': 'Buena',
  'strong': 'Fuerte',
  'veryStrong': 'Muy Fuerte',
};
