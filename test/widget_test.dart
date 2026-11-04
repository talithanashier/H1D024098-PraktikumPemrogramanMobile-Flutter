import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mobile1/main.dart';

void main() {
  testWidgets('Menu utama tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Menu Modul 2'), findsOneWidget);
  });
}