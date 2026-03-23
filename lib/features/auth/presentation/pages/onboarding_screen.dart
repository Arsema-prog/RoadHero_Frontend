import 'package:flutter/material.dart';
import '../bloc/app_colors.dart';
import 'auth_entry_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: [
              _buildPage("AI-Powered Diagnostics", "Hear a strange noise? Ask AI."),
              _buildPage("Fast Towing", "Help is just one tap away."),
              _buildPage("Roadside Assistance", "Reimagined for your safety."),
            ],
          ),
          Positioned(
            bottom: 50,
            left: 25,
            right: 25,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) => _buildDot(index)),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage < 2) {
                      _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.ease);
                    } else {
                      // Flow: Onboarding ends -> Auth Entry Screen (Choice to Login or Register)
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AuthEntryScreen()));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(_currentPage == 2 ? "Get Started" : "Next",
                      style: const TextStyle(color: Colors.white)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return GestureDetector(
      onTap: () => _controller.animateToPage(index,
          duration: const Duration(milliseconds: 300), curve: Curves.ease),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        height: 8,
        width: _currentPage == index ? 24 : 8,
        decoration: BoxDecoration(
            color: _currentPage == index
                ? AppColors.primaryOrange
                : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(5)),
      ),
    );
  }

  Widget _buildPage(String title, String sub) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircleAvatar(
            radius: 80,
            backgroundColor: AppColors.backgroundGrey,
            child: Icon(Icons.auto_awesome,
                size: 60, color: AppColors.primaryBlue)),
        const SizedBox(height: 30),
        Text(title,
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue)),
        Text(sub, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}