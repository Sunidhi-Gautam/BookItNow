import 'package:bloc/bloc.dart';
import 'package:bookitnow/model/api/response/api_response.dart';
import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/model/repo/repo.dart';
import './bloc.dart';

class BookTimeSlotBloc extends Bloc<BookTimeSlotEvent, BookTimeSlotState> {
  final BookTimeSlotRepository bookTimeSlotRepository;
  final SessionRepository sessionRepo;
  final String showId;

  BookTimeSlotBloc({
    required this.bookTimeSlotRepository,
    required this.sessionRepo,
    required this.showId,
  }) : super(BookTimeSlotState(isLoading: true)) {
    on<OpenScreen>(_onOpenScreen);
    on<ClickIconSearch>(_onClickIconSearch);
    on<ClickCloseSearch>(_onClickCloseSearch);
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<SelectTimeSlot>(_onSelectTimeSlot);
    on<OpenedBookSeatTypeScreen>(_onOpenedBookSeatTypeScreen);
  }

  Future<void> _onOpenScreen(OpenScreen event, Emitter<BookTimeSlotState> emit) async {
    try {
      final responses = await bookTimeSlotRepository.getAllShowsByType(showId);
      emit(state.copyWith(isLoading: false, list: toBookTimeSlots(responses)));
    } catch (e) {
      emit(state.copyWith(msg: e.toString()));
    }
  }

  void _onClickIconSearch(ClickIconSearch event, Emitter<BookTimeSlotState> emit) {
    emit(state.copyWith(isLoading: false, showSearchField: true));
  }

  void _onClickCloseSearch(ClickCloseSearch event, Emitter<BookTimeSlotState> emit) {
    emit(state.copyWith(showSearchField: false));
    add(SearchQueryChanged(keyword: ""));
  }

  Future<void> _onSearchQueryChanged(SearchQueryChanged event, Emitter<BookTimeSlotState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final responses = await bookTimeSlotRepository.getAllShowsByType(showId);
      final query = filterFake(event.keyword);
      final result = responses.where(query).toList();
      emit(state.copyWith(isLoading: false, list: toBookTimeSlots(result)));
    } catch (e) {
      emit(state.copyWith(msg: e.toString()));
    }
  }

  Future<void> _onSelectTimeSlot(SelectTimeSlot event, Emitter<BookTimeSlotState> emit) async {
    await sessionRepo.cacheSelectedTimeSlot(event.selectedTimeSlot);
    await sessionRepo.cacheBookTimeSlot(event.bookTimeSlot);
    emit(state.copyWith(isOpenBookSeatTypeScreen: true));
  }

  void _onOpenedBookSeatTypeScreen(OpenedBookSeatTypeScreen event, Emitter<BookTimeSlotState> emit) {
    emit(state.copyWith(isOpenBookSeatTypeScreen: false));
  }

  static bool Function(BookingTimeSlotByCineResponse response) filterFake(String keyword) {
    return (response) =>
        keyword.isEmpty || response.cine.name.toLowerCase().contains(keyword.toLowerCase());
  }

  static List<BookTimeSlot> toBookTimeSlots(List<BookingTimeSlotByCineResponse> responses) {
    return responses
        .map((response) => BookTimeSlot(
              cine: response.cine,
              tami: response.tami,
              timeSlots: response.timeSlots,
            ))
        .toList();
  }
}
