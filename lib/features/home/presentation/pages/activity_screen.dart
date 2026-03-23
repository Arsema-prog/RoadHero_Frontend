import 'package:flutter/material.dart';
import '../../../auth/Presentation/bloc/app_colors.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white, elevation: 0,
          title: const Text("Activity", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: AppColors.primaryBlue, labelColor: AppColors.primaryBlue, unselectedLabelColor: Colors.grey,
            tabs: [Tab(text: "Active"), Tab(text: "History")],
          ),
        ),
        body: TabBarView(
          children: [_activeTab(), _historyTab()],
        ),
      ),
    );
  }

  Widget _activeTab() {
    return Column(
      children: [
        Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(12), color: Colors.green[50], child: const Row(children: [Icon(Icons.circle, color: Colors.green, size: 10), Text(" Mechanic on the way", style: TextStyle(color: Colors.green)), Spacer(), Text("8 mins")])),
        Expanded(child: Container(color: Colors.grey[200], child: const Center(child: Text("Map showing Dawit M.")))),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: Row(
            children: [
              CircleAvatar(radius: 25, backgroundColor: Colors.grey[200]),
              const SizedBox(width: 12),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Dawit M.", style: TextStyle(fontWeight: FontWeight.bold)), Text("Toyota Hilux (A-1234)", style: TextStyle(color: Colors.grey))]),
              const Spacer(),
              IconButton(onPressed: (){}, icon: const Icon(Icons.phone, color: AppColors.primaryBlue)),
              IconButton(onPressed: (){}, icon: const Icon(Icons.chat_bubble_outline, color: AppColors.primaryBlue)),
            ],
          ),
        )
      ],
    );
  }

  Widget _historyTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _historyItem("Bole Auto Solution", "Brake Repair", "1,200 ETB", "Completed", Colors.green),
        _historyItem("Kera Tyres", "Tire Change", "0 ETB", "Cancelled", Colors.red),
      ],
    );
  }

  Widget _historyItem(String title, String service, String price, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[200]!), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)), child: const Column(children: [Text("12"), Text("Oct", style: TextStyle(fontSize: 10))])),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(service, style: const TextStyle(color: Colors.grey)), Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)), child: Text(status, style: TextStyle(color: statusColor, fontSize: 10)))])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(price, style: const TextStyle(fontWeight: FontWeight.bold)), const Text("Re-Book", style: TextStyle(color: Colors.blue, fontSize: 12))]),
        ],
      ),
    );
  }
}