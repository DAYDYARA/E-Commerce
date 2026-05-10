// lib/repositories/product_repository.dart
import '../models/product.dart';

class ProductRepository {
  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Product(id: "1", name: "Backpack Pro", price: 50.0, imageUrl: "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg", description: "Tas punggung premium."),
      Product(id: "2", name: "Casual T-Shirt", price: 20.0, imageUrl: "https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg", description: "Kaos harian."),
      Product(id: "3", name: "Cotton Jacket", price: 80.0, imageUrl: "https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg", description: "Jaket katun."),
      Product(id: "4", name: "Slim Fit Shirt", price: 25.0, imageUrl: "https://fakestoreapi.com/img/71YXzeWusdL._AC_UY879_.jpg", description: "Kemeja slim."),
      Product(id: "5", name: "Hard Drive 1TB", price: 65.0, imageUrl: "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg", description: "HDD Eksternal."),
      Product(id: "6", name: "Gaming Monitor", price: 299.0, imageUrl: "https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg", description: "Monitor 4K."),
      Product(id: "7", name: "Leather Jacket", price: 120.0, imageUrl: "https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg", description: "Jaket kulit."),
      Product(id: "8", name: "Mens Casual", price: 45.0, imageUrl: "https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg", description: "Pakaian santai."),
    ];
  }
}