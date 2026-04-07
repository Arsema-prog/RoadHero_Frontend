import 'package:flutter/material.dart';
import '../../../auth/Presentation/bloc/app_colors.dart';
import '../../../auth/Presentation/pages/auth_entry_screen.dart';
import 'edit_profile_screen.dart'; // Import Edit Profile
import 'payment_methods_screen.dart'; // Import Payment Methods

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Profile Header
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50, 
                    backgroundColor: Colors.grey[100], 
                    child: const Icon(Icons.person, size: 50, color: Colors.grey)
                  ),
                  const Positioned(
                    bottom: 0, 
                    right: 0, 
                    child: CircleAvatar(
                      radius: 15, 
                      backgroundColor: AppColors.primaryBlue, 
                      child: Icon(Icons.edit, size: 15, color: Colors.white)
                    )
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text("Abebe Bikila", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("+251 911 234 567", style: TextStyle(color: Colors.grey)),
            
            // Vehicle Card
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[200]!), 
                borderRadius: BorderRadius.circular(12)
              ),
              child: Row(
                children: [
                  const Icon(Icons.directions_car, color: AppColors.primaryBlue),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      Text("Toyota Vitz (2005)", style: TextStyle(fontWeight: FontWeight.w600)), 
                      Text("Plate B-4522", style: TextStyle(color: Colors.grey, fontSize: 12))
                    ]
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      // Navigate to Edit Profile Page
                      Navigator.push(context, MaterialPageRoute(builder: (_) => EditProfileScreen()));
                    },
                    child: const Text("Edit", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
            
            // Settings List
            _settingTile(context, Icons.language, "Language", "English / Amharic", onTap: () {}),
            _settingTile(context, Icons.notifications_outlined, "Notifications", "Switch", onTap: () {}),
            _settingTile(context, Icons.payment, "Payment Methods", "Telebirr / Cash", onTap: () {
              // Navigate to Payment Methods Page
              Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentMethodsScreen()));
            }),
            
            const SizedBox(height: 40),
            
            // Log Out Button
            InkWell(
              onTap: () {
                // Clear stack and go back to Auth Entry Screen
                Navigator.pushAndRemoveUntil(
                  context, 
                  MaterialPageRoute(builder: (_) => AuthEntryScreen()), 
                  (route) => false
                );
              },
              child: const Text("Log Out", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 5),
            const Text("v1.0.0", style: TextStyle(color: Colors.grey, fontSize: 10)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _settingTile(BuildContext context, IconData icon, String title, String trailing, {required VoidCallback onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.primaryBlue),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: trailing == "Switch" 
          ? Switch(value: true, activeColor: AppColors.primaryBlue, onChanged: (v){}) 
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(trailing, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
              ],
            ),
    );
  }
}