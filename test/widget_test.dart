
import 'package:flutter_test/flutter_test.dart';
import 'package:sipenduk/main.dart';

void main() {
  testWidgets('Aplikasi Sipenduk dapat dibuka',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(MyApp), findsOneWidget);
  });
}