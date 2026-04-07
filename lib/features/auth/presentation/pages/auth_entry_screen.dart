import 'package:flutter/material.dart';
import '../bloc/app_colors.dart';
import 'profile_completion_screen.dart'; // Changed import to the registry screen
import 'login_screen.dart';

class AuthEntryScreen extends StatelessWidget {
  const AuthEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: Column(
        children: [
          const Expanded(flex: 6, child: Icon(Icons.directions_car, size: 100, color: Colors.white)),
          Container(
            padding: const EdgeInsets.all(30),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
            child: Column(
              children: [
                const Text("Roadside Assistance,\nReimagined.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue)),
                const SizedBox(height: 30),
                ElevatedButton(
                  // Flow Change: Go to Registration/Profile Completion first
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ProfileCompletionScreen())),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      minimumSize: const Size(double.infinity, 55)),
                  child: const Text("Create Account",
                      style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 15),
                OutlinedButton(
                  onPressed: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => LoginScreen())),
                  style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 55),
                      side: const BorderSide(color: AppColors.primaryBlue)),
                  child: const Text("Log In",
                      style: TextStyle(color: AppColors.primaryBlue)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}