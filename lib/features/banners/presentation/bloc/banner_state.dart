part of 'banner_bloc.dart';

sealed class BannerState extends Equatable {
  const BannerState();

  @override
  List<Object> get props => [];
}

final class BannerLoading extends BannerState {
  @override
  List<Object> get props => [];
}

class BannerLoaded extends BannerState {

  final List<BannerEntity> banners;

  BannerLoaded({required this.banners});
  @override
  List<Object> get props => [banners];
}
class BannerError extends BannerState{
  final String message;

  BannerError({required this.message});
   @override
  List<Object> get props => [message];
}