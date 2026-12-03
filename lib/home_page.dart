import 'package:flutter/material.dart';
import 'package:rememberme/auth_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: authBackground,
      appBar: AppBar(
        backgroundColor: authBackground,
        titleSpacing: 24,
        title: const Row(
          children: [
            Icon(Icons.alarm_rounded, color: authBlue),
            SizedBox(width: 10),
            Text('RememberMe', style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            _HomeTab(
              onOpenCalendar: () => _selectTab(1),
              onOpenTrophies: () => _selectTab(2),
            ),
            const _EmptyTab(
              icon: Icons.calendar_month_rounded,
              title: 'Seu calendário',
              message: 'As datas importantes e os lembretes que você criar aparecerão aqui.',
            ),
            const _EmptyTab(
              icon: Icons.emoji_events_rounded,
              title: 'Seus troféus',
              message: 'Suas conquistas vão aparecer aqui conforme você usar o RememberMe.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        backgroundColor: const Color(0xFF111624),
        indicatorColor: authBlue.withValues(alpha: 0.2),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: _SeesawIcon(color: Color(0xFFB7BFCE)),
            selectedIcon: _SeesawIcon(color: authBlue),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendário',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events_rounded),
            label: 'Troféus',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.onOpenCalendar, required this.onOpenTrophies});

  final VoidCallback onOpenCalendar;
  final VoidCallback onOpenTrophies;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      children: [
        const Text(
          'Olá, que bom ter você aqui!',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Um espaço para guardar o que importa.',
          style: TextStyle(color: Color(0xFFB7BFCE), fontSize: 15),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4387FF), Color(0xFF2756B7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.lightbulb_outline_rounded,
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(height: 20),
              const Text(
                'Não deixe momentos importantes passarem.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Organize suas datas especiais e acompanhe tudo em um só lugar.',
                style: TextStyle(color: Color(0xFFE7EEFF), height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.tonal(
                onPressed: onOpenCalendar,
                style: FilledButton.styleFrom(
                  foregroundColor: const Color(0xFF1E4CA5),
                  backgroundColor: Colors.white,
                ),
                child: const Text('Ver calendário'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Seu espaço',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        _QuickLinkCard(
          icon: Icons.calendar_month_rounded,
          title: 'Calendário',
          subtitle: 'Acesse suas datas importantes',
          onTap: onOpenCalendar,
        ),
        const SizedBox(height: 12),
        _QuickLinkCard(
          icon: Icons.emoji_events_rounded,
          title: 'Troféus',
          subtitle: 'Acompanhe suas conquistas',
          onTap: onOpenTrophies,
        ),
      ],
    );
  }
}

class _EmptyTab extends StatelessWidget {
  const _EmptyTab({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: authBlue.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: authBlue, size: 42),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFFB7BFCE),
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickLinkCard extends StatelessWidget {
  const _QuickLinkCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF151B2A),
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(icon, color: authBlue, size: 28),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Color(0xFFB7BFCE)),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFFB7BFCE),
        ),
      ),
    );
  }
}

class _SeesawIcon extends StatelessWidget {
  const _SeesawIcon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(24, 24),
      painter: _SeesawPainter(color),
    );
  }
}

class _SeesawPainter extends CustomPainter {
  const _SeesawPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(const Offset(3, 8), const Offset(21, 13), paint);
    canvas.drawLine(const Offset(5, 8), const Offset(5, 5), paint);
    canvas.drawLine(const Offset(3.5, 5), const Offset(6.5, 5), paint);
    canvas.drawLine(const Offset(19, 13), const Offset(19, 16), paint);
    canvas.drawLine(const Offset(17.5, 16), const Offset(20.5, 16), paint);

    final support = Path()
      ..moveTo(12, 10.5)
      ..lineTo(8.5, 20)
      ..lineTo(15.5, 20)
      ..close();
    canvas.drawPath(support, paint);
    canvas.drawLine(const Offset(7, 21), const Offset(17, 21), paint);
  }

  @override
  bool shouldRepaint(_SeesawPainter oldDelegate) => oldDelegate.color != color;
}
