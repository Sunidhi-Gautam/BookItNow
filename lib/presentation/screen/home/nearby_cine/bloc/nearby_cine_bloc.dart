import 'dart:async';

import 'package:bookitnow/model/entity/cine.dart';
import 'package:bookitnow/presentation/screen/home/bloc/bloc.dart';
import 'package:bookitnow/presentation/screen/home/nearby_cine/bloc/bloc.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class NearbyCineBloc extends Bloc<NearbyCineEvent, NearbyCineState> {
  final HomeBloc homeBloc;
  late StreamSubscription subscription;

  NearbyCineBloc({required this.homeBloc}) : super(NearbyCineNotLoaded()) {
    subscription = homeBloc.stream.listen(
      (state) {
        if (state is HomeLoaded) {
          add(DisplayNearbyCine(cines: state.response.nearbyTheatres));
        }
      },
    );
  }

  NearbyCineState get initialState => NearbyCineNotLoaded();

 
  Stream<NearbyCineState> mapEventToState(NearbyCineEvent event) async* {
    if (event is DisplayNearbyCine) {
      yield* _mapDisplayNearbyCineToState(event.cines);
    }
  }

  Stream<NearbyCineState> _mapDisplayNearbyCineToState(
      List<Cine> cines) async* {
    yield NearbyCineLoaded(cines: cines);
  }

  @override
  Future<void> close() {
    subscription.cancel();
    return super.close();
  }
}
