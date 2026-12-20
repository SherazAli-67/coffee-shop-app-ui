import 'package:coffee_shop_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('starter architecture smoke test', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.textContaining('Coffee Shop App'), findsOneWidget);
  });
}
