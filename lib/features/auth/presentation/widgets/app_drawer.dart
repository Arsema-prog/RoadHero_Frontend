import 'package:flutter/material.dart';
import '../bloc/app_colors.dart';
import '../pages/auth_entry_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: AppColors.primaryBlue),
            accountName: Text("Abebe Bikila"),
            accountEmail: Text("+251 911 000 000"),
            currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person)),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Log Out", style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => AuthEntryScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}