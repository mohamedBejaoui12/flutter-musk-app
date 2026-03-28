import 'package:musk_app/core/state/simple_bloc.dart';
import '../../../domain/usecases/get_product_detail_usecase.dart';
import 'product_detail_event.dart';
import 'product_detail_state.dart';

class ProductDetailBloc extends SimpleBloc<ProductDetailState, ProductDetailEvent> {
  final GetProductDetailUseCase getProductDetailUseCase;

  ProductDetailBloc({required this.getProductDetailUseCase}) : super(ProductDetailInitial());

  @override
  Future<void> add(ProductDetailEvent event) async {
    if (event is LoadProductDetail) {
      await _onLoadProductDetail(event);
    }
  }

  Future<void> _onLoadProductDetail(LoadProductDetail event) async {
    emit(ProductDetailLoading());
    final result = await getProductDetailUseCase(event.id);
    result.fold(
      (failure) => emit(ProductDetailError(failure.message)),
      (product) => emit(ProductDetailLoaded(product)),
    );
  }
}
