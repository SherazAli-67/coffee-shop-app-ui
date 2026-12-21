import 'product_model.dart';

class CartItemModel {
  const CartItemModel({
    required this.product,
    required this.size,
    required this.quantity,
  });

  final ProductModel product;
  final String size;
  final int quantity;

  CartItemModel copyWith({int? quantity}) {
    return CartItemModel(
      product: product,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }

  double get lineTotal => product.price * quantity;
}
