import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'repositories/auth_repository.dart';
import 'repositories/product_repository.dart';
import 'blocs/auth/auth_cubit.dart';
import 'blocs/products/products_cubit.dart';
import 'providers/cart_model.dart';
import 'providers/theme_model.dart';
import 'providers/wishlist_model.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'blocs/auth/auth_state.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => WishlistModel()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthCubit(AuthRepository())),
          BlocProvider(create: (_) => ProductsCubit(ProductRepository())),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeModel>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce Praktikum 4',
      theme: theme.isDarkMode ? ThemeData.dark() : ThemeData.light(),
      // Logika Auth: Jika login berhasil, masuk ke navigasi utama yang ada Navbar-nya
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            return const MainNavigation(); // JANGAN HomeScreen() lagi
          }
          return const LoginScreen();
        },
      ),
    );
  }
}