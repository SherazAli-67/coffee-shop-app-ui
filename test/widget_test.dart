import 'package:coffee_shop_app/constants/string_const.dart';
import 'package:coffee_shop_app/main.dart';
import 'package:coffee_shop_app/routing/router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => AppRouter.router.go(AppRouter.onboarding));

  testWidgets('onboarding route is the initial screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text(StringConst.onboardingTitle), findsOneWidget);
    expect(find.text(StringConst.getStarted), findsOneWidget);
  });

  testWidgets('get started navigates to home placeholder', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.getStarted));
    await tester.pumpAndSettle();
    expect(find.text(StringConst.homePlaceholder), findsOneWidget);
  });

  testWidgets('home placeholder navigates to detail placeholder', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.getStarted));
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.openDetail));
    await tester.pumpAndSettle();
    expect(find.text('${StringConst.detailPlaceholder} 1'), findsOneWidget);
  });
}
