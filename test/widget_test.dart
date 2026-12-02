import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rememberme/home_page.dart';
import 'package:rememberme/main.dart';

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

  testWidgets('home bottom navigation opens calendar and trophy tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Um espaço para guardar o que importa.'), findsOneWidget);

    await tester.tap(find.text('Calendário').last);
    await tester.pumpAndSettle();
    expect(find.text('Seu calendário'), findsOneWidget);

    await tester.tap(find.text('Troféus').last);
    await tester.pumpAndSettle();
    expect(find.text('Seus troféus'), findsOneWidget);
  });
}
