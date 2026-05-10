class CartItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl; // Tambahkan ini
  int quantity;
  bool isSelected; // Tambahkan ini untuk centang

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
    this.isSelected = true,
  });
}