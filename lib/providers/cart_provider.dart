import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/dish.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;
  
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount => _items.fold(0, (sum, item) => sum + item.totalPrice);

  void addItem(Dish dish) {
    final index = _items.indexWhere((item) => item.dish.id == dish.id);
    
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(dish: dish));
    }
    notifyListeners();
  }

  void removeItem(String dishId) {
    final index = _items.indexWhere((item) => item.dish.id == dishId);
    
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeItemCompletely(String dishId) {
    _items.removeWhere((item) => item.dish.id == dishId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(String dishId) {
    return _items.any((item) => item.dish.id == dishId);
  }

  int getItemQuantity(String dishId) {
    final item = _items.firstWhere(
      (item) => item.dish.id == dishId,
      orElse: () => CartItem(dish: Dish(
        id: '', name: '', description: '', price: 0, 
        imageUrl: '', restaurantId: ''
      )),
    );
    return item.quantity;
  }
}