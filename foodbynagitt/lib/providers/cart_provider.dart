import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/menu_model.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  List<CartItem> lastItems = [];
  int lastTotal = 0;

  void addToCart(MenuModel menu, int quantity) {
    final index = state.indexWhere((e) => e.menu.id == menu.id);

    if (index != -1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            state[i].copyWith(
              quantity: state[i].quantity + quantity,
            )
          else
            state[i],
      ];
    } else {
      state = [
        ...state,
        CartItem(menu: menu, quantity: quantity),
      ];
    }

    _debugCart();
  }

  void increment(MenuModel menu) {
    final index = state.indexWhere((e) => e.menu.id == menu.id);
    if (index == -1) return;

    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index)
          state[i].copyWith(quantity: state[i].quantity + 1)
        else
          state[i],
    ];

    _debugCart();
  }

  void decrement(MenuModel menu) {
    final index = state.indexWhere((e) => e.menu.id == menu.id);
    if (index == -1) return;

    if (state[index].quantity > 1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            state[i].copyWith(quantity: state[i].quantity - 1)
          else
            state[i],
      ];
    } else {
      removeItem(menu);
    }

    _debugCart();
  }

  void removeItem(MenuModel menu) {
    state = state.where((e) => e.menu.id != menu.id).toList();
    _debugCart();
  }

  int get totalPrice => state.fold(0, (sum, item) => sum + item.totalPrice);

  void confirmOrder() {
    lastItems = state.map((e) => e.copyWith()).toList();
    lastTotal = totalPrice;
    state = [];
  }

  void _debugCart() {
    debugPrint('🛒 CART UPDATE');
    for (final item in state) {
      debugPrint(
        '- ${item.menu.name} | id: ${item.menu.id} | qty: ${item.quantity} | subtotal: ${item.totalPrice}',
      );
    }
    debugPrint('TOTAL: $totalPrice');
  }
}
