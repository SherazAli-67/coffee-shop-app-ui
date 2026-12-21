import 'package:coffee_shop_app/core/app_data.dart';
import 'package:coffee_shop_app/presentation/providers/detail_provider.dart';
import 'package:coffee_shop_app/presentation/providers/home_provider.dart';
import 'package:coffee_shop_app/presentation/providers/shop_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('shop provider tracks favorites and cart items', () {
    final shop = ShopProvider();
    final product = AppData.products.first;
    shop.toggleFavorite(product.id);
    expect(shop.isFavorite(product.id), isTrue);
    shop.addToCart(product);
    shop.addToCart(product);
    expect(shop.cartCount, 2);
    shop.clearCart();
    expect(shop.cartItems, isEmpty);
  });

  test('home provider filters by category', () {
    final home = HomeProvider();
    expect(home.visibleProducts, isNotEmpty);
    home.selectCategory('latte');
    expect(
      home.visibleProducts.every((item) => item.categoryId == 'latte'),
      isTrue,
    );
  });

  test('detail provider updates size and description state', () {
    final detail = DetailProvider();
    expect(detail.selectedSize, 'M');
    detail.selectSize('L');
    expect(detail.selectedSize, 'L');
    detail.toggleDescription();
    expect(detail.descriptionExpanded, isTrue);
  });
}
