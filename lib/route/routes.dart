import 'package:flutter/material.dart';
import 'package:task_manager/screens/dashboard_screen.dart';
import 'package:task_manager/screens/login_screens.dart';
import 'package:task_manager/screens/register_screen.dart';
import 'package:task_manager/screens/splash_screen.dart';

class Routes {
  static const login = '/login';
  static const register = '/register';
  static const dashboard = '/dashboard';
  static const splashScreen = '/splashScreen';

  static final Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    dashboard: (_) => const DashboardScreen(),
    splashScreen: (_) => const SplashScreen(),
  };
}
