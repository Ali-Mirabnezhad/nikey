import 'package:nikey/features/products/domain/entities/product_entity.dart';
import 'package:nikey/features/products/domain/repositories/product_repository.dart';

class SearchProductsU{

  final ProductRepository productRepository;

  SearchProductsU(this.productRepository);

  Future<List<ProductEntity>> call(String query){
    return productRepository.search(query);
  }
}