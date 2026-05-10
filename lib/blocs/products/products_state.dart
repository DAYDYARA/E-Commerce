import '../../models/product.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Product> allProducts; // Data asli dari repository
  final List<Product> filteredProducts; // Data yang ditampilkan ke UI

  // Constructor ini otomatis menyamakan filteredProducts dengan allProducts jika tidak diisi
  ProductsLoaded(this.allProducts, {List<Product>? filteredProducts})
      : filteredProducts = filteredProducts ?? allProducts;
}

class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}