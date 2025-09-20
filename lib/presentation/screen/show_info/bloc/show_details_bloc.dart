import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:bookitnow/model/repo/repo.dart';
import './bloc.dart';

class ShowDetailsBloc extends Bloc<ShowDetailsEvent, ShowDetailsState> {
  SessionRepository sessionRepository;

  ShowDetailsBloc({required this.sessionRepository}) : super(InitialShowDetailsState());

  ShowDetailsState get initialState => InitialShowDetailsState();

  Stream<ShowDetailsState> mapEventToState(
    ShowDetailsEvent event,
  ) async* {
    if (event is OpenScreen) {
      yield InitialShowDetailsState();
    } else if (event is ClickBtnBook) {
      await sessionRepository.cacheShow(event.show);
      yield OpenBookTimeSlotScreen(open: true);
    } else if (event is OpenedBookTimeSlotScreen) {
      yield OpenBookTimeSlotScreen(open: false);
      yield InitialShowDetailsState();
    }
  }
}
