import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.title,
    required super.brand,
    required super.categoryId,
    required super.price,
    required super.discount,
    super.badge,
    required super.stock,
    required super.images,
    required super.description,
    required super.specs,
    required super.ratingAverage,
    required super.ratingCount,
    required super.popularity,
    super.categoryName,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      brand: json['brand'] as String,
      categoryId: json['category_id'] as int,
      price: (json['price'] as num).toDouble(),
      discount: json['discount'] as int? ?? 0,
      badge: json['badge'] as String?,
      stock: json['stock'] as int? ?? 0,
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] as String? ?? '',
      specs: Map<String, dynamic>.from(json['specs'] ?? {}),
      ratingAverage: (json['rating_average'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['rating_count'] as int? ?? 0,
      popularity: json['popularity'] as int? ?? 0,
      categoryName: json['categories'] != null ? json['categories']['name'] as String? : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'brand': brand,
      'category_id': categoryId,
      'price': price,
      'discount': discount,
      'badge': badge,
      'stock': stock,
      'images': images,
      'description': description,
      'specs': specs,
      'rating_average': ratingAverage,
      'rating_count': ratingCount,
      'popularity': popularity,
    };
  }
}
