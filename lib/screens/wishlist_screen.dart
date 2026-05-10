import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_model.dart';
import '../blocs/products/products_cubit.dart';
import '../blocs/products/products_state.dart';
import '../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistIds = context.watch<WishlistModel>().wishlistIds;

    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist")),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoaded) {
            final favorites = state.allProducts
                .where((p) => wishlistIds.contains(p.id))
                .toList();

            if (favorites.isEmpty) {
              return const Center(child: Text("Belum ada produk favorit"));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85, // Samakan dengan Home agar rapi
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, i) => ProductCard(product: favorites[i]),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}