import 'package:dio/dio.dart';
import 'package:nikey/core/network/base_remote_data_source.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';
import 'product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRemoteDataSourceImpl extends BaseRemoteDataSource
    implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getProducts(SortType sort) async {
    try {
      final response = await dio.get(
        'product/list?=$sort',
      );

      handleResponse(response);

      final list = (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();

      return list;
    } on DioException catch (e) {
      handleDioError(e);
    }
  }

  @override
  Future<List<ProductModel>> search(String query) async {
    try {
      final response = await dio.get(
        'product/search',
        queryParameters: {'q': query},
      );

      handleResponse(response);

      final list = (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();

      return list;
    } on DioException catch (e) {
      handleDioError(e);
    }
  }
}