import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  final Map<String, CartItem> items = {};

  void addItem(Product product) {
    if (items.containsKey(product.id)) {
      items[product.id]!.quantity++;
    } else {
      items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void updateQuantity(String id, int newQuantity) {
    if (!items.containsKey(id)) return;

    if (newQuantity <= 0) {
      removeItem(id);
      return;
    }

    items[id]!.quantity = newQuantity;
    notifyListeners();
  }

  void removeItem(String id) {
    items.remove(id);
    notifyListeners();
  }

  void clear() {
    items.clear();
    notifyListeners();
  }

  double get total {
    double sum = 0;
    for (var item in items.values) {
      sum += item.totalPrice;
    }
    return sum;
  }
}
