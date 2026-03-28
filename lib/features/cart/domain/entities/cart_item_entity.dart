import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String title;
  final String brand;
  final double price;
  final String image;
  final int quantity;

  const CartItemEntity({
    required this.productId,
    required this.title,
    required this.brand,
    required this.price,
    required this.image,
    required this.quantity,
  });

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      productId: productId,
      title: title,
      brand: brand,
      price: price,
      image: image,
      quantity: quantity ?? this.quantity,
    );
  }

  double get total => price * quantity;

  @override
  List<Object?> get props => [productId, title, brand, price, image, quantity];
}
