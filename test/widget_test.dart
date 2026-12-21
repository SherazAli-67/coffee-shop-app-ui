import 'package:coffee_shop_app/constants/string_const.dart';
import 'package:coffee_shop_app/main.dart';
import 'package:coffee_shop_app/routing/router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUp(() => AppRouter.router.go(AppRouter.onboarding));

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MyApp());
  }

  testWidgets('onboarding route is the initial screen', (tester) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();
    expect(find.text(StringConst.onboardingTitle), findsOneWidget);
    expect(find.text(StringConst.getStarted), findsOneWidget);
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('get started navigates to home', (tester) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.getStarted));
    await tester.pumpAndSettle();
    expect(find.text(StringConst.locationValue), findsOneWidget);
    expect(find.text(StringConst.searchHint), findsOneWidget);
    await tester.tap(find.text(StringConst.categoryMachiato));
    await tester.pumpAndSettle();
    expect(find.text(StringConst.categoryMachiato), findsWidgets);
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('home product opens detail screen', (tester) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.getStarted));
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.productCappuccino).first);
    await tester.pumpAndSettle();
    expect(find.text(StringConst.espressoCoffee), findsOneWidget);
    expect(find.textContaining('4.5'), findsWidgets);
    expect(find.text(StringConst.buyNow), findsOneWidget);
    await tester.ensureVisible(find.textContaining(StringConst.readMore));
    await tester.tap(find.textContaining(StringConst.readMore));
    await tester.pumpAndSettle();
    expect(find.textContaining(StringConst.readLess), findsOneWidget);
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('detail size and buy now reach the cart', (tester) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.getStarted));
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.productCappuccino).first);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.sizeLarge));
    await tester.pumpAndSettle();
    await tester.tap(find.text(StringConst.buyNow));
    await tester.pumpAndSettle();
    expect(find.text(StringConst.cartTitle), findsOneWidget);
    expect(find.text(StringConst.espressoCoffee), findsOneWidget);
  });
}
