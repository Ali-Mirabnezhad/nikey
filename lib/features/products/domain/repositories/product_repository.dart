
import 'package:nikey/features/products/domain/entities/product_entity.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';

// final httpClient = Dio(BaseOptions(baseUrl: 'https://fapi.7learn.com/api/v1/'));
// final productRespository = ProductRepositoryImpl(ProductRemoteDataSourceImpl(httpClient));
abstract class ProductRepository {

  Future<List<ProductEntity>> getAll(SortType sort);
  Future<List<ProductEntity>> search(String query);
}