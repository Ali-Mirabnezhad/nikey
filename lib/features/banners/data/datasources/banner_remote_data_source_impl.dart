import 'package:dio/dio.dart';
import 'package:nikey/core/network/base_remote_data_source.dart';
import 'package:nikey/features/banners/data/datasources/banner_remote_data_source.dart';
import 'package:nikey/features/banners/data/models/banner_model.dart';

class BannerRemoteDataSourceImpl extends BaseRemoteDataSource
    implements BannerRemoteDataSource {
  final Dio dio;

  BannerRemoteDataSourceImpl(this.dio);

  @override
  Future<List<BannerModel>> getBanners() async {
    try {
      final response = await dio.get('banner/slider');
      handleResponse(response);
      final list = (response.data as List)
          .map((json) => BannerModel.fromJson(json))
          .toList();
      return list;
    } on DioException catch (e) {
      handleDioError(e);
    }
  }
}
