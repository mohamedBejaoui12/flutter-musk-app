import 'package:equatable/equatable.dart';

abstract class ProductListEvent extends Equatable {
  const ProductListEvent();

  @override
  List<Object?> get props => [];
}

class FetchProducts extends ProductListEvent {
  final int page;
  final String? search;
  final String? category;
  final double? minPrice;
  final double? maxPrice;

  const FetchProducts({
    this.page = 1,
    this.search,
    this.category,
    this.minPrice,
    this.maxPrice,
  });

  @override
  List<Object?> get props => [page, search, category, minPrice, maxPrice];
}

class SearchProducts extends ProductListEvent {
  final String query;
  const SearchProducts(this.query);
  @override
  List<Object?> get props => [query];
}
