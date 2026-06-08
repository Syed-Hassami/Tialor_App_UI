import 'package:flutter/material.dart';
import 'package:tailor_app/Src/Domain/models/Product_Cart.dart/product_cart.dart';

class CartController {
  CartController._();

  static final CartController instance = CartController._();
//this can inform the cart while changing 
  final ValueNotifier<List<CartItem>> cartItems = ValueNotifier([]);
//this can add data in the list while clicking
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

  //for decreasing quantity of an item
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

  //this can remove item from the list
  void removeItem(String id) {
    //remove item from cart
    final currentItems = [...cartItems.value];
    currentItems.removeWhere((item) => item.id == id);
    cartItems.value = currentItems;
  }

  //this can increase the quantity of the items
  int getQuantity(String id) {
    //how many time item is selected
    final index = cartItems.value.indexWhere((item) => item.id == id);
    if (index != -1) {
      return cartItems.value[index].quantity;
    }
    return 0;
  }

  /// this will multiple price with quantity
  double get totalPrice {
    return cartItems.value.fold(0.0, (sum, item) => sum + item.totalPrice);
  }
}
