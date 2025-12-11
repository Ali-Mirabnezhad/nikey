import 'package:nikey/features/products/domain/entities/product_sort.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProductEntity>> getAll(SortType sort) async {
    final models = await remoteDataSource.getProducts(sort);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<ProductEntity>> search(String query) async {
    final models = await remoteDataSource.search(query);
    return models.map((m) => m.toEntity()).toList();
  }
  
 
}