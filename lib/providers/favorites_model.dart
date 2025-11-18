import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  bool isFavorite(Product product) {
    return _items.contains(product);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _items.remove(product);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }
}