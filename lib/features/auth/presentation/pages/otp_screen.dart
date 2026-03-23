// lib/features/auth/Presentation/pages/otp_screen.dart
import 'package:flutter/material.dart';
import '../bloc/app_colors.dart';
import '../../../home/presentation/pages/main_nav_wrapper.dart';
import '../../data/datasources/auth_remote_datasource.dart'; // Ensure you have the datasource

class OtpScreen extends StatefulWidget {
  final String phoneNumber; // 1. Pass the phone number here

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // 2. Create 6 controllers to get the value from each box
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  bool _isLoading = false;

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // Helper to combine all digits into one string
  String get _otpCode => _controllers.map((c) => c.text).join();

  Future<void> _verifyOtp() async {
    final code = _otpCode;
    
    // Check if 6 digits are entered
    if (code.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter the full 6-digit code")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 3. Call your API Datasource
      // Note: AuthRemoteDataSource should have a verifyOtp method
      final success = await AuthRemoteDataSource().verifyOtp(
        phoneNumber: widget.phoneNumber,
        otp: code,
      );

      if (!mounted) return;
      setState(() => _isLoading = false);

      if (success) {
        // SUCCESS: Move to main app and clear navigation history
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainNavWrapper()),
          (route) => false,
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: const BackButton(color: Colors.black),
          elevation: 0,
          backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Verify Phone Number",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue)),
            const SizedBox(height: 8),
            // Show the actual phone number passed from the previous screen
            Text("Enter the 6-digit code sent to +251 ${widget.phoneNumber}",
                style: const TextStyle(color: AppColors.textLight)),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) => _otpBox(context, index)),
            ),
            const SizedBox(height: 30),
            const Center(
                child: Text("Resend code in 00:30",
                    style: TextStyle(color: AppColors.textLight))),
            const Spacer(),
            ElevatedButton(
              onPressed: _isLoading ? null : _verifyOtp,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryOrange,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: _isLoading 
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text("Verify",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otpBox(BuildContext context, int index) {
    return Container(
      width: 45,
      height: 55,
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryBlue),
          borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: _controllers[index], // Assign the controller
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration:
            const InputDecoration(border: InputBorder.none, counterText: ""),
        onChanged: (v) {
          if (v.length == 1 && index < 5) {
            FocusScope.of(context).nextFocus(); // Move to next box
          } else if (v.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus(); // Move back on delete
          }
        },
      ),
    );
  }
}