import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String title;
  final String brand;
  final int categoryId;
  final double price;
  final int discount;
  final String? badge;
  final int stock;
  final List<String> images;
  final String description;
  final Map<String, dynamic> specs;
  final double ratingAverage;
  final int ratingCount;
  final int popularity;
  final String? categoryName;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.brand,
    required this.categoryId,
    required this.price,
    required this.discount,
    this.badge,
    required this.stock,
    required this.images,
    required this.description,
    required this.specs,
    required this.ratingAverage,
    required this.ratingCount,
    required this.popularity,
    this.categoryName,
  });

  double get discountedPrice => price * (1 - (discount / 100));

  @override
  List<Object?> get props => [
        id,
        title,
        brand,
        categoryId,
        price,
        discount,
        badge,
        stock,
        images,
        description,
        specs,
        ratingAverage,
        ratingCount,
        popularity,
        categoryName,
      ];
}
