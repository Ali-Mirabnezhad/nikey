import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:nikey/features/banners/data/datasources/banner_remote_data_source.dart';
import 'package:nikey/features/banners/data/datasources/banner_remote_data_source_impl.dart';
import 'package:nikey/features/banners/data/repositories/banner_repository_impl.dart';
import 'package:nikey/features/banners/domain/repositories/banner_repository.dart';
import 'package:nikey/features/banners/domain/usecases/get_all_banners.dart';
import 'package:nikey/features/banners/presentation/bloc/banner_bloc.dart';

import 'package:nikey/features/products/data/datasources/product_remote_data_source.dart';
import 'package:nikey/features/products/data/datasources/product_remote_data_source_impl.dart';
import 'package:nikey/features/products/data/repositories/product_repository_impl.dart';
import 'package:nikey/features/products/domain/repositories/product_repository.dart';
import 'package:nikey/features/products/domain/usecases/get_all_products_usecase.dart';
import 'package:nikey/features/products/domain/usecases/search_products_usecase.dart';
import 'package:nikey/features/products/presentation/bloc/product_bloc.dart';

final sl = GetIt.instance;
Future<void> init() async {
  sl.registerLazySingleton(
      () => Dio(BaseOptions(baseUrl: 'https://fapi.7learn.com/api/v1/')));

  sl.registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(sl()));

  // Repository
  sl.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(sl()));

  // UseCases
  sl.registerLazySingleton(() => GetAllProducts(sl()));
  sl.registerLazySingleton(() => SearchProductsU(sl()));




  sl.registerLazySingleton<BannerRemoteDataSource>(
  () => BannerRemoteDataSourceImpl(sl()),
);

  // Repository
  sl.registerLazySingleton<BannerRepository>(
      () => BannerRepositoryImpl(sl()));

  // UseCases
  sl.registerLazySingleton(() => GetAllBanners(sl()));

sl.registerFactory(()=> ProductBloc(sl(), sl()));
sl.registerFactory(()=> BannerBloc(sl()));

}
