// lib/features/auth/Presentation/pages/phone_input_screen.dart
import 'package:flutter/material.dart';
import '../bloc/app_colors.dart';
import 'profile_completion_screen.dart'; // Changed import: go to Profile/Registry first

class PhoneInputScreen extends StatelessWidget {
  const PhoneInputScreen({super.key});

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
            const Text("Enter your phone number",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue)),
            const SizedBox(height: 8),
            const Text("We will send a code to verify your account.",
                style: TextStyle(color: AppColors.textLight)),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Text("🇪🇹 +251",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(width: 10),
                  Expanded(
                      child: TextField(
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                              hintText: "911 234 567",
                              border: InputBorder.none))),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // FLOW CHANGE: Go to Profile Completion to finish registration details
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ProfileCompletionScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryOrange,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Next", // Changed from "Send Code" to "Next" to match flow
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}