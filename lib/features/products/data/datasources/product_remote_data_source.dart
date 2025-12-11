import 'package:nikey/features/products/data/models/product_model.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';

abstract class ProductRemoteDataSource {
Future<List<ProductModel>> getProducts(SortType sort);
Future<List<ProductModel>> search(String query);

}