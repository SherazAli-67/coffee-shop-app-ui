import 'package:flutter/foundation.dart';

import '../../constants/string_const.dart';

class DetailProvider extends ChangeNotifier {
  String _selectedSize = StringConst.sizeMedium;
  bool _descriptionExpanded = false;

  String get selectedSize => _selectedSize;
  bool get descriptionExpanded => _descriptionExpanded;

  void selectSize(String size) {
    if (_selectedSize == size) return;
    _selectedSize = size;
    notifyListeners();
  }

  void toggleDescription() {
    _descriptionExpanded = !_descriptionExpanded;
    notifyListeners();
  }
}
