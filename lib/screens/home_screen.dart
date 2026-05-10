import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import '../blocs/products/products_cubit.dart';
import '../blocs/products/products_state.dart';
import '../providers/cart_model.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Memanggil method .fetch() sesuai definisi di Cubit
    context.read<ProductsCubit>().fetch();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(
        title: _isSearching 
          ? TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(hintText: "Search...", border: InputBorder.none),
              onChanged: (v) => context.read<ProductsCubit>().search(v), // Memanggil .search()
            )
          : const Text("Store"),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() => _isSearching = !_isSearching);
              if (!_isSearching) {
                _searchController.clear();
                context.read<ProductsCubit>().search(""); // Reset search
              }
            },
          ),
          PopupMenuButton<bool>(
            icon: const Icon(Icons.sort),
            onSelected: (v) => context.read<ProductsCubit>().sort(v), // Memanggil .sort()
            itemBuilder: (_) => [
              const PopupMenuItem(value: true, child: Text("Price: Low to High")),
              const PopupMenuItem(value: false, child: Text("Price: High to Low")),
            ],
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
              ),
              if (cart.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text("${cart.items.length}", style: const TextStyle(fontSize: 10, color: Colors.white)),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
        ],
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoading) return const Center(child: CircularProgressIndicator());
          if (state is ProductsLoaded) {
            if (state.filteredProducts.isEmpty) return const Center(child: Text("No products found"));
            return GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85, // Agar card tidak terlalu panjang ke bawah
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: state.filteredProducts.length,
              itemBuilder: (context, i) => ProductCard(product: state.filteredProducts[i]),
            );
          }
          if (state is ProductsError) return Center(child: Text(state.message));
          return const SizedBox();
        },
      ),
    );
  }
}