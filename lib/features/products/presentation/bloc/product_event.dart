part of 'product_bloc.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}
class LoadProducts extends ProductEvent{
final SortType sort;

  LoadProducts(this.sort);
    @override
  List<Object> get props => [sort];
}

class SearchProducts extends ProductEvent{

  final String query;

  SearchProducts(this.query);
    @override
  List<Object> get props => [query];
}

