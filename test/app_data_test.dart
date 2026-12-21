import 'package:coffee_shop_app/core/app_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('app data exposes designed coffee products and categories', () {
    expect(AppData.categories, hasLength(4));
    expect(AppData.products, isNotEmpty);
    expect(AppData.productById('1')?.formattedPrice, '\$ 4.53');
    expect(AppData.productById('1')?.detailName, 'Espresso Coffee');
    expect(AppData.productById('missing'), isNull);
    expect(AppData.notifications, isNotEmpty);
  });
}
