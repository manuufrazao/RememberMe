import 'package:flutter/material.dart';
import 'package:rememberme/calendar_page.dart';
import 'package:rememberme/forgot_password_page.dart';
import 'package:rememberme/home_page.dart';
import 'package:rememberme/homepage.dart';
import 'package:rememberme/register_page.dart';
import 'package:rememberme/reminders_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String calendario = '/calendario';
  static const String lembretes = '/lembretes';

  static final Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginPage(),
    home: (_) => const HomePage(),
    register: (_) => const RegisterPage(),
    forgotPassword: (_) => const ForgotPasswordPage(),
    calendario: (_) => const CalendarPage(),
    lembretes: (_) => const RemindersPage(),
  };
}
