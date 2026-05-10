import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi4/providers/cart_model.dart'; // Sesuaikan dengan nama projectmu
import 'package:aplikasi4/models/product.dart';

void main() {
  group('Cart Model Tests', () {
    test('Initial cart should be empty', () {
      expect(CartModel().items.length, 0);
    });

    test('Adding product should increase cart items', () {
      final cart = CartModel();
      final p = Product(id: "1", name: "Test", price: 10.0, imageUrl: "", description: "");
      
      cart.addItem(p);
      expect(cart.items.length, 1);
      expect(cart.totalPrice, 10.0);
    });

    test('Updating quantity should change total price', () {
      final cart = CartModel();
      final p = Product(id: "1", name: "Test", price: 10.0, imageUrl: "", description: "");
      
      cart.addItem(p);
      cart.updateQuantity("1", true); // Jadi 2 barang
      expect(cart.items[0].quantity, 2);
      expect(cart.totalPrice, 20.0);
    });
  });
}