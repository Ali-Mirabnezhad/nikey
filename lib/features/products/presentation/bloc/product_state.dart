part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();
  
  @override
  List<Object> get props => [];
}

 class ProductLoading extends ProductState {}
class ProductLoaded extends ProductState{
   final List<ProductEntity> latest;
  final List<ProductEntity> highToLow;
  final List<ProductEntity> lowToHigh;

  ProductLoaded({required this.latest, required this.highToLow, required this.lowToHigh});

 



    @override
  List<Object> get props => [latest, highToLow, lowToHigh];
}
class ProductError extends ProductState{
  final String message ;

  ProductError({required this.message});

    @override
  List<Object> get props => [message];

}
