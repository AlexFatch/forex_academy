import 'package:flutter_test/flutter_test.dart';
import 'package:forex_academy_mobile/main.dart';

void main() {
  testWidgets('shows the mobile client foundation', (tester) async {
    await tester.pumpWidget(const ProductApp());
    expect(find.text('Forex Academy mobile foundation'), findsOneWidget);
  });
}
