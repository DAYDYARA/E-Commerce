import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  // Hanya menghitung harga barang yang dicentang
  double get totalPrice => _items
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + (item.price * item.quantity));

  void addItem(Product product) {
    final index = _items.indexWhere((i) => i.id == product.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(
        id: product.id,
        name: product.name,
        price: product.price,
        imageUrl: product.imageUrl,
      ));
    }
    notifyListeners();
  }

  void toggleSelection(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].isSelected = !_items[index].isSelected;
      notifyListeners();
    }
  }

  void updateQuantity(String id, bool isIncrement) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      if (isIncrement) {
        _items[index].quantity++;
      } else if (_items[index].quantity > 1) {
        _items[index].quantity--;
      }
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void removeSelected() {
    // Hanya menghapus item yang isSelected == true
    _items.removeWhere((item) => item.isSelected);
    notifyListeners();
  }
}