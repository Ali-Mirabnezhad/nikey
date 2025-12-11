import 'package:nikey/features/products/domain/entities/product_entity.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';
import 'package:nikey/features/products/domain/repositories/product_repository.dart';

class GetAllProducts {
  final ProductRepository repository;
  GetAllProducts(this.repository);

  Future<List<ProductEntity>> call(SortType sort) {
    return repository.getAll(sort);
  }
}