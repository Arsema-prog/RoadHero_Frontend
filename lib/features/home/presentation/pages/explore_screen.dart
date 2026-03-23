import 'package:flutter/material.dart';
import '../../../../features/auth/Presentation/bloc/app_colors.dart';
import 'garage_profile_screen.dart';

class ExploreScreen extends StatelessWidget {
  final List<Map<String, dynamic>> garages = [
    {"name": "Bole Auto Solution", "dist": "2.4 km", "rating": "4.8", "tags": "Toyota • Engine • Towing", "open": true},
    {"name": "Kera Tyres", "dist": "4.1 km", "rating": "4.5", "tags": "Tyres • Wheel Alignment", "open": false},
    {"name": "Piassa Motors", "dist": "5.8 km", "rating": "4.2", "tags": "General Repair • Oil Change", "open": true},
  ];

  //const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
          child: const TextField(decoration: InputDecoration(hintText: "Search 'Brake Pads'...", border: InputBorder.none, icon: Icon(Icons.search))),
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(10),
            child: Row(children: ["All", "Open Now", "Verified", "Tow Truck"].map((e) => _filterChip(e)).toList()),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: garages.length,
              itemBuilder: (context, index) => _garageCard(context, garages[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: label == "All" ? AppColors.primaryBlue : Colors.white, border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: label == "All" ? Colors.white : Colors.black)),
    );
  }

  Widget _garageCard(BuildContext context, Map garage) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GarageProfileScreen())),
      child: Container(
        margin: const EdgeInsets.all(12), padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[200]!)),
        child: Row(
          children: [
            Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(garage['name'], style: const TextStyle(fontWeight: FontWeight.bold)), Text(garage['dist'], style: const TextStyle(fontSize: 12, color: Colors.blue))]),
                  Row(children: [const Icon(Icons.star, color: Colors.orange, size: 14), Text(" ${garage['rating']} (120)")]),
                  Text(garage['tags'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(garage['open'] ? "• Open" : "• Closing soon", style: TextStyle(color: garage['open'] ? Colors.green : Colors.red, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.orange),
          ],
        ),
      ),
    );
  }
}