// Базовый тест-заглушка
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_06flu/main.dart';

void main() {
  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Мои задачи'), findsOneWidget);
  });
}
