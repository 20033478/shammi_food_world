import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/food_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get total => _items.isEmpty ? 0.0 : subtotal + 3.99;

  void addItem(FoodItem foodItem) {
    final index = _items.indexWhere((e) => e.foodItem.id == foodItem.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(foodItem: foodItem));
    }
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((e) => e.foodItem.id == id);
    notifyListeners();
  }

  void incrementQty(String id) {
    final index = _items.indexWhere((e) => e.foodItem.id == id);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQty(String id) {
    final index = _items.indexWhere((e) => e.foodItem.id == id);
    if (index >= 0) {
      if (_items[index].quantity <= 1) {
        _items.removeAt(index);
      } else {
        _items[index].quantity--;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
