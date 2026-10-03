import 'package:flutter/material.dart';
import '../splash_page.dart';
// importa suas outras páginas quando criar
// import '../auth/login_page.dart';
// import '../home/home_page.dart';

class AppRoutes {
  static const splash = '/splashlogo';
  static const login = '/login';
  static const home = '/home';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashPage(),
    login: (context) => const LoginPage(), // cria depois
    home: (context) => const HomePage(), // cria depois
  };
}

// Placeholders temporários pra não dar erro enquanto você não cria as páginas
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Login')));
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Home')));
  }
}