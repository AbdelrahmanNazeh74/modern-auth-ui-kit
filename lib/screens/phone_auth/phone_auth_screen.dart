import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/design/app_duration.dart';
import '../../core/design/app_spacing.dart';
import '../../core/design/app_transitions.dart';
import '../../widgets/auth/auth_footer.dart';
import '../../widgets/auth/auth_scaffold.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/cards/auth_card.dart';
import '../../widgets/common/auth_header.dart';
import '../../widgets/text_fields/app_text_field.dart';
import '../otp/otp_screen.dart';

/// Phone number authentication screen with country code picker.
///
/// Displays a country code selector + phone number field, and sends an
/// OTP code to the entered number.
///
/// {@tool dartpad}
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (_) => const PhoneAuthScreen()),
/// );
/// ```
/// {@end-tool}
class PhoneAuthScreen extends StatefulWidget {
  /// Creates a [PhoneAuthScreen].
  const PhoneAuthScreen({
    super.key,
    this.onSendCodeSuccess,
    this.onNavigateBack,
  });

  /// Called after the OTP code is sent successfully.
  ///
  /// When `null`, navigates to [OtpScreen] by default.
  final VoidCallback? onSendCodeSuccess;

  /// Called when the user taps the back navigation link.
  ///
  /// When `null`, pops the screen.
  final VoidCallback? onNavigateBack;

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _phoneFocus = FocusNode();
  String _countryCode = '+1';
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  void _onSendCode() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(AppDuration.slower, () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (widget.onSendCodeSuccess != null) {
        widget.onSendCodeSuccess!();
      } else {
        Navigator.of(context).push(
          AppPageTransition.slideUp(const OtpScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: AuthCard(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(
                title: 'Phone Login',
                subtitle: 'Enter your phone number to receive a code',
              ),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Country code picker
                  SizedBox(
                    width: 100,
                    child: DropdownButtonFormField<String>(
                      initialValue: _countryCode,
                      decoration: const InputDecoration(labelText: 'Code'),
                      items: _countryCodes.map((c) {
                        return DropdownMenuItem(value: c, child: Text(c));
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _countryCode = v);
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  // Phone number field
                  Expanded(
                    child: AppTextField(
                      controller: _phoneController,
                      label: 'Phone Number',
                      hintText: '555-123-4567',
                      prefixIcon: LucideIcons.phone,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      focusNode: _phoneFocus,
                      onFieldSubmitted: (_) => _onSendCode(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        final digits = value.replaceAll(RegExp(r'\D'), '');
                        if (digits.length < 7) {
                          return 'Please enter a valid phone number';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: 'Send Code',
                isLoading: _isLoading,
                onPressed: _onSendCode,
              ),
              const SizedBox(height: AppSpacing.md),
              AuthFooter(
                text: 'Back to',
                actionText: 'Sign In',
                onPressed: widget.onNavigateBack ??
                    () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const _countryCodes = [
  '+1', '+7', '+20', '+27', '+30', '+31', '+32', '+33', '+34', '+36',
  '+39', '+40', '+41', '+43', '+44', '+45', '+46', '+47', '+48', '+49',
  '+51', '+52', '+53', '+54', '+55', '+56', '+57', '+58', '+60', '+61',
  '+62', '+63', '+64', '+65', '+66', '+81', '+82', '+84', '+86', '+90',
  '+91', '+92', '+93', '+94', '+95', '+98', '+212', '+213', '+216',
  '+218', '+220', '+221', '+222', '+223', '+224', '+225', '+226',
  '+227', '+228', '+229', '+230', '+231', '+232', '+233', '+234',
  '+235', '+236', '+237', '+238', '+239', '+240', '+241', '+242',
  '+243', '+244', '+245', '+246', '+247', '+248', '+249', '+250',
  '+251', '+252', '+253', '+254', '+255', '+256', '+257', '+258',
  '+260', '+261', '+262', '+263', '+264', '+265', '+266', '+267',
  '+268', '+269', '+290', '+291', '+297', '+298', '+299', '+350',
  '+351', '+352', '+353', '+354', '+355', '+356', '+357', '+358',
  '+359', '+370', '+371', '+372', '+373', '+374', '+375', '+376',
  '+377', '+378', '+379', '+380', '+381', '+382', '+383', '+385',
  '+386', '+387', '+389', '+420', '+421', '+423', '+500', '+501',
  '+502', '+503', '+504', '+505', '+506', '+507', '+508', '+509',
  '+590', '+591', '+592', '+593', '+594', '+595', '+596', '+597',
  '+598', '+599', '+670', '+672', '+673', '+674', '+675', '+676',
  '+677', '+678', '+679', '+680', '+681', '+682', '+683', '+685',
  '+686', '+687', '+688', '+689', '+690', '+691', '+692', '+850',
  '+852', '+853', '+855', '+856', '+880', '+886', '+960', '+961',
  '+962', '+963', '+964', '+965', '+966', '+967', '+968', '+970',
  '+971', '+972', '+973', '+974', '+975', '+976', '+977', '+992',
  '+993', '+994', '+995', '+996', '+998',
];
