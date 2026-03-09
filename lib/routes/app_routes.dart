import 'package:flutter/material.dart';
import '../features/splash/screens/splash_screen.dart';
import '../features/auth/screens/sign_up_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String signUp = '/sign-up';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        signUp: (context) => const SignUpScreen(),
      };
}
