import 'package:bookitnow/model/repo/home_repository.dart';
import 'package:bookitnow/presentation/screen/home/bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;

  HomeBloc({required this.homeRepository}) : super(HomeLoading()) {
    on<LoadHome>(_onLoadHome);
    on<RefreshHome>(_onRefreshHome);
  }

  Future<void> _onLoadHome(LoadHome event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final response = await homeRepository.getHomeData();
      emit(HomeLoaded(response));
    } catch (e) {
      emit(HomeNotLoaded(e.toString()));
    }
  }

  Future<void> _onRefreshHome(RefreshHome event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final response = await homeRepository.getHomeData();
      emit(HomeLoaded(response));
    } catch (e) {
      emit(HomeNotLoaded(e.toString()));
    }
  }
}
