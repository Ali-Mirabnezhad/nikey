import 'package:nikey/features/banners/domain/entities/banner_entity.dart';

abstract class BannerRepository {

  Future<List<BannerEntity>> getAll();
}