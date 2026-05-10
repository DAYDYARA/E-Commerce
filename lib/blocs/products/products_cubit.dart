import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/product_repository.dart';
import 'products_state.dart';
import '../../models/product.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepository repo;

  ProductsCubit(this.repo) : super(ProductsInitial());

  // Requirement: API Fetch
  void fetch() async {
    emit(ProductsLoading());
    try {
      final products = await repo.getProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError("Gagal memuat produk: ${e.toString()}"));
    }
  }

  // Requirement: Search
  void search(String query) {
    if (state is ProductsLoaded) {
      final s = state as ProductsLoaded;
      if (query.isEmpty) {
        emit(ProductsLoaded(s.allProducts, filteredProducts: s.allProducts));
      } else {
        final filtered = s.allProducts
            .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
        emit(ProductsLoaded(s.allProducts, filteredProducts: filtered));
      }
    }
  }

  // Requirement: Sort
  void sort(bool asc) {
    if (state is ProductsLoaded) {
      final s = state as ProductsLoaded;
      final sortedList = List<Product>.from(s.filteredProducts);
      
      if (asc) {
        sortedList.sort((a, b) => a.price.compareTo(b.price));
      } else {
        sortedList.sort((a, b) => b.price.compareTo(a.price));
      }
      
      emit(ProductsLoaded(s.allProducts, filteredProducts: sortedList));
    }
  }
}