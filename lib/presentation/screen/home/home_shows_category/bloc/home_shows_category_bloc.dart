import 'dart:async';

import 'package:bookitnow/model/entity/categoryy.dart';
import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/presentation/screen/home/bloc/bloc.dart';
import 'package:bookitnow/presentation/screen/home/home_shows_category/bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeShowsCategoryBloc
    extends Bloc<HomeShowsCategoryEvent, HomeShowsCategoryState> {
  HomeBloc homeBloc;
  late StreamSubscription subscription;

  HomeShowsCategoryBloc({required this.homeBloc}) : super(ShowsByCategoryNotLoaded()) {
    subscription = homeBloc.stream.listen((state) {
      if (state is HomeLoaded) {
        add(DisplayShowsByCategory(state.response));
      }
    });
  }

  HomeShowsCategoryState get initialState => ShowsByCategoryNotLoaded();


  Stream<HomeShowsCategoryState> mapEventToState(
      HomeShowsCategoryEvent event) async* {
    if (event is DisplayShowsByCategory) {
      List<MapEntry<Categoryy, List<Show>>> list = [];

      final homeResponse = event.homeResponse;
      for (var data in homeResponse.showByCategories) {
        final category = homeResponse.categories
            .firstWhere((category) => category.id == data.categoryId);
        list.add(MapEntry(category, data.shows));
      }

      yield ShowsByCategoryLoaded(list: list);
    }
  }

  @override
  Future<void> close() {
    subscription.cancel();
    return super.close();
  }
}
