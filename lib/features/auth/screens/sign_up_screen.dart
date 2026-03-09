import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';
import '../widgets/phone_input_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _phoneFocusNode.addListener(() {
      setState(() {}); // Rebuild for border color change
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    final text = _phoneController.text;
    setState(() {
      if (text.isEmpty) {
        _errorText = 'Phone number is required';
      } else if (text.length < 9) {
        _errorText = 'Enter a valid 9-digit number';
      } else {
        _errorText = null;
        // Proceed with OTP request
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Code sent successfully!')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppConstants.spacingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enter your phone number',
                      style: AppTextStyles.heading1,
                    ),
                    const SizedBox(height: AppConstants.spacingS),
                    Text(
                      'We will send a code to verify your account',
                      style: AppTextStyles.subtitle,
                    ),
                    const SizedBox(height: AppConstants.spacingXl),
                    PhoneInputField(
                      controller: _phoneController,
                      focusNode: _phoneFocusNode,
                      errorText: _errorText,
                      onChanged: (value) {
                        if (_errorText != null) {
                          setState(() {
                            _errorText = null;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: AppConstants.spacingXl),
                    PrimaryButton(
                      text: 'Send Code',
                      onPressed: _validateAndSubmit,
                    ),
                  ],
                ),
              ),
            ),
            // Static Numeric Keypad layout for visual purposes
            _buildStaticKeypad(),
          ],
        ),
      ),
    );
  }

  Widget _buildStaticKeypad() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.only(
        top: AppConstants.spacingM,
        bottom: AppConstants.spacingXl,
        left: AppConstants.spacingM,
        right: AppConstants.spacingM,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadKey('1'),
              _buildKeypadKey('2'),
              _buildKeypadKey('3'),
            ],
          ),
          const SizedBox(height: AppConstants.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadKey('4'),
              _buildKeypadKey('5'),
              _buildKeypadKey('6'),
            ],
          ),
          const SizedBox(height: AppConstants.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadKey('7'),
              _buildKeypadKey('8'),
              _buildKeypadKey('9'),
            ],
          ),
          const SizedBox(height: AppConstants.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadKey('', isText: false), // Empty space
              _buildKeypadKey('0'),
              _buildKeypadKey('⌫', isText: true, isAction: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadKey(String label, {bool isText = true, bool isAction = false}) {
    if (!isText && !isAction) {
      return const SizedBox(width: 80, height: 50);
    }
    return SizedBox(
      width: 80,
      height: 50,
      child: Center(
        child: Text(
          label,
          style: AppTextStyles.heading1.copyWith(
            fontSize: isAction ? 24 : 28,
            fontWeight: isAction ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
