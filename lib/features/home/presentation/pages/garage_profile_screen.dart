import 'package:flutter/material.dart';
import '../../../../features/auth/Presentation/bloc/app_colors.dart';
import 'request_assistance_screen.dart';

class GarageProfileScreen extends StatelessWidget {
  const GarageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: const BackButton(color: Colors.black)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(height: 200, color: Colors.grey[200], child: const Center(child: Icon(Icons.image, size: 50, color: Colors.grey))),
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Bole Auto Solution", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Row(children: [Icon(Icons.location_on, size: 16), Text(" Cameroon Street, Addis Ababa")]),
                  const SizedBox(height: 20),
                  const Text("Services", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  _serviceItem("Oil Change", "1,500 ETB"),
                  _serviceItem("Computer Diagnostics", "500 ETB"),
                  _serviceItem("Brake Pad Replacement", "800 ETB"),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RequestAssistanceScreen())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Request Service", style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _serviceItem(String name, String price) {
    return ListTile(title: Text(name), trailing: Text(price, style: const TextStyle(fontWeight: FontWeight.bold)));
  }
}