import 'package:edusoko/screens/landing_page.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

import 'screens/student_dashboard.dart';
import 'screens/profile_screen.dart'; // Add this import

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final String routeName = settings.name ?? '/splash';
    final Object? args = settings.arguments;

    switch (routeName) {
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/dashboard':
        return MaterialPageRoute(builder: (_) => const StudentDashboard());

      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case '/landing':
        return MaterialPageRoute(builder: (_) => const Landing());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Route $routeName not found!')),
          ),
        );
    }
  }
}
