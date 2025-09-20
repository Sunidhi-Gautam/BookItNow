import 'package:equatable/equatable.dart';
import 'package:bookitnow/model/entity/entity.dart';

class HomeBannerEvent extends Equatable {
  const HomeBannerEvent();

  @override
  List<Object> get props => [];
}

class DisplayHomeBanner extends HomeBannerEvent {
  final List<Banner> banners;

  const DisplayHomeBanner({required this.banners});

  @override
  List<Object> get props => [banners];
}
