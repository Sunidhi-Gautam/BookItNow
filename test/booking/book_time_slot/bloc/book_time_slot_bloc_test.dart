import 'package:bookitnow/model/api/response/api_response.dart';
import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/model/local/pref.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/screen/booking/book_time_slot/bloc/bloc.dart';
import 'package:test/test.dart';
import 'package:bloc_test/bloc_test.dart';

void main() {
  group('BookTimeSlotBloc', () {
    final bookTimeSlotRepository = MockBookTimeSlotRepository();

    final List<BookingTimeSlotByCineResponse> mockResponse =
        MockBookTimeSlotRepository.getMockData();

    final List<BookTimeSlot> mockListBookTimeSlots =
        BookTimeSlotBloc.toBookTimeSlots(mockResponse);

    blocTest<BookTimeSlotBloc, BookTimeSlotState>(
      'emits OpenScreen then SearchQueryChange and navigation',
      build: () => BookTimeSlotBloc(
        bookTimeSlotRepository: bookTimeSlotRepository,
        sessionRepo: SessionRepository(pref: MemoryPref()), showId: 'show1',
      ),
      act: (bloc) {
        final keyword = "Karpagam";

        // 1. Open screen
        bloc.add(OpenScreen());

        // 2. Click open icon search
        bloc.add(ClickIconSearch());

        // 3. Try to search
        bloc.add(SearchQueryChanged(keyword: keyword));

        // 4. Close search
        bloc.add(ClickCloseSearch());

        // 5. Open BookSeatType screen
        // ignore: prefer_typing_uninitialized_variables
        var cine;
        // ignore: prefer_typing_uninitialized_variables
        var active;
        bloc.add(SelectTimeSlot(
          bookTimeSlot: BookTimeSlot(cine: cine, timeSlots: [], tami: []),
          selectedTimeSlot: TimeSlot(id: '', time: '', active: active, hour: 0),
        ));

        // 6. BookSeatType screen is open
        bloc.add(OpenedBookSeatTypeScreen());
      },
      expect: () {
        final keyword = "Karpagam";

        return [
          // after OpenScreen
          BookTimeSlotState(
            isLoading: false,
            list: mockListBookTimeSlots,
          ),

          // after ClickIconSearch
          BookTimeSlotState(
            isLoading: false,
            list: mockListBookTimeSlots,
            showSearchField: true,
          ),

          // search loading
          BookTimeSlotState(
            isLoading: true,
            list: mockListBookTimeSlots,
            showSearchField: true,
          ),

          // search results
          BookTimeSlotState(
            isLoading: false,
            list: BookTimeSlotBloc.toBookTimeSlots(
              mockResponse.where(BookTimeSlotBloc.filterFake(keyword)).toList(),
            ),
            showSearchField: true,
          ),

          // close search
          BookTimeSlotState(
            isLoading: false,
            list: BookTimeSlotBloc.toBookTimeSlots(
              mockResponse.where(BookTimeSlotBloc.filterFake(keyword)).toList(),
            ),
            showSearchField: false,
          ),

          // loading select slot
          BookTimeSlotState(
            isLoading: true,
            list: BookTimeSlotBloc.toBookTimeSlots(
              mockResponse.where(BookTimeSlotBloc.filterFake(keyword)).toList(),
            ),
            showSearchField: false,
          ),

          // slot selected
          BookTimeSlotState(
            isLoading: false,
            list: mockListBookTimeSlots,
            showSearchField: false,
          ),

          // open seat type screen
          BookTimeSlotState(
            isLoading: false,
            list: mockListBookTimeSlots,
            showSearchField: false,
            isOpenBookSeatTypeScreen: true,
          ),

          // close seat type screen
          BookTimeSlotState(
            isLoading: false,
            list: mockListBookTimeSlots,
            showSearchField: false,
            isOpenBookSeatTypeScreen: false,
          ),
        ];
      },
    );
  });
}
