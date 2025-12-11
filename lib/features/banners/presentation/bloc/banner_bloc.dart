import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nikey/features/banners/domain/entities/banner_entity.dart';
import 'package:nikey/features/banners/domain/usecases/get_all_banners.dart';

part 'banner_event.dart';
part 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final GetAllBanners getAllBanners;
  BannerBloc(this.getAllBanners) : super(BannerLoading()) {
   
      on<LoadBanner>(_onLoadBanners);
  
  }

  Future<void> _onLoadBanners(
      LoadBanner event, Emitter<BannerState> emit) async {
    emit(BannerLoading());
    final result = await getAllBanners();
    emit(BannerLoaded(banners: result));
  }
}
