import 'package:equatable/equatable.dart';
import 'package:bookitnow/model/entity/entity.dart';

class HomeBannerState extends Equatable {
  const HomeBannerState();

  @override
  List<Object> get props => [];
}

class HomeBannerNotLoaded extends HomeBannerState {}

class HomeBannerLoaded extends HomeBannerState {
  final List<Banner> banners;

  const HomeBannerLoaded({required this.banners});

  @override
  List<Object> get props => [banners];
}
