import 'package:flutter/material.dart';
import '../../../../features/auth/Presentation/bloc/app_colors.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: const Text("Edit Profile", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(radius: 50, backgroundColor: Colors.grey[100], child: const Icon(Icons.person, size: 50, color: Colors.grey)),
                  const Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 15, backgroundColor: AppColors.primaryBlue, child: Icon(Icons.camera_alt, size: 15, color: Colors.white))),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text("Change Photo", style: TextStyle(color: Colors.blue, fontSize: 12)),
            const SizedBox(height: 30),
            _buildEditField("Full Name", "Abebe Kebede"),
            _buildEditField("Phone Number", "+251 911 234 567", isEnabled: false),
            _buildEditField("Email (Optional)", "abebe.k@gmail.com"),
            const SizedBox(height: 100),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditField(String label, String initialValue, {bool isEnabled = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: initialValue,
            enabled: isEnabled,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              filled: true,
              fillColor: isEnabled ? Colors.white : Colors.grey[100],
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey[300]!)),
              suffixIcon: !isEnabled ? const Icon(Icons.lock_outline, size: 18) : null,
            ),
          ),
        ],
      ),
    );
  }
}