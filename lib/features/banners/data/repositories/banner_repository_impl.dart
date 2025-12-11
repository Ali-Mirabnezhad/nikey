import 'package:nikey/features/banners/data/datasources/banner_remote_data_source.dart';
import 'package:nikey/features/banners/domain/entities/banner_entity.dart';
import 'package:nikey/features/banners/domain/repositories/banner_repository.dart';

class BannerRepositoryImpl implements BannerRepository{
final BannerRemoteDataSource remoteDataSource;

  BannerRepositoryImpl(this.remoteDataSource);
  
  @override
  Future<List<BannerEntity>> getAll() async{
    final models = await remoteDataSource.getBanners();
    return models.map((m)=> m.toEntity()).toList();
  }
  
}