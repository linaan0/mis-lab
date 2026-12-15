import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Exam list screen shows title and total count',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 231123'), findsOneWidget);
    expect(find.text('Вкупно испити'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
  });
}
