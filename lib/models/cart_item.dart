import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String title;
  final String restaurant;
  final double price;
  final String img;
  int quantity;

  CartItem({
    required this.id,
    required this.title,
    required this.restaurant,
    required this.price,
    required this.img,
    this.quantity = 1,
  });
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(CartItem item) {
    // Check if item already exists
    int index = _items.indexWhere((i) => i.id == item.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void incrementQty(int index) {
    _items[index].quantity++;
    notifyListeners();
  }

  void decrementQty(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  double get subTotal => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  double get deliveryCharge => _items.isEmpty ? 0 : 10;
  double get discount => _items.isEmpty ? 0 : 10;
  double get total => (subTotal + deliveryCharge - discount).clamp(0, double.infinity);
}

// Global instance for simple state management
final cartProvider = CartProvider();
