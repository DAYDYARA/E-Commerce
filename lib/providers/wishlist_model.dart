import 'package:flutter/material.dart';

class WishlistModel extends ChangeNotifier {
  final Set<String> _wishlistIds = {};
  Set<String> get wishlistIds => _wishlistIds;

  void toggleFavorite(String id) {
    _wishlistIds.contains(id) ? _wishlistIds.remove(id) : _wishlistIds.add(id);
    notifyListeners();
  }
}