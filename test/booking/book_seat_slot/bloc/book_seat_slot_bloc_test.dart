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

        // 5. Select a time slot (use a safe mock instance)
        final mockBookTimeSlot = BookTimeSlot(
          cine: Cine(
            id: 'cine1',
            name: 'Karpagam Cine',
            address: 'Address',
            distance: 5.0,
            rating: 4.5,           // required
            photo: 'path/to/photo', // required
            lat: 12.9716,          // required
            lng: 77.5946,
          ),
          timeSlots: [
            TimeSlot(id: 'ts1', time: '10:00 AM', active: true, hour: 10),
          ],
          tami: [],
        );

        final selectedTimeSlot = mockBookTimeSlot.timeSlots.first;

        bloc.add(SelectTimeSlot(
          bookTimeSlot: mockBookTimeSlot,
          selectedTimeSlot: selectedTimeSlot,
        ));

        // 6. Open BookSeatType screen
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
