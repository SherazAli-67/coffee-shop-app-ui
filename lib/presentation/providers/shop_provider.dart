import 'package:flutter/foundation.dart';

import '../../constants/string_const.dart';
import '../../core/models/cart_item_model.dart';
import '../../core/models/product_model.dart';

class ShopProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = <String>{};
  final List<CartItemModel> _cartItems = <CartItemModel>[];

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);
  int get cartCount =>
      _cartItems.fold(0, (total, item) => total + item.quantity);
  double get cartTotal =>
      _cartItems.fold(0, (total, item) => total + item.lineTotal);

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void toggleFavorite(String productId) {
    if (!_favoriteIds.add(productId)) _favoriteIds.remove(productId);
    notifyListeners();
  }

  void addToCart(ProductModel product, {String size = StringConst.sizeMedium}) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id == product.id && item.size == size,
    );
    if (index == -1) {
      _cartItems.add(CartItemModel(product: product, size: size, quantity: 1));
    } else {
      final current = _cartItems[index];
      _cartItems[index] = current.copyWith(quantity: current.quantity + 1);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
