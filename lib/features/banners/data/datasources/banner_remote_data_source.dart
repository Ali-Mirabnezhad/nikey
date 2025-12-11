import 'package:nikey/features/banners/data/models/banner_model.dart';

abstract class BannerRemoteDataSource {
    Future<List<BannerModel>> getBanners();

}