import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../bloc/app_colors.dart';
import '../../../home/presentation/pages/main_nav_wrapper.dart';
import '../../data/datasources/auth_remote_datasource.dart';// Import your datasource

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controllers to capture input
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 2. Login Logic
  Future<void> _handleLogin() async {
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    // Basic validation
    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 3. Call the Login API
      final userData = await AuthRemoteDataSource().login(
        phoneNumber: phone,
        password: password,
      );

      // If successful, userData will contain your tokens
      print("Login Successful! Tokens: $userData");

      if (!mounted) return;
      setState(() => _isLoading = false);

      // 4. Navigate to the App
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainNavWrapper()),
          (r) => false);
          
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      
      // Show error from API (e.g., "Invalid credentials")
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          leading: const BackButton(color: Colors.black),
          elevation: 0,
          backgroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Welcome Back!",
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue)),
            const Text("Login to continue",
                style: TextStyle(color: AppColors.textLight)),
            const SizedBox(height: 40),
            
            // Phone Number Input
            const Text("Phone Number",
                style: TextStyle(fontSize: 12, color: AppColors.textLight, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Text("🇪🇹 +251",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(9)],
                          decoration: const InputDecoration(
                              hintText: "911 000 000",
                              border: InputBorder.none))),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Password Input
            const Text("Password",
                style: TextStyle(fontSize: 12, color: AppColors.textLight, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                hintText: "••••••••",
                suffixIcon: IconButton(
                  icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: () {}, // Handle forgot password if API exists
                  child: const Text("Forgot Password?",
                      style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.bold))),
            ),
            
            const SizedBox(height: 30),
            
            // Login Button
            ElevatedButton(
              onPressed: _isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              child: _isLoading 
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text("Log In",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            
            const SizedBox(height: 30),
            const Center(
                child: Column(
              children: [
                Icon(Icons.fingerprint, size: 50, color: AppColors.primaryBlue),
                SizedBox(height: 5),
                Text("Login with Fingerprint",
                    style: TextStyle(color: AppColors.primaryBlue, fontSize: 12)),
              ],
            )),
          ],
        ),
      ),
    );
  }
}