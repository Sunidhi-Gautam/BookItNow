import 'package:bookitnow/model/api/response/api_response.dart';
import 'package:bookitnow/model/entity/entity.dart';
import 'package:bookitnow/model/entity/entity_enum.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:bookitnow/presentation/screen/all_shows/bloc/bloc.dart';

class AllShowsBloc extends Bloc<AllShowsEvent, AllShowsState> {
  final ShowRepository showRepository;

  SHOW_SORT_BY showSortBy = SHOW_SORT_BY.RATING;

  AllShowsBloc({required this.showRepository}) : super(DisplayListShows.loading()) {
    // Open screen
    on<OpenScreen>((event, emit) async {
      emit(UpdateToolbarState(showSearchField: false));
      await emit.forEach<AllShowsState>(_mapOpenScreenToState(), onData: (state) => state);
    });

    // Click search icon
    on<ClickIconSearch>((event, emit) {
      emit(UpdateToolbarState(showSearchField: true));
    });

    // Close search
    on<ClickCloseSearch>((event, emit) async {
      emit(UpdateToolbarState(showSearchField: false));
      await emit.forEach<AllShowsState>(_mapSearchQueryChangedToState(""), onData: (state) => state);
    });

    // Search query with debounce
    on<SearchQueryChanged>(
      (event, emit) async {
        await emit.forEach<AllShowsState>(_mapSearchQueryChangedToState(event.keyword), onData: (state) => state);
      },
      transformer: (events, mapper) {
        // Debounce SearchQueryChanged events
        return events.debounceTime(const Duration(milliseconds: 400)).asyncExpand(mapper);
      },
    );

    // Click sort icon
    on<ClickIconSort>((event, emit) {
      emit(OpenSortOption(isOpen: true, showSortBy: showSortBy));
    });

    // Sort by changed
    on<SortByChanged>((event, emit) async {
      showSortBy = event.showSortBy;
      emit(UpdateToolbarState(showSearchField: false));
      await emit.forEach<AllShowsState>(_mapSearchQueryChangedToState(""), onData: (state) => state);
    });
  }

  Stream<AllShowsState> _mapOpenScreenToState() async* {
    yield DisplayListShows.loading();
    try {
      final response = await showRepository.getAllShowsByType();
      yield DisplayListShows.data(_metaFromResponse(response));
    } catch (e) {
      yield DisplayListShows.error(e.toString());
    }
  }

  Stream<AllShowsState> _mapSearchQueryChangedToState(String keyword) async* {
    yield DisplayListShows.loading();
    try {
      final response = await showRepository.getAllShowsByType();

      bool query(Show show) => keyword.isEmpty || show.name.toLowerCase().contains(keyword.toLowerCase());

      response.nowShowing = response.nowShowing.where(query).toList();
      response.comingSoon = response.comingSoon.where(query).toList();
      response.exclusive = response.exclusive.where(query).toList();

      yield DisplayListShows.data(_metaFromResponse(response));
    } catch (e) {
      yield DisplayListShows.error(e.toString());
    }
  }

  Meta _metaFromResponse(AllShowsByTypeResponse response) {
    int Function(Show, Show) sortBy = showSortBy == SHOW_SORT_BY.NAME ? _sortByName : _sortByRating;

    response.nowShowing.sort(sortBy);
    response.comingSoon.sort(sortBy);
    response.exclusive.sort(sortBy);

    return Meta(
      nowShowing: response.nowShowing,
      comingSoon: response.comingSoon,
      exclusive: response.exclusive,
    );
  }

  int _sortByName(Show a, Show b) => a.name.compareTo(b.name);
  int _sortByRating(Show a, Show b) => b.rate.compareTo(a.rate);
}

class Meta {
  List<Show> nowShowing;
  List<Show> comingSoon;
  List<Show> exclusive;

  Meta({
    required this.nowShowing,
    required this.comingSoon,
    required this.exclusive,
  });
}
