import 'package:flutter/material.dart';
import '../../../../features/auth/Presentation/bloc/app_colors.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  _PaymentMethodsScreenState createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  String selectedMethod = "Cash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: const Text("Payment Methods", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _paymentTile("Cash on Delivery", "Pay driver directly", Icons.money, "Cash"),
            _paymentTile("Telebirr Wallet", "Link Account", Icons.account_balance_wallet_outlined, "Telebirr"),
            _paymentTile("Credit / Debit Card", "Coming soon", Icons.credit_card, "Card", isEnabled: false),
            const Spacer(),
            // Add Payment Method Dashed Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primaryBlue, style: BorderStyle.solid),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("+ Add Payment Method", style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentTile(String title, String sub, IconData icon, String value, {bool isEnabled = true}) {
    bool isSelected = selectedMethod == value;
    return GestureDetector(
      onTap: isEnabled ? () => setState(() => selectedMethod = value) : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.white : Colors.grey[50],
          border: Border.all(color: isSelected ? AppColors.primaryBlue : Colors.grey[200]!, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: isEnabled ? AppColors.primaryBlue : Colors.grey),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isEnabled ? Colors.black : Colors.grey)),
                  Text(sub, style: TextStyle(fontSize: 12, color: value == "Telebirr" && isEnabled ? Colors.blue : Colors.grey)),
                ],
              ),
            ),
            Radio(
              value: value,
              groupValue: selectedMethod,
              activeColor: AppColors.primaryBlue,
              onChanged: isEnabled ? (v) => setState(() => selectedMethod = v as String) : null,
            ),
          ],
        ),
      ),
    );
  }
}