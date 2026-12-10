import 'package:flutter/material.dart';
import 'package:rememberme/app_routes.dart';

const routineInk = Color(0xFF142447);
const routineMuted = Color(0xFF5C7196);
const routineBlue = Color(0xFF2868FF);
const routineBackground = Color(0xFFF3F6FC);
const routineBorder = Color(0xFFD8E2F3);

class RoutineShell extends StatelessWidget {
  const RoutineShell({
    required this.selectedIndex,
    required this.child,
    super.key,
  });

  final int selectedIndex;
  final Widget child;

  static const _routes = [
    AppRoutes.home,
    AppRoutes.chat,
    AppRoutes.calendario,
    AppRoutes.lembretes,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: routineBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 20,
        title: const Row(
          children: [
            _BrandMark(),
            SizedBox(width: 10),
            Text(
              'RememberMe',
              style: TextStyle(
                color: routineInk,
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Lembretes',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.lembretes,
              (route) => false,
            ),
            icon: const Icon(Icons.notifications_none_rounded),
            color: routineMuted,
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(top: false, child: child),
      bottomNavigationBar: NavigationBar(
        height: 72,
        selectedIndex: selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE7EEFF),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            _routes[index],
            (route) => false,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome_rounded),
            label: 'Assistente',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendário',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_none_rounded),
            selectedIcon: Icon(Icons.notifications_active_rounded),
            label: 'Lembretes',
          ),
        ],
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFF101A32),
        borderRadius: BorderRadius.circular(9),
      ),
      child: const Icon(
        Icons.auto_awesome_rounded,
        color: Color(0xFF63A3FF),
        size: 23,
      ),
    );
  }
}
