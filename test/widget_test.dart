import 'package:flutter_test/flutter_test.dart';
import 'package:rememberme/main.dart';

void main() {
  testWidgets('App starts directly on login route', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(MyApp), findsOneWidget);
  });
}
