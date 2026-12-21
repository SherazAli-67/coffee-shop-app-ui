import '../constants/string_const.dart';
import 'asset_res.dart';
import 'models/category_model.dart';
import 'models/notification_model.dart';
import 'models/product_model.dart';

class AppData {
  static const categories = <CategoryModel>[
    CategoryModel(id: 'cappuccino', label: StringConst.categoryCappuccino),
    CategoryModel(id: 'machiato', label: StringConst.categoryMachiato),
    CategoryModel(id: 'latte', label: StringConst.categoryLatte),
    CategoryModel(id: 'americano', label: StringConst.categoryAmericano),
  ];

  static const products = <ProductModel>[
    ProductModel(
      id: '1',
      name: StringConst.productCappuccino,
      detailName: StringConst.espressoCoffee,
      subtitle: StringConst.withChocolate,
      price: 4.53,
      rating: 4.8,
      detailRating: 4.5,
      reviewCount: 2330,
      image: AssetRes.coffeeCappuccinoChocolate,
      categoryId: 'cappuccino',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '2',
      name: StringConst.productCappuccino,
      detailName: StringConst.productCappuccino,
      subtitle: StringConst.withOatMilk,
      price: 3.90,
      rating: 4.9,
      detailRating: 4.9,
      reviewCount: 1840,
      image: AssetRes.coffeeCappuccinoOat,
      categoryId: 'cappuccino',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '3',
      name: StringConst.productCappuccino,
      detailName: StringConst.productCappuccino,
      subtitle: StringConst.withChocolate,
      price: 4.53,
      rating: 4.5,
      detailRating: 4.5,
      reviewCount: 980,
      image: AssetRes.coffeeHeartArt,
      categoryId: 'cappuccino',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '4',
      name: StringConst.productCappuccino,
      detailName: StringConst.productCappuccino,
      subtitle: StringConst.withOatMilk,
      price: 3.90,
      rating: 4.0,
      detailRating: 4.0,
      reviewCount: 640,
      image: AssetRes.coffeeGreenCup,
      categoryId: 'cappuccino',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '5',
      name: StringConst.categoryMachiato,
      detailName: StringConst.categoryMachiato,
      subtitle: StringConst.withChocolate,
      price: 4.20,
      rating: 4.6,
      detailRating: 4.6,
      reviewCount: 510,
      image: AssetRes.coffeeHeartArt,
      categoryId: 'machiato',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '6',
      name: StringConst.categoryLatte,
      detailName: StringConst.categoryLatte,
      subtitle: StringConst.withOatMilk,
      price: 4.10,
      rating: 4.7,
      detailRating: 4.7,
      reviewCount: 720,
      image: AssetRes.coffeeCappuccinoOat,
      categoryId: 'latte',
      description: StringConst.descriptionFull,
    ),
    ProductModel(
      id: '7',
      name: StringConst.categoryAmericano,
      detailName: StringConst.categoryAmericano,
      subtitle: StringConst.withChocolate,
      price: 3.75,
      rating: 4.4,
      detailRating: 4.4,
      reviewCount: 430,
      image: AssetRes.coffeeGreenCup,
      categoryId: 'americano',
      description: StringConst.descriptionFull,
    ),
  ];

  static const notifications = <NotificationModel>[
    NotificationModel(
      id: 'n1',
      title: StringConst.orderConfirmed,
      body: StringConst.onboardingBody,
    ),
  ];

  static ProductModel? productById(String id) {
    for (final product in products) {
      if (product.id == id) return product;
    }
    return null;
  }
}
