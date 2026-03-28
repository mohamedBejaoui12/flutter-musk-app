import 'dart:convert';
import 'package:musk_app/core/state/simple_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/cart_item_entity.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends SimpleBloc<CartState, CartEvent> {
  final SharedPreferences sharedPreferences;

  CartBloc({required this.sharedPreferences}) : super(const CartState(items: [])) {
    add(LoadCart());
  }

  @override
  Future<void> add(CartEvent event) async {
    if (event is LoadCart) {
      _onLoadCart(event);
      return;
    }
    if (event is AddToCart) {
      _onAddToCart(event);
      return;
    }
    if (event is RemoveFromCart) {
      _onRemoveFromCart(event);
      return;
    }
    if (event is UpdateQuantity) {
      _onUpdateQuantity(event);
      return;
    }
    if (event is ClearCart) {
      _onClearCart(event);
    }
  }

  void _onLoadCart(LoadCart event) {
    final cartJson = sharedPreferences.getString(AppConstants.cartKey);
    if (cartJson != null) {
      final List<dynamic> decoded = jsonDecode(cartJson);
      final items = decoded.map((item) => CartItemEntity(
        productId: item['productId'],
        title: item['title'],
        brand: item['brand'],
        price: item['price'].toDouble(),
        image: item['image'],
        quantity: item['quantity'],
      )).toList();
      emit(CartState(items: items));
    }
  }

  void _saveCart(List<CartItemEntity> items) {
    final cartJson = jsonEncode(items.map((item) => {
      'productId': item.productId,
      'title': item.title,
      'brand': item.brand,
      'price': item.price,
      'image': item.image,
      'quantity': item.quantity,
    }).toList());
    sharedPreferences.setString(AppConstants.cartKey, cartJson);
  }

  void _onAddToCart(AddToCart event) {
    final index = state.items.indexWhere((i) => i.productId == event.item.productId);
    List<CartItemEntity> newItems;
    if (index != -1) {
      newItems = List.from(state.items);
      final existingItem = newItems[index];
      newItems[index] = existingItem.copyWith(quantity: existingItem.quantity + event.item.quantity);
    } else {
      newItems = [...state.items, event.item];
    }
    emit(CartState(items: newItems));
    _saveCart(newItems);
  }

  void _onRemoveFromCart(RemoveFromCart event) {
    final newItems = state.items.where((i) => i.productId != event.productId).toList();
    emit(CartState(items: newItems));
    _saveCart(newItems);
  }

  void _onUpdateQuantity(UpdateQuantity event) {
    final newItems = state.items.map((i) {
      if (i.productId == event.productId) {
        return i.copyWith(quantity: event.quantity);
      }
      return i;
    }).toList();
    emit(CartState(items: newItems));
    _saveCart(newItems);
  }

  void _onClearCart(ClearCart event) {
    emit(const CartState(items: []));
    sharedPreferences.remove(AppConstants.cartKey);
  }
}
