import 'package:musk_app/core/state/simple_bloc.dart';
import '../../../domain/usecases/get_products_usecase.dart';
import 'product_list_event.dart';
import 'product_list_state.dart';

class ProductListBloc extends SimpleBloc<ProductListState, ProductListEvent> {
  final GetProductsUseCase getProductsUseCase;

  ProductListBloc({required this.getProductsUseCase}) : super(ProductListInitial());

  @override
  Future<void> add(ProductListEvent event) async {
    if (event is FetchProducts) {
      await _onFetchProducts(event);
      return;
    }
    if (event is SearchProducts) {
      await _onSearchProducts(event);
    }
  }

  Future<void> _onFetchProducts(FetchProducts event) async {
    if (event.page == 1) emit(ProductListLoading());
    
    final result = await getProductsUseCase(
      page: event.page,
      search: event.search,
      category: event.category,
      minPrice: event.minPrice,
      maxPrice: event.maxPrice,
    );

    result.fold(
      (failure) => emit(ProductListError(failure.message)),
      (products) => emit(
        ProductListLoaded(
          products: products,
          hasMore: products.length >= 20, // Simple heuristic for now
          currentPage: event.page,
        ),
      ),
    );
  }

  Future<void> _onSearchProducts(SearchProducts event) async {
    add(FetchProducts(search: event.query));
  }
}
