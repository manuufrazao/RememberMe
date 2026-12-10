import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rememberme/app_routes.dart';
import 'package:rememberme/calendar_page.dart';
import 'package:rememberme/chat_page.dart';
import 'package:rememberme/home_page.dart';
import 'package:rememberme/main.dart';
import 'package:rememberme/reminders_page.dart';
import 'package:rememberme/routine_data.dart';

void main() {
  testWidgets('splash opens login and login opens registration', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('RememberMe'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.pumpAndSettle();

    expect(find.text('Bem-vindo de volta'), findsOneWidget);
    await tester.ensureVisible(find.text('Cadastre-se'));
    await tester.tap(find.text('Cadastre-se'));
    await tester.pumpAndSettle();

    expect(find.text('Criar conta'), findsNWidgets(2));
    expect(find.byType(TextFormField), findsNWidgets(4));
  });

  testWidgets('login validates required fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(find.text('Informe seu e-mail.'), findsOneWidget);
    expect(find.text('Informe sua senha.'), findsOneWidget);
  });

  testWidgets('login opens password recovery and validates email', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Esqueceu a senha?'));
    await tester.pumpAndSettle();

    expect(find.text('Recuperar senha'), findsOneWidget);
    await tester.tap(find.text('Enviar link'));
    await tester.pumpAndSettle();

    expect(find.text('Informe seu e-mail.'), findsOneWidget);
  });

  testWidgets('home navigation opens assistant, calendar and reminders', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const HomePage(),
        routes: {
          AppRoutes.chat: (_) => const ChatPage(),
          AppRoutes.calendario: (_) => const CalendarPage(),
          AppRoutes.lembretes: (_) => const RemindersPage(),
        },
      ),
    );

    expect(find.text('Bom dia!'), findsOneWidget);

    await tester.tap(find.text('Assistente'));
    await tester.pumpAndSettle();
    expect(find.text('Estou aqui para ouvir.'), findsOneWidget);

    await tester.tap(find.text('Calendário'));
    await tester.pumpAndSettle();
    expect(find.text('Sua rotina'), findsOneWidget);

    await tester.tap(find.text('Lembretes'));
    await tester.pumpAndSettle();
    expect(find.text('Próximos compromissos'), findsOneWidget);
  });

  testWidgets('home adds a commitment to today', (WidgetTester tester) async {
    addTearDown(
      () => RoutineStore.tasks.removeWhere(
        (task) => task.title == 'Ler por dez minutos',
      ),
    );
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    await tester.tap(find.byTooltip('Adicionar compromisso'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Ler por dez minutos');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Ler por dez minutos'), findsOneWidget);
  });

  testWidgets('assistant listens and suggests a gentle next step', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ChatPage()));

    await tester.enterText(
      find.byType(TextField),
      'Estou cansado e não consigo começar',
    );
    await tester.tap(find.byTooltip('Enviar mensagem'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Faz sentido que seja mais difícil'),
      findsOneWidget,
    );
  });
}
