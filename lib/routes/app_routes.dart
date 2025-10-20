import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRoutes {
  static const home = '/';
  static const profile = '/profile';

  static final routes = {
    home: (context) => const HomeScreen(),
    profile: (context) => const ProfileScreen(),
  };
}
