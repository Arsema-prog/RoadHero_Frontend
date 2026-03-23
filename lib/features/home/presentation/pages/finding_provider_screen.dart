import 'package:flutter/material.dart';
import '../../../auth/Presentation/bloc/app_colors.dart';

class FindingProviderScreen extends StatelessWidget {
  const FindingProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.2))),
                Container(width: 80, height: 80, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white), child: const Icon(Icons.directions_car, color: AppColors.primaryBlue)),
              ],
            ),
            const SizedBox(height: 40),
            const Text("Contacting Provider...", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Bole Auto Solution", style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 100),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white), shape: const StadiumBorder(), padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12)),
              child: const Text("Cancel Request", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}