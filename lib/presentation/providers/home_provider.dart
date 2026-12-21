import 'package:flutter/foundation.dart';

import '../../core/app_data.dart';
import '../../core/models/product_model.dart';

class HomeProvider extends ChangeNotifier {
  String _selectedCategoryId = AppData.categories.first.id;
  String _query = '';

  String get selectedCategoryId => _selectedCategoryId;
  String get query => _query;

  List<ProductModel> get visibleProducts {
    return AppData.products.where((product) {
      final matchesCategory = product.categoryId == _selectedCategoryId;
      final matchesQuery =
          _query.isEmpty ||
          product.name.toLowerCase().contains(_query.toLowerCase()) ||
          product.subtitle.toLowerCase().contains(_query.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void selectCategory(String categoryId) {
    if (_selectedCategoryId == categoryId) return;
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void updateQuery(String value) {
    if (_query == value) return;
    _query = value;
    notifyListeners();
  }
}
