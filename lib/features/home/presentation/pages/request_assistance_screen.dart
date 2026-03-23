import 'package:flutter/material.dart';
import '../../../auth/Presentation/bloc/app_colors.dart';
import 'finding_provider_screen.dart';

class RequestAssistanceScreen extends StatelessWidget {
  const RequestAssistanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Request Assistance", style: TextStyle(color: Colors.black)), backgroundColor: Colors.white, elevation: 0, leading: const BackButton(color: Colors.black)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Service Type", style: TextStyle(color: Colors.grey)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(8)),
              child: DropdownButtonHideUnderline(child: DropdownButton(isExpanded: true, value: "Towing Service", items: const [DropdownMenuItem(value: "Towing Service", child: Text("Towing Service"))], onChanged: (v){})),
            ),
            const Text("Describe Issue", style: TextStyle(color: Colors.grey)),
            const TextField(maxLines: 4, decoration: InputDecoration(border: OutlineInputBorder())),
            const SizedBox(height: 20),
            const Text("Add Photo (Optional)", style: TextStyle(color: Colors.grey)),
            Container(
              height: 100, width: double.infinity,
              decoration: BoxDecoration(border: Border.all(color: Colors.grey, style: BorderStyle.none), borderRadius: BorderRadius.circular(10), color: Colors.grey[100]),
              child: const Icon(Icons.add_a_photo_outlined, color: Colors.grey),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FindingProviderScreen())),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryOrange, minimumSize: const Size(double.infinity, 50)),
              child: const Text("Next: Location", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}