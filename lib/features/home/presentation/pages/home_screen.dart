import 'package:flutter/material.dart';
import '../../../auth/Presentation/bloc/app_colors.dart';
import '../../../auth/Presentation/pages/auth_entry_screen.dart';
import 'explore_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> services = [
    {"name": "Towing", "icon": Icons.car_repair},
    {"name": "Repair", "icon": Icons.build},
    {"name": "Tire", "icon": Icons.adjust},
    {"name": "Fuel", "icon": Icons.local_gas_station},
    {"name": "Unlock", "icon": Icons.lock_open},
    {"name": "Book", "icon": Icons.calendar_today},
  ];

  //const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: AppColors.primaryBlue),
              accountName: Text("Abebe Bikila"),
              accountEmail: Text("+251 911 234 567"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: AppColors.primaryBlue)),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Log Out", style: TextStyle(color: Colors.red)),
              onTap: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => AuthEntryScreen()), (r) => false),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(color: Colors.grey.shade300, child: const Center(child: Text("Map View Loading..."))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Builder(builder: (context) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(context).openDrawer())),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExploreScreen())),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                        child: const Row(children: [Icon(Icons.location_on, color: Colors.orange), SizedBox(width: 10), Text("Bole, Addis Ababa")]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 380, padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Good evening, Abebe!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                  const SizedBox(height: 15),
                  InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExploreScreen())),
                    child: Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: AppColors.primaryBlue, borderRadius: BorderRadius.circular(15)), child: const Row(children: [Icon(Icons.auto_awesome, color: Colors.white), SizedBox(width: 12), Expanded(child: Text("Hear a strange noise? Ask AI.", style: TextStyle(color: Colors.white))), Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16)])),
                  ),
                  const SizedBox(height: 25),
                  Expanded(
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 20, crossAxisSpacing: 10),
                      itemCount: services.length,
                      itemBuilder: (context, index) => InkWell(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExploreScreen())),
                        child: Column(children: [CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(services[index]['icon'], color: AppColors.primaryBlue)), Text(services[index]['name'])]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}