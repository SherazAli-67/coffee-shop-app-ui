class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    required this.detailName,
    required this.subtitle,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.image,
    required this.categoryId,
    required this.description,
  });

  final String id;
  final String name;
  final String detailName;
  final String subtitle;
  final double price;
  final double rating;
  final int reviewCount;
  final String image;
  final String categoryId;
  final String description;

  String get formattedPrice => '\$ ${price.toStringAsFixed(2)}';
  String get formattedRating => rating.toStringAsFixed(1);
}
