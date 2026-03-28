import 'package:equatable/equatable.dart';
import '../../../domain/entities/product_entity.dart';

abstract class ProductListState extends Equatable {
  const ProductListState();

  @override
  List<Object?> get props => [];
}

class ProductListInitial extends ProductListState {}

class ProductListLoading extends ProductListState {}

class ProductListLoaded extends ProductListState {
  final List<ProductEntity> products;
  final bool hasMore;
  final int currentPage;

  const ProductListLoaded({
    required this.products,
    this.hasMore = false,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [products, hasMore, currentPage];
}

class ProductListError extends ProductListState {
  final String message;
  const ProductListError(this.message);
  @override
  List<Object?> get props => [message];
}
