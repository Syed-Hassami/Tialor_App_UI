import 'package:flutter/material.dart';
import 'package:tailor_app/screens/Domain/models/Product_Cart.dart/product_cart.dart';

class CartController {
  CartController._();

  static final CartController instance = CartController._();

  /// VALUE NOTIFIER use for notify value
  final ValueNotifier<List<CartItem>> cartItems = ValueNotifier([]);

  /// ADD ITEM when click on pluscontainer
  void addItem(CartItem item) {
    final currentItems = [...cartItems.value];

    final index = currentItems.indexWhere((element) => element.id == item.id);

    if (index != -1) {
      currentItems[index].quantity++;
    } else {
      currentItems.add(item);
    }
    cartItems.value = currentItems;
  }

  /// DECREASE ITEM when click on minuscontainer
  void decreaseItem(String id) {
    final currentItems = [...cartItems.value];
    final index = currentItems.indexWhere((item) => item.id == id);
    if (index != -1) {
      if (currentItems[index].quantity > 1) {
        currentItems[index].quantity--;
      } else {
        currentItems.removeAt(index);
      }
    }
    cartItems.value = currentItems;
  }

  /// REMOVE ITEM its for dismissible widget to remove item completly from cart
  void removeItem(String id) {
    final currentItems = [...cartItems.value];
    currentItems.removeWhere((item) => item.id == id);
    cartItems.value = currentItems;
  }

  /// GET QUANTITY its for which number of item is clicked and how many time
  int getQuantity(String id) {
    final index = cartItems.value.indexWhere((item) => item.id == id);
    if (index != -1) {
      return cartItems.value[index].quantity;
    }
    return 0;
  }
}
