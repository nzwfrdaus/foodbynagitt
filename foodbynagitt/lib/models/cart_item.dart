import 'menu_model.dart';

class CartItem {
  final MenuModel menu;
  final int quantity;

  CartItem({
    required this.menu,
    required this.quantity,
  });

  int get totalPrice => menu.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      menu: menu,
      quantity: quantity ?? this.quantity,
    );
  }
}
