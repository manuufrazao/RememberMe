import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rememberme/app_routes.dart';
import 'package:rememberme/auth_widgets.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: authBackground,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x664387FF),
                    blurRadius: 38,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                Icons.alarm_rounded,
                color: authBlue,
                size: 112,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'RememberMe',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Lembre-se do que importa.',
              style: TextStyle(color: Color(0xFFB7BFCE), fontSize: 15),
            ),
            SizedBox(height: 32),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: authBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
