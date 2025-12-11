import 'package:nikey/features/banners/domain/entities/banner_entity.dart';
import 'package:nikey/features/banners/domain/repositories/banner_repository.dart';

class GetAllBanners {
  final BannerRepository bannerRepository;

  GetAllBanners(this.bannerRepository);
  Future<List<BannerEntity>> call(){
   return bannerRepository.getAll();
  }
}