import 'package:coffee_shop_app/constants/string_const.dart';
import 'package:coffee_shop_app/core/app_data.dart';
import 'package:coffee_shop_app/presentation/widgets/app_bottom_nav.dart';
import 'package:coffee_shop_app/presentation/widgets/primary_button.dart';
import 'package:coffee_shop_app/presentation/widgets/product_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('primary button shows label and handles taps', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            label: StringConst.getStarted,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );
    expect(find.text(StringConst.getStarted), findsOneWidget);
    await tester.tap(find.text(StringConst.getStarted));
    expect(tapped, isTrue);
  });

  testWidgets('product card shows designed coffee details', (tester) async {
    final product = AppData.products.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: ProductCard(product: product, onTap: () {}, onAdd: () {}),
          ),
        ),
      ),
    );
    expect(find.text(product.name), findsOneWidget);
    expect(find.text(product.subtitle), findsOneWidget);
    expect(find.text(product.formattedPrice), findsOneWidget);
  });

  testWidgets('bottom nav reports the selected tab', (tester) async {
    var index = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: AppBottomNav(
            currentIndex: 0,
            onTap: (value) => index = value,
          ),
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel(StringConst.cartTab));
    expect(index, 2);
  });
}
