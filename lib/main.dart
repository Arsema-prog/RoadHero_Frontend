import 'package:flutter/material.dart';
import 'features/auth/Presentation/pages/onboarding_screen.dart';

void main() => runApp(const RoadHeroApp());

class RoadHeroApp extends StatelessWidget {
  const RoadHeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RoadHero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white, useMaterial3: true),
      home: OnboardingScreen(), 
    );
  }
}