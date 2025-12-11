import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nikey/features/products/domain/entities/product_entity.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';
import 'package:nikey/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:nikey/features/products/domain/usecases/search_products_usecase.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetAllProducts getAllProducts;
  final SearchProductsU searchProducts;

  ProductBloc(this.getAllProducts, this.searchProducts)
      : super(ProductLoading()) {
    on<LoadProducts>(_loadAll);
    on<SearchProducts>(_search);
  }

  Future<void> _loadAll(
      LoadProducts event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    try {
      // ۱ بار API call
      final all = await getAllProducts(SortType.latest);

      final latest = all;

      final highToLow = [...all]
        ..sort((a, b) => b.price.compareTo(a.price));

      final lowToHigh = [...all]
        ..sort((a, b) => a.price.compareTo(b.price));

      emit(ProductLoaded(
        latest: latest,
        highToLow: highToLow,
        lowToHigh: lowToHigh,
      ));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }

  Future<void> _search(
      SearchProducts event, Emitter<ProductState> emit) async {
    emit(ProductLoading());

    try {
      final result = await searchProducts(event.query);

      emit(ProductLoaded(
        latest: result,
        highToLow: result,
        lowToHigh: result,
      ));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }
}
